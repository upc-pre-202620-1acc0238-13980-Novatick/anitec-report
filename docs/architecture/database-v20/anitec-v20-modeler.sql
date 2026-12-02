-- ANITEC · Backend v1.0.1 · Flyway V1–V20 · PostgreSQL 18
-- Esquema estructural derivado de una reconstrucción local sin datos.

-- Importación a un modelador PostgreSQL. Funciones, extensión y triggers en el DDL completo.

CREATE TABLE public.care_appointments (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    animal_id uuid NOT NULL,
    owner_id uuid NOT NULL,
    veterinarian_id uuid NOT NULL,
    type varchar(10) NOT NULL,
    scheduled_at timestamp with time zone NOT NULL,
    reason varchar(255),
    status varchar(20) DEFAULT 'PROGRAMADA'::varchar NOT NULL,
    origin_attention_id uuid,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT care_appointments_schedule_after_creation CHECK ((scheduled_at > created_at)),
    CONSTRAINT care_appointments_status_check CHECK (((status)::text = ANY ((ARRAY['PROGRAMADA'::varchar, 'COMPLETADA'::varchar, 'CANCELADA'::varchar])::text[]))),
    CONSTRAINT care_appointments_type_check CHECK (((type)::text = ANY ((ARRAY['VISITA'::varchar, 'CONTROL'::varchar])::text[])))
);

CREATE TABLE public.care_instruction_versions (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    care_record_id uuid NOT NULL,
    content text NOT NULL,
    author_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT care_instruction_versions_content_check CHECK ((btrim(content) <> ''::text))
);

CREATE TABLE public.care_items (
    id uuid NOT NULL,
    care_record_id uuid NOT NULL,
    content text NOT NULL,
    author_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    CONSTRAINT care_items_content_check CHECK ((btrim(content) <> ''::text))
);

CREATE TABLE public.care_record_edit_history (
    care_record_id uuid NOT NULL,
    version bigint NOT NULL,
    title varchar(150) NOT NULL,
    description text,
    attention_date date NOT NULL,
    edited_by uuid NOT NULL,
    edited_at timestamp with time zone NOT NULL,
    CONSTRAINT care_record_edit_history_version_check CHECK ((version >= 0))
);

CREATE TABLE public.care_records (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    animal_id uuid NOT NULL,
    owner_id uuid NOT NULL,
    veterinarian_id uuid NOT NULL,
    appointment_id uuid,
    title varchar(150) NOT NULL,
    description text,
    attention_date date NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    version bigint DEFAULT 0 NOT NULL,
    CONSTRAINT care_records_attention_date_check CHECK ((attention_date <= CURRENT_DATE)),
    CONSTRAINT care_records_version_check CHECK ((version >= 0))
);

CREATE TABLE public.care_treatments (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    care_record_id uuid NOT NULL,
    description text NOT NULL,
    applied_date date NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    name varchar(150),
    CONSTRAINT care_treatments_applied_date_check CHECK ((applied_date <= CURRENT_DATE)),
    CONSTRAINT care_treatments_description_check CHECK ((btrim(description) <> ''::text)),
    CONSTRAINT care_treatments_name_check CHECK (((name IS NULL) OR (btrim((name)::text) <> ''::text)))
);

CREATE TABLE public.care_vaccinations (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    care_record_id uuid NOT NULL,
    name varchar(150) NOT NULL,
    applied_date date NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    observations text,
    CONSTRAINT care_vaccinations_applied_date_check CHECK ((applied_date <= CURRENT_DATE)),
    CONSTRAINT care_vaccinations_observations_check CHECK (((observations IS NULL) OR (btrim(observations) <> ''::text)))
);

