from __future__ import annotations

import argparse
from collections import defaultdict
from html import escape
from pathlib import Path
import re
import subprocess

CONTEXTS = {
    "livestock": ("Livestock Management", "#166b53"),
    "care": ("Veterinary Care", "#185989"),
    "linking": ("Veterinary Linking", "#745291"),
    "subscriptions": ("Subscriptions", "#85491d"),
    "identity": ("Identity and Access", "#364872"),
    "notification": ("Notification", "#006772"),
}

# References evidenced by application services at Backend v1.0.1.
# CareService, LivestockService, LinkingService, SubscriptionService, NotificationService.
LOGICAL = {
    "care_appointments": {"animal_id": "livestock_animals.id", "origin_attention_id": "care_records.id"},
    "care_records": {"animal_id": "livestock_animals.id"},
    "livestock_inventory_capacity": {"owner_id": "identity_accounts.id"},
    "linking_capacity": {"vet_id": "identity_accounts.id"},
    "linking_invitations": {"farmer_id": "identity_accounts.id", "vet_id": "identity_accounts.id"},
    "linking_links": {"farmer_id": "identity_accounts.id", "vet_id": "identity_accounts.id"},
    "subscriptions_payments": {"account_id": "identity_accounts.id", "plan_id": "subscriptions_plans.id"},
    "subscriptions_subscriptions": {"account_id": "identity_accounts.id"},
    "notification_notifications": {"user_id": "identity_accounts.id"},
}

ORDER_WITHIN_RANK = {
    "livestock": [
        ["livestock_farms", "livestock_species", "livestock_code_counters", "livestock_inventory_capacity"],
        ["livestock_animals"],
        ["livestock_animal_codes", "livestock_code_changes", "livestock_observations"],
    ],
    "care": [
        ["care_appointments", "care_records", "care_record_edit_history"],
        ["care_instruction_versions", "care_items", "care_treatments", "care_vaccinations"],
    ],
    "identity": [
        ["identity_email_delivery_gate", "identity_accounts", "identity_email_outbox"],
        ["identity_refresh_tokens", "identity_password_recovery", "identity_sessions", "identity_session_tokens"],
    ],
    "subscriptions": [
        ["subscriptions_plans", "subscriptions_subscriptions"],
    ],
}


def parse(sql):
    tables = {}
    for name, body in re.findall(r"^CREATE TABLE public\.(\w+) \(\n(.*?)\n\);", sql, re.M | re.S):
        columns, checks = {}, []
        for line in body.splitlines():
            field, declaration = line.strip().rstrip(",").split(" ", 1)
            if field == "CONSTRAINT":
                checks.append(declaration.split(" ", 1)[0])
            else:
                kind = re.split(r" DEFAULT | NOT NULL| GENERATED ", declaration, maxsplit=1)[0]
                columns[field] = (kind, " NOT NULL" in declaration, " DEFAULT " in declaration)
        tables[name] = {"columns": columns, "checks": checks, "keys": [], "indexes": [], "triggers": []}

    foreign_keys = []
    for name, constraint, rule in re.findall(r"^ALTER TABLE ONLY public\.(\w+)\n"
                                            r"\s+ADD CONSTRAINT (\w+) (.*?);$", sql, re.M):
        fk = re.fullmatch(r"FOREIGN KEY \((.*?)\) REFERENCES public\.(\w+)\((.*?)\)(.*)", rule)
        if fk:
            columns, parent, target, actions = fk.groups()
            foreign_keys.append((name, columns.split(", "), parent, target.split(", "), actions.strip(), constraint))
        else:
            key = re.fullmatch(r"(PRIMARY KEY|UNIQUE) \((.*?)\)", rule)
            assert key, (name, constraint, rule)
            tables[name]["keys"].append(("PK" if key[1] == "PRIMARY KEY" else "UQ", key[2].split(", ")))
    for unique, index, name, columns, predicate in re.findall(
        r"^CREATE (UNIQUE )?INDEX (\w+) ON public\.(\w+) USING btree \((.*?)\)(.*);$", sql, re.M
    ):
        tables[name]["indexes"].append((index, bool(predicate)))
        if unique:
            tables[name]["keys"].append(("UQ*" if predicate else "UQ", columns.split(", ")))
    for trigger, name in re.findall(r"^CREATE TRIGGER (\w+) .*? ON public\.(\w+) FOR EACH ROW", sql, re.M):
        tables[name]["triggers"].append(trigger)
    return tables, foreign_keys