CREATE TABLE public.identity_accounts (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    email varchar(150) NOT NULL,
    password_hash varchar(255) NOT NULL,
    name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    photo_url text,
    address varchar(255),
    dni varchar(15),
    phone varchar(20),
    role varchar(20) NOT NULL,
    status varchar(20) DEFAULT 'PENDIENTE'::varchar NOT NULL,
    verification_code varchar(6),
    verification_expires_at timestamp with time zone,
    verification_attempts integer DEFAULT 0 NOT NULL,
    verification_resends integer DEFAULT 0 NOT NULL,
    verification_sent_at timestamp with time zone,
    verified_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    verification_window_started_at timestamp with time zone,
    verification_policy_migrated_at timestamp with time zone DEFAULT now() NOT NULL,
    verification_emission_id uuid DEFAULT gen_random_uuid() NOT NULL,
    verification_verifier bytea,
    CONSTRAINT ck_verification_recovery_counters CHECK ((((verification_resends >= 0) AND (verification_resends <= 5)) AND ((verification_attempts >= 0) AND (verification_attempts <= 5)))),
    CONSTRAINT identity_accounts_role_check CHECK (((role)::text = ANY ((ARRAY['GANADERO'::varchar, 'VETERINARIO'::varchar])::text[]))),
    CONSTRAINT identity_accounts_status_check CHECK (((status)::text = ANY ((ARRAY['PENDIENTE'::varchar, 'ACTIVA'::varchar, 'SUSPENDIDA'::varchar])::text[]))),
    CONSTRAINT identity_verification_no_plaintext CHECK ((verification_code IS NULL)),
    CONSTRAINT identity_verification_proof_shape CHECK (((verification_verifier IS NULL) OR ((octet_length(verification_verifier) = 32) AND (verification_attempts < 5) AND (verification_sent_at IS NOT NULL) AND (verification_expires_at IS NOT NULL))))
);

CREATE TABLE public.identity_email_delivery_gate (
    id smallint NOT NULL,
    paused_until timestamp with time zone NOT NULL,
    error_category varchar(40),
    CONSTRAINT identity_email_delivery_gate_id_check CHECK ((id = 1))
);

CREATE TABLE public.identity_email_outbox (
    id uuid NOT NULL,
    account_id uuid NOT NULL,
    purpose varchar(30) NOT NULL,
    emission_id uuid NOT NULL,
    state varchar(20) NOT NULL,
    ciphertext bytea,
    nonce bytea,
    crypto_version smallint DEFAULT 1 NOT NULL,
    attempts integer DEFAULT 0 NOT NULL,
    next_attempt_at timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    claim_id uuid,
    claim_until timestamp with time zone,
    idempotency_key varchar(64) NOT NULL,
    provider_id uuid,
    error_category varchar(40),
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    completed_at timestamp with time zone,
    CONSTRAINT identity_email_outbox_attempts_check CHECK (((attempts >= 0) AND (attempts <= 5))),
    CONSTRAINT identity_email_outbox_check CHECK (((expires_at > created_at) AND (expires_at <= (created_at + '24:00:00'::interval)))),
    CONSTRAINT identity_email_outbox_check1 CHECK (((idempotency_key)::text = ('anitec-email/'::text || (id)::text))),
    CONSTRAINT identity_email_outbox_check2 CHECK (((((state)::text = ANY ((ARRAY['PENDING'::varchar, 'PROCESSING'::varchar, 'RETRY_WAIT'::varchar])::text[])) AND (ciphertext IS NOT NULL) AND (octet_length(ciphertext) >= 16) AND (octet_length(nonce) = 12) AND (completed_at IS NULL)) OR (((state)::text = ANY ((ARRAY['ACCEPTED'::varchar, 'CANCELLED'::varchar, 'EXPIRED'::varchar, 'FAILED'::varchar, 'UNKNOWN'::varchar])::text[])) AND (ciphertext IS NULL) AND (nonce IS NULL) AND (completed_at IS NOT NULL)))),
    CONSTRAINT identity_email_outbox_check3 CHECK (((((state)::text = 'PROCESSING'::text) AND (claim_id IS NOT NULL) AND (claim_until IS NOT NULL)) OR (((state)::text <> 'PROCESSING'::text) AND (claim_id IS NULL) AND (claim_until IS NULL)))),
    CONSTRAINT identity_email_outbox_check4 CHECK ((((state)::text <> 'ACCEPTED'::text) OR (provider_id IS NOT NULL))),
    CONSTRAINT identity_email_outbox_check5 CHECK ((((state)::text <> 'PENDING'::text) OR (attempts = 0))),
    CONSTRAINT identity_email_outbox_check6 CHECK ((((state)::text <> 'PROCESSING'::text) OR ((attempts >= 1) AND (attempts <= 5)))),
    CONSTRAINT identity_email_outbox_check7 CHECK ((((state)::text <> 'RETRY_WAIT'::text) OR ((attempts >= 1) AND (attempts <= 4)))),
    CONSTRAINT identity_email_outbox_crypto_version_check CHECK ((crypto_version = 1)),
    CONSTRAINT identity_email_outbox_purpose_check CHECK (((purpose)::text = ANY ((ARRAY['EMAIL_VERIFICATION'::varchar, 'PASSWORD_RECOVERY'::varchar])::text[]))),
    CONSTRAINT identity_email_outbox_state_check CHECK (((state)::text = ANY ((ARRAY['PENDING'::varchar, 'PROCESSING'::varchar, 'RETRY_WAIT'::varchar, 'ACCEPTED'::varchar, 'CANCELLED'::varchar, 'EXPIRED'::varchar, 'FAILED'::varchar, 'UNKNOWN'::varchar])::text[])))
);

CREATE TABLE public.identity_password_recovery (
    account_id uuid NOT NULL,
    purpose varchar(30) NOT NULL,
    window_started_at timestamp with time zone NOT NULL,
    emission_count integer NOT NULL,
    last_issued_at timestamp with time zone NOT NULL,
    emission_id uuid NOT NULL,
    code_verifier bytea,
    expires_at timestamp with time zone NOT NULL,
    failed_attempts integer NOT NULL,
    consumed_at timestamp with time zone,
    invalidated_at timestamp with time zone,
    CONSTRAINT identity_password_recovery_check CHECK (((last_issued_at >= window_started_at) AND (last_issued_at < (window_started_at + '24:00:00'::interval)))),
    CONSTRAINT identity_password_recovery_check1 CHECK ((expires_at = (last_issued_at + '00:10:00'::interval))),
    CONSTRAINT identity_password_recovery_check2 CHECK ((((code_verifier IS NOT NULL) AND (consumed_at IS NULL) AND (invalidated_at IS NULL) AND (failed_attempts < 5)) OR ((code_verifier IS NULL) AND (((consumed_at IS NOT NULL) AND (invalidated_at IS NULL) AND (failed_attempts < 5)) OR ((invalidated_at IS NOT NULL) AND (consumed_at IS NULL)))))),
    CONSTRAINT identity_password_recovery_check3 CHECK (((consumed_at IS NULL) OR (consumed_at >= last_issued_at))),
    CONSTRAINT identity_password_recovery_check4 CHECK (((invalidated_at IS NULL) OR (invalidated_at >= last_issued_at))),
    CONSTRAINT identity_password_recovery_code_verifier_check CHECK (((code_verifier IS NULL) OR (octet_length(code_verifier) = 32))),
    CONSTRAINT identity_password_recovery_emission_count_check CHECK (((emission_count >= 1) AND (emission_count <= 5))),
    CONSTRAINT identity_password_recovery_failed_attempts_check CHECK (((failed_attempts >= 0) AND (failed_attempts <= 5))),
    CONSTRAINT identity_password_recovery_purpose_check CHECK (((purpose)::text = 'PASSWORD_RECOVERY'::text))
);