def flags(tables, foreign_keys):
    result = defaultdict(lambda: defaultdict(list))
    for name, schema in tables.items():
        for mark, fields in schema["keys"]:
            for field in fields:
                result[name][field].append(mark)
    for child, columns, parent, target, _, _ in foreign_keys:
        assert all(field in tables[child]["columns"] for field in columns)
        assert all(field in tables[parent]["columns"] for field in target)
        for field in columns:
            if "FK" not in result[child][field]:
                result[child][field].append("FK")
    for table, references in LOGICAL.items():
        for field, target in references.items():
            target_table, target_field = target.split(".")
            assert "FK" not in result[table][field]
            assert field in tables[table]["columns"] and target_field in tables[target_table]["columns"]
            assert tables[table]["columns"][field][0] == tables[target_table]["columns"][target_field][0]
            result[table][field].append("L")
    return result


def cell(value, color="#26374a", align="LEFT", colspan=1, size=11):
    return f'<TD ALIGN="{align}" COLSPAN="{colspan}"><FONT COLOR="{color}" POINT-SIZE="{size}">{escape(value) or '&#160;'}</FONT></TD>'


def table_node(name, schema, marks, color, overview):
    rows = [f'<TR><TD BGCOLOR="{color}" COLSPAN="3" ALIGN="LEFT"><FONT COLOR="white" POINT-SIZE="{11 if overview else 13}">'
            f'<B>{name}</B></FONT></TD></TR>']
    if overview:
        cols = [field for field in schema["columns"] if set(marks[field]) & {"PK", "FK"}]
        summary = " · ".join(f"{'/'.join(mark for mark in marks[col] if mark in {'PK', 'FK'})} {col}" for col in cols)
        rows.append(f'<TR>{cell(summary, colspan=3, size=10)}</TR>')
    else:
        rows.append(f'<TR>{cell("Columna", color)}{cell("Tipo PostgreSQL", color)}{cell("Reglas", color)}</TR>')
        for field, (kind, required, default) in schema["columns"].items():
            labels = list(marks[field])
            if required:
                labels.append("NN")
            if default:
                labels.append("DF")
            rows.append(f'<TR>{cell(field)}{cell(kind)}{cell(" ".join(dict.fromkeys(labels)))}</TR>')
        for mark, columns in schema["keys"]:
            if len(columns) > 1 or mark == "UQ*":
                rows.append(f'<TR>{cell(mark + " (" + ", ".join(columns) + ")", color, colspan=3, size=10)}</TR>')
        notes = [f"{len(schema[section])} {label}" for section, label in
                 (("checks", "CHECK"), ("indexes", "índices"), ("triggers", "triggers")) if schema[section]]
        if notes:
            rows.append(f'<TR>{cell(" · ".join(notes), color, colspan=3, size=10)}</TR>')
    return f'  {name} [label=<<TABLE BORDER="1" COLOR="{color}" CELLBORDER="0" CELLSPACING="0" CELLPADDING="2">{"".join(rows)}</TABLE>>];'


def edge(tables, fk, overview):
    child, columns, parent, target, actions, _ = fk
    required = all(tables[child]["columns"][field][1] for field in columns)
    unique = any(kind in {"PK", "UQ"} and set(key) <= set(columns) for kind, key in tables[child]["keys"])
    attrs = ["dir=forward", "arrowhead=vee", "arrowsize=0.5"]
    # Direction for layout is referenced table to referencing table.
    if not overview:
        cardinalities = ("1" if required else "0..1", "0..1" if unique else "0..*")
        mapping = f'{", ".join(columns)} → {", ".join(target)}'
        if child == parent == "identity_session_tokens":
            mapping = "(session_id, successor_digest)\n→ (session_id, token_digest)"
        detail = f'{mapping}\n{" / ".join(cardinalities)}'
        if actions:
            detail += "\n" + actions.replace("DEFERRABLE INITIALLY DEFERRED", "Diferida al cierre")
        attrs.append('label="' + detail.replace("\n", r"\n") + '"')
        if child == parent or (child, parent) in {
            ("care_records", "care_appointments"),
            ("care_record_edit_history", "care_records"),
            ("identity_session_tokens", "identity_sessions"),
        }:
            attrs.append("constraint=false")
    return f'  {parent} -> {child} [{", ".join(attrs)}];'