CREATE TABLE public.identity_refresh_tokens (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    account_id uuid NOT NULL,
    token_digest varchar(64) NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    revoked_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public.identity_session_tokens (
    token_digest varchar(64) NOT NULL,
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    consumed_at timestamp with time zone,
    operation_id uuid,
    successor_digest varchar(64),
    recovery_ciphertext bytea,
    recovery_until timestamp with time zone,
    CONSTRAINT identity_session_tokens_check CHECK ((((consumed_at IS NULL) AND (operation_id IS NULL) AND (successor_digest IS NULL)) OR ((consumed_at IS NOT NULL) AND (operation_id IS NOT NULL) AND (successor_digest IS NOT NULL)))),
    CONSTRAINT identity_session_tokens_check1 CHECK (((recovery_ciphertext IS NULL) OR (consumed_at IS NOT NULL))),
    CONSTRAINT identity_session_tokens_check2 CHECK (((successor_digest IS NULL) OR ((successor_digest)::text <> (token_digest)::text))),
    CONSTRAINT identity_session_tokens_check3 CHECK ((expires_at > created_at)),
    CONSTRAINT identity_session_tokens_token_digest_check CHECK (((token_digest)::text ~ '^[0-9a-f]{64}$'::text))
);

CREATE TABLE public.identity_sessions (
    id uuid NOT NULL,
    account_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT identity_sessions_check CHECK (((expires_at > created_at) AND (expires_at <= (created_at + '168:00:00'::interval))))
);

CREATE TABLE public.linking_capacity (
    vet_id uuid NOT NULL,
    allowed_ranchers integer NOT NULL,
    active_links integer DEFAULT 0 NOT NULL,
    last_plan_revision bigint DEFAULT 0 NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    version bigint DEFAULT 0 NOT NULL
);

CREATE TABLE public.linking_invitations (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    farmer_id uuid NOT NULL,
    vet_email varchar(150) NOT NULL,
    vet_id uuid,
    status varchar(20) DEFAULT 'PENDIENTE'::varchar NOT NULL,
    email_delivery varchar(20),
    sent_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    responded_at timestamp with time zone,
    CONSTRAINT linking_invitations_email_delivery_check CHECK (((email_delivery IS NULL) OR ((email_delivery)::text = ANY ((ARRAY['SENT'::varchar, 'UNCONFIRMED'::varchar])::text[])))),
    CONSTRAINT linking_invitations_status_check CHECK (((status)::text = ANY ((ARRAY['PENDIENTE'::varchar, 'ACEPTADA'::varchar, 'RECHAZADA'::varchar, 'VENCIDA'::varchar])::text[])))
);

CREATE TABLE public.linking_links (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    invitation_id uuid,
    farmer_id uuid NOT NULL,
    vet_id uuid NOT NULL,
    status varchar(20) DEFAULT 'ACTIVA'::varchar NOT NULL,
    linked_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT linking_links_status_check CHECK (((status)::text = ANY ((ARRAY['ACTIVA'::varchar, 'REVOCADA'::varchar])::text[])))
);

CREATE TABLE public.livestock_animal_codes (
    owner_id uuid NOT NULL,
    code varchar(30) NOT NULL,
    animal_id uuid NOT NULL,
    reserved_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT livestock_animal_codes_code_check CHECK ((((code)::text ~ '^[A-Z0-9-]{1,30}$'::text) AND ((code)::text ~ '[A-Z0-9]'::text)))
);

CREATE TABLE public.livestock_animals (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    farm_id uuid NOT NULL,
    owner_id uuid NOT NULL,
    species_id uuid NOT NULL,
    code varchar(30) NOT NULL,
    name varchar(100),
    breed varchar(100),
    sex varchar(11) NOT NULL,
    birth_date date,
    status varchar(20) DEFAULT 'ACTIVO'::varchar NOT NULL,
    photo_url text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    version bigint DEFAULT 0 NOT NULL,
    CONSTRAINT ck_animal_code_format CHECK ((((code)::text ~ '^[A-Z0-9-]{1,30}$'::text) AND ((code)::text ~ '[A-Z0-9]'::text))),
    CONSTRAINT livestock_animals_birth_date_check CHECK (((birth_date IS NULL) OR (birth_date <= CURRENT_DATE))),
    CONSTRAINT livestock_animals_sex_check CHECK (((sex)::text = ANY ((ARRAY['MACHO'::varchar, 'HEMBRA'::varchar, 'DESCONOCIDO'::varchar])::text[]))),
    CONSTRAINT livestock_animals_status_check CHECK (((status)::text = ANY ((ARRAY['ACTIVO'::varchar, 'INACTIVO'::varchar, 'VENDIDO'::varchar, 'FALLECIDO'::varchar])::text[])))
);

CREATE TABLE public.livestock_code_changes (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    animal_id uuid NOT NULL,
    old_code varchar(30) NOT NULL,
    new_code varchar(30) NOT NULL,
    author_id uuid NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    CONSTRAINT livestock_code_changes_check CHECK (((old_code)::text <> (new_code)::text))
);

CREATE TABLE public.livestock_code_counters (
    owner_id uuid NOT NULL,
    next_value bigint DEFAULT 1 NOT NULL,
    CONSTRAINT livestock_code_counters_next_value_check CHECK ((next_value > 0))
);

CREATE TABLE public.livestock_farms (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    farmer_id uuid NOT NULL,
    name varchar(150) NOT NULL,
    location varchar(255),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public.livestock_inventory_capacity (
    owner_id uuid NOT NULL,
    allowed_animals integer NOT NULL,
    active_animals integer DEFAULT 0 NOT NULL,
    last_plan_revision bigint DEFAULT 0 NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    version bigint DEFAULT 0 NOT NULL
);

CREATE TABLE public.livestock_observations (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    animal_id uuid NOT NULL,
    author_id uuid NOT NULL,
    text text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT livestock_observations_text_check CHECK ((btrim(text) <> ''::text))
);

CREATE TABLE public.livestock_species (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    name varchar(100) NOT NULL,
    description text,
    photo_url text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public.notification_notifications (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    user_id uuid NOT NULL,
    type varchar(50) NOT NULL,
    title varchar(150) NOT NULL,
    message text NOT NULL,
    is_read boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public.subscriptions_payments (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    subscription_id uuid NOT NULL,
    account_id uuid NOT NULL,
    plan_id uuid NOT NULL,
    gateway_ref varchar(100) NOT NULL,
    amount numeric(10,2) NOT NULL,
    currency varchar(3) DEFAULT 'PEN'::varchar NOT NULL,
    status varchar(20) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT subscriptions_payments_status_check CHECK (((status)::text = ANY ((ARRAY['PENDING'::varchar, 'APPROVED'::varchar, 'DECLINED'::varchar])::text[])))
);

CREATE TABLE public.subscriptions_plans (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    name varchar(50) NOT NULL,
    profile varchar(20) NOT NULL,
    plan_type varchar(20) NOT NULL,
    price numeric(10,2) DEFAULT 0 NOT NULL,
    currency varchar(3) DEFAULT 'PEN'::varchar NOT NULL,
    billing_period varchar(20) DEFAULT 'MENSUAL'::varchar NOT NULL,
    capacity_limit integer NOT NULL,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT subscriptions_plans_plan_type_check CHECK (((plan_type)::text = ANY ((ARRAY['GRATUITO'::varchar, 'PREMIUM'::varchar])::text[]))),
    CONSTRAINT subscriptions_plans_profile_check CHECK (((profile)::text = ANY ((ARRAY['GANADERO'::varchar, 'VETERINARIO'::varchar])::text[])))
);

CREATE TABLE public.subscriptions_subscriptions (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    account_id uuid NOT NULL,
    profile varchar(20) NOT NULL,
    plan_id uuid NOT NULL,
    plan_type varchar(20) NOT NULL,
    status varchar(20) DEFAULT 'ACTIVA'::varchar NOT NULL,
    renewal_enabled boolean DEFAULT true NOT NULL,
    allowed_capacity integer NOT NULL,
    revision bigint DEFAULT 1 NOT NULL,
    started_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    ends_at timestamp with time zone,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT subscriptions_subscriptions_plan_type_check CHECK (((plan_type)::text = ANY ((ARRAY['GRATUITO'::varchar, 'PREMIUM'::varchar])::text[]))),
    CONSTRAINT subscriptions_subscriptions_profile_check CHECK (((profile)::text = ANY ((ARRAY['GANADERO'::varchar, 'VETERINARIO'::varchar])::text[]))),
    CONSTRAINT subscriptions_subscriptions_status_check CHECK (((status)::text = ANY ((ARRAY['ACTIVA'::varchar, 'VENCIDA'::varchar, 'CANCELADA'::varchar])::text[])))
);

ALTER TABLE public.care_appointments
    ADD CONSTRAINT care_appointments_pkey PRIMARY KEY (id);

ALTER TABLE public.care_instruction_versions
    ADD CONSTRAINT care_instruction_versions_pkey PRIMARY KEY (id);

ALTER TABLE public.care_items
    ADD CONSTRAINT care_items_pkey PRIMARY KEY (id);

ALTER TABLE public.care_record_edit_history
    ADD CONSTRAINT care_record_edit_history_pkey PRIMARY KEY (care_record_id, version);

ALTER TABLE public.care_records
    ADD CONSTRAINT care_records_pkey PRIMARY KEY (id);

ALTER TABLE public.care_treatments
    ADD CONSTRAINT care_treatments_pkey PRIMARY KEY (id);

ALTER TABLE public.care_vaccinations
    ADD CONSTRAINT care_vaccinations_pkey PRIMARY KEY (id);

ALTER TABLE public.identity_accounts
    ADD CONSTRAINT identity_accounts_email_key UNIQUE (email);

ALTER TABLE public.identity_accounts
    ADD CONSTRAINT identity_accounts_pkey PRIMARY KEY (id);

ALTER TABLE public.identity_email_delivery_gate
    ADD CONSTRAINT identity_email_delivery_gate_pkey PRIMARY KEY (id);

ALTER TABLE public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_claim_id_key UNIQUE (claim_id);

ALTER TABLE public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_idempotency_key_key UNIQUE (idempotency_key);

ALTER TABLE public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_nonce_key UNIQUE (nonce);

ALTER TABLE public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_pkey PRIMARY KEY (id);

ALTER TABLE public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_purpose_emission_id_key UNIQUE (purpose, emission_id);

ALTER TABLE public.identity_password_recovery
    ADD CONSTRAINT identity_password_recovery_emission_id_key UNIQUE (emission_id);

ALTER TABLE public.identity_password_recovery
    ADD CONSTRAINT identity_password_recovery_pkey PRIMARY KEY (account_id);

ALTER TABLE public.identity_refresh_tokens
    ADD CONSTRAINT identity_refresh_tokens_pkey PRIMARY KEY (id);

ALTER TABLE public.identity_refresh_tokens
    ADD CONSTRAINT identity_refresh_tokens_token_digest_key UNIQUE (token_digest);

ALTER TABLE public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_pkey PRIMARY KEY (token_digest);

ALTER TABLE public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_session_id_operation_id_key UNIQUE (session_id, operation_id);

ALTER TABLE public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_session_id_token_digest_key UNIQUE (session_id, token_digest);

ALTER TABLE public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_successor_digest_key UNIQUE (successor_digest);

ALTER TABLE public.identity_sessions
    ADD CONSTRAINT identity_sessions_pkey PRIMARY KEY (id);

ALTER TABLE public.linking_capacity
    ADD CONSTRAINT linking_capacity_pkey PRIMARY KEY (vet_id);

ALTER TABLE public.linking_invitations
    ADD CONSTRAINT linking_invitations_pkey PRIMARY KEY (id);

ALTER TABLE public.linking_links
    ADD CONSTRAINT linking_links_pkey PRIMARY KEY (id);

ALTER TABLE public.livestock_animals
    ADD CONSTRAINT livestock_animals_pkey PRIMARY KEY (id);

ALTER TABLE public.livestock_code_changes
    ADD CONSTRAINT livestock_code_changes_pkey PRIMARY KEY (id);

ALTER TABLE public.livestock_code_counters
    ADD CONSTRAINT livestock_code_counters_pkey PRIMARY KEY (owner_id);

ALTER TABLE public.livestock_farms
    ADD CONSTRAINT livestock_farms_pkey PRIMARY KEY (id);

ALTER TABLE public.livestock_inventory_capacity
    ADD CONSTRAINT livestock_inventory_capacity_pkey PRIMARY KEY (owner_id);

ALTER TABLE public.livestock_observations
    ADD CONSTRAINT livestock_observations_pkey PRIMARY KEY (id);

ALTER TABLE public.livestock_species
    ADD CONSTRAINT livestock_species_name_key UNIQUE (name);

ALTER TABLE public.livestock_species
    ADD CONSTRAINT livestock_species_pkey PRIMARY KEY (id);

ALTER TABLE public.notification_notifications
    ADD CONSTRAINT notification_notifications_pkey PRIMARY KEY (id);

ALTER TABLE public.subscriptions_payments
    ADD CONSTRAINT subscriptions_payments_gateway_ref_key UNIQUE (gateway_ref);

ALTER TABLE public.subscriptions_payments
    ADD CONSTRAINT subscriptions_payments_pkey PRIMARY KEY (id);

ALTER TABLE public.subscriptions_plans
    ADD CONSTRAINT subscriptions_plans_pkey PRIMARY KEY (id);

ALTER TABLE public.subscriptions_subscriptions
    ADD CONSTRAINT subscriptions_subscriptions_account_id_key UNIQUE (account_id);

ALTER TABLE public.subscriptions_subscriptions
    ADD CONSTRAINT subscriptions_subscriptions_pkey PRIMARY KEY (id);

ALTER TABLE public.livestock_animal_codes
    ADD CONSTRAINT uq_animal_codes_owner_code PRIMARY KEY (owner_id, code);

ALTER TABLE public.care_records
    ADD CONSTRAINT uq_care_records_appointment UNIQUE (appointment_id);

ALTER TABLE public.livestock_animals
    ADD CONSTRAINT uq_livestock_animal_owner_code UNIQUE (owner_id, code);

ALTER TABLE public.livestock_animals
    ADD CONSTRAINT uq_livestock_owner_animal UNIQUE (owner_id, id);

ALTER TABLE public.care_instruction_versions
    ADD CONSTRAINT care_instruction_versions_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id) ON DELETE CASCADE;

ALTER TABLE public.care_items
    ADD CONSTRAINT care_items_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id);

ALTER TABLE public.care_record_edit_history
    ADD CONSTRAINT care_record_edit_history_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id);

ALTER TABLE public.care_records
    ADD CONSTRAINT care_records_appointment_id_fkey FOREIGN KEY (appointment_id) REFERENCES public.care_appointments(id) ON DELETE SET NULL;

ALTER TABLE public.care_treatments
    ADD CONSTRAINT care_treatments_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id) ON DELETE CASCADE;

ALTER TABLE public.care_vaccinations
    ADD CONSTRAINT care_vaccinations_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id) ON DELETE CASCADE;

ALTER TABLE public.livestock_animal_codes
    ADD CONSTRAINT fk_reserved_animal FOREIGN KEY (owner_id, animal_id) REFERENCES public.livestock_animals(owner_id, id) DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.identity_accounts(id) ON DELETE CASCADE;

ALTER TABLE public.identity_password_recovery
    ADD CONSTRAINT identity_password_recovery_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.identity_accounts(id) ON DELETE CASCADE;

ALTER TABLE public.identity_refresh_tokens
    ADD CONSTRAINT identity_refresh_tokens_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.identity_accounts(id) ON DELETE CASCADE;

ALTER TABLE public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.identity_sessions(id) ON DELETE CASCADE;

ALTER TABLE public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_session_id_successor_digest_fkey FOREIGN KEY (session_id, successor_digest) REFERENCES public.identity_session_tokens(session_id, token_digest);

ALTER TABLE public.identity_sessions
    ADD CONSTRAINT identity_sessions_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.identity_accounts(id) ON DELETE CASCADE;

ALTER TABLE public.linking_links
    ADD CONSTRAINT linking_links_invitation_id_fkey FOREIGN KEY (invitation_id) REFERENCES public.linking_invitations(id);