def graph(tables, fks, marks, context=None):
    overview = context is None
    lines = [
        "digraph schema {",
        '  graph [bgcolor="white", pad=0.10, nodesep=0.36, ranksep=0.56, splines=polyline, fontname="DejaVu Sans"];',
        '  node [shape=plain, fontname="DejaVu Sans"];',
        '  edge [color="#50677b", fontcolor="#2c4962", labelfontcolor="#1b3e58", '
        'fontname="DejaVu Sans", labelfontname="DejaVu Sans", fontsize=10, labelfontsize=10, labeldistance=1.25];',
    ]
    contexts = CONTEXTS if overview else {context: CONTEXTS[context]}
    if overview:
        lines.append('  graph [pack=18, packmode="array_u2", nodesep=0.23, ranksep=0.30];')
    for index, (prefix, (title, color)) in enumerate(contexts.items()):
        names = [name for name in tables if name.startswith(prefix + "_")]
        lines += [
            f'  subgraph cluster_{prefix} {{',
            f'  graph [label="{title}  |  {len(names)} {"tabla" if len(names) == 1 else "tablas"}", labeljust=l, '
            f'fontcolor="{color}", fontsize=16, color="{color}", style=rounded, margin=13, sortv={index}];',
        ]
        for name in names:
            lines.append(table_node(name, tables[name], marks[name], color, overview))
        for fk in fks:
            if fk[0] in names:
                assert fk[2] in names
                lines.append(edge(tables, fk, overview))
        if overview:
            compact_ranks = {
                "livestock": [
                    ["livestock_farms", "livestock_species", "livestock_code_counters"],
                    ["livestock_animals", "livestock_inventory_capacity"],
                    ["livestock_animal_codes", "livestock_code_changes", "livestock_observations"],
                ],
                "care": [
                    ["care_appointments", "care_records"],
                    ["care_instruction_versions", "care_items", "care_record_edit_history"],
                    ["care_treatments", "care_vaccinations"],
                ],
                "identity": [
                    ["identity_email_delivery_gate", "identity_accounts", "identity_email_outbox"],
                    ["identity_sessions", "identity_password_recovery", "identity_refresh_tokens"],
                ],
            }
            ranks = compact_ranks.get(prefix, [])
        else:
            ranks = ORDER_WITHIN_RANK.get(prefix, [])
        for rank in ranks:
            lines.append("  { rank=same; " + "; ".join(rank) + "; }")
            lines.append("  " + " -> ".join(rank) + " [style=invis, weight=100];" if len(rank) > 1 else "")
        if overview and prefix == "care":
            lines.append("  care_items -> care_treatments [style=invis];")
        lines.append("  }")
    lines += ["}", ""]
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description="Genera diagramas ANITEC a partir de un pg_dump V20 sin datos.")
    parser.add_argument("dump", type=Path)
    parser.add_argument("sources", type=Path)
    parser.add_argument("images", type=Path)
    parser.add_argument("--dot", default="dot")
    parser.add_argument("--no-render", action="store_true")
    args = parser.parse_args()
    sql = args.dump.read_text(encoding="utf-8")
    if re.search(r"^(COPY |INSERT INTO public\.\w+ )", sql, re.M):
        raise SystemExit("Se requiere un volcado sin datos.")
    tables, fks = parse(sql)
    assert len(tables) == 29 and len(fks) == 20
    assert len([t for t in tables.values() for _ in t["checks"]]) == 63
    marks = flags(tables, fks)
    args.sources.mkdir(parents=True, exist_ok=True)
    args.images.mkdir(parents=True, exist_ok=True)
    for context in (None, *CONTEXTS):
        slug = f"v20-{context or 'general'}"
        source = args.sources / f"{slug}.dot"
        source.write_text(graph(tables, fks, marks, context), encoding="utf-8", newline="\n")
        if not args.no_render:
            subprocess.run([args.dot, "-Tsvg", str(source), "-o", str(args.images / f"{slug}.svg")], check=True)
    print(f"{len(tables)} tablas, {sum(len(t['columns']) for t in tables.values())} columnas, "
          f"{len(fks)} FK, {sum(len(t['checks']) for t in tables.values())} CHECK, "
          f"{sum(len(t['indexes']) for t in tables.values())} índices explícitos, "
          f"{sum(len(t['triggers']) for t in tables.values())} triggers")


if __name__ == "__main__":
    main()