ALTER TABLE public.livestock_animals
    ADD CONSTRAINT livestock_animals_farm_id_fkey FOREIGN KEY (farm_id) REFERENCES public.livestock_farms(id) ON DELETE CASCADE;

ALTER TABLE public.livestock_animals
    ADD CONSTRAINT livestock_animals_species_id_fkey FOREIGN KEY (species_id) REFERENCES public.livestock_species(id);

ALTER TABLE public.livestock_code_changes
    ADD CONSTRAINT livestock_code_changes_animal_id_fkey FOREIGN KEY (animal_id) REFERENCES public.livestock_animals(id);

ALTER TABLE public.livestock_observations
    ADD CONSTRAINT livestock_observations_animal_id_fkey FOREIGN KEY (animal_id) REFERENCES public.livestock_animals(id) ON DELETE CASCADE;

ALTER TABLE public.subscriptions_payments
    ADD CONSTRAINT subscriptions_payments_subscription_id_fkey FOREIGN KEY (subscription_id) REFERENCES public.subscriptions_subscriptions(id);

ALTER TABLE public.subscriptions_subscriptions
    ADD CONSTRAINT subscriptions_subscriptions_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES public.subscriptions_plans(id);

CREATE INDEX identity_email_outbox_due ON public.identity_email_outbox USING btree (next_attempt_at) WHERE ((state)::text = ANY ((ARRAY['PENDING'::varchar, 'RETRY_WAIT'::varchar, 'PROCESSING'::varchar])::text[]));

CREATE INDEX identity_email_outbox_retention ON public.identity_email_outbox USING btree (completed_at) WHERE (completed_at IS NOT NULL);

CREATE UNIQUE INDEX identity_verification_emission_unique ON public.identity_accounts USING btree (verification_emission_id);

CREATE INDEX idx_animal_code_changes ON public.livestock_code_changes USING btree (animal_id, changed_at);

CREATE INDEX idx_animals_farm ON public.livestock_animals USING btree (farm_id);

CREATE INDEX idx_animals_owner_status ON public.livestock_animals USING btree (owner_id, status);

CREATE INDEX idx_animals_search ON public.livestock_animals USING btree (farm_id, code, name);

CREATE INDEX idx_animals_species ON public.livestock_animals USING btree (farm_id, species_id);

CREATE INDEX idx_appointments_owner ON public.care_appointments USING btree (owner_id, scheduled_at);

CREATE INDEX idx_appointments_vet_date ON public.care_appointments USING btree (veterinarian_id, scheduled_at);

CREATE INDEX idx_care_items_record_order ON public.care_items USING btree (care_record_id, created_at DESC, id DESC);

CREATE INDEX idx_care_records_animal ON public.care_records USING btree (animal_id, attention_date DESC);

CREATE INDEX idx_care_records_owner ON public.care_records USING btree (owner_id, id);

CREATE INDEX idx_care_records_vet ON public.care_records USING btree (veterinarian_id, attention_date DESC);

CREATE INDEX idx_identity_session_tokens_session ON public.identity_session_tokens USING btree (session_id);

CREATE INDEX idx_identity_sessions_account ON public.identity_sessions USING btree (account_id);

CREATE INDEX idx_instructions_record ON public.care_instruction_versions USING btree (care_record_id, created_at DESC);

CREATE INDEX idx_invitations_vet_status ON public.linking_invitations USING btree (vet_id, status);

CREATE INDEX idx_links_farmer_active ON public.linking_links USING btree (farmer_id, status);

CREATE INDEX idx_links_vet_active ON public.linking_links USING btree (vet_id, status);

CREATE INDEX idx_notifications_user ON public.notification_notifications USING btree (user_id, is_read, created_at DESC);

CREATE INDEX idx_observations_animal ON public.livestock_observations USING btree (animal_id, created_at DESC);

CREATE INDEX idx_refresh_tokens_account ON public.identity_refresh_tokens USING btree (account_id);

CREATE INDEX idx_reserved_codes_animal ON public.livestock_animal_codes USING btree (animal_id);

CREATE INDEX idx_subscriptions_account ON public.subscriptions_subscriptions USING btree (account_id);

CREATE UNIQUE INDEX uq_active_link ON public.linking_links USING btree (farmer_id, vet_id) WHERE ((status)::text = 'ACTIVA'::text);

CREATE UNIQUE INDEX uq_invitation_pending ON public.linking_invitations USING btree (farmer_id, vet_id) WHERE ((status)::text = 'PENDIENTE'::text);
