-- ANITEC · Backend v1.0.1 · Flyway V1–V20 · PostgreSQL 18
-- Esquema estructural derivado de una reconstrucción local sin datos.

--
-- PostgreSQL database dump
--

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: care_require_future_schedule(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.care_require_future_schedule() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        IF NEW.scheduled_at IS NOT DISTINCT FROM OLD.scheduled_at THEN
            RETURN NEW;
        END IF;
    END IF;
    IF NEW.scheduled_at <= CURRENT_TIMESTAMP THEN
        RAISE EXCEPTION 'Scheduled time must be in the future' USING ERRCODE = '23514';
    END IF;
    RETURN NEW;
END;
$$;


--
-- Name: identity_bound_session_token(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.identity_bound_session_token() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
 IF NEW.expires_at > (SELECT expires_at FROM identity_sessions WHERE id=NEW.session_id) THEN
   RAISE EXCEPTION 'SESSION_TOKEN_EXPIRY_EXCEEDS_SESSION' USING ERRCODE='23514';
 END IF;
 RETURN NEW;
END $$;


--
-- Name: identity_email_eligible(uuid, character varying, uuid, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.identity_email_eligible(a uuid, p character varying, e uuid, t timestamp with time zone) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
    SELECT EXISTS(SELECT 1 FROM identity_accounts x WHERE x.id=a AND
       ((p='EMAIL_VERIFICATION' AND x.status='PENDIENTE' AND x.verified_at IS NULL
         AND x.verification_emission_id=e AND x.verification_verifier IS NOT NULL
         AND x.verification_attempts<5 AND x.verification_expires_at>t)
        OR (p='PASSWORD_RECOVERY' AND x.status='ACTIVA' AND x.verified_at IS NOT NULL
         AND EXISTS(SELECT 1 FROM identity_password_recovery r WHERE r.account_id=a AND r.emission_id=e
           AND r.code_verifier IS NOT NULL AND r.consumed_at IS NULL AND r.invalidated_at IS NULL
           AND r.failed_attempts<5 AND r.expires_at>t))))
$$;


--
-- Name: identity_email_outbox_guard(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.identity_email_outbox_guard() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF OLD.state IN ('ACCEPTED','CANCELLED','EXPIRED','FAILED','UNKNOWN') THEN
        RAISE EXCEPTION 'Terminal email job cannot be changed';
    END IF;
    IF (OLD.state IN ('PENDING','RETRY_WAIT') AND NEW.state NOT IN ('PROCESSING','CANCELLED','EXPIRED'))
       OR (OLD.state='PROCESSING' AND NEW.state NOT IN ('PROCESSING','RETRY_WAIT','ACCEPTED','CANCELLED','EXPIRED','FAILED','UNKNOWN')) THEN
        RAISE EXCEPTION 'Invalid email job transition';
    END IF;
    IF NEW.id<>OLD.id OR NEW.account_id<>OLD.account_id OR NEW.purpose<>OLD.purpose
       OR NEW.emission_id<>OLD.emission_id OR NEW.expires_at<>OLD.expires_at
       OR NEW.created_at<>OLD.created_at OR NEW.idempotency_key<>OLD.idempotency_key
       OR NEW.crypto_version<>OLD.crypto_version OR NEW.attempts<OLD.attempts
       OR (NEW.ciphertext IS NOT NULL AND NEW.ciphertext IS DISTINCT FROM OLD.ciphertext)
       OR (NEW.nonce IS NOT NULL AND NEW.nonce IS DISTINCT FROM OLD.nonce) THEN
        RAISE EXCEPTION 'Immutable email job identity or payload';
    END IF;
    RETURN NEW;
END $$;


--
-- Name: identity_email_verification_proof_guard(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.identity_email_verification_proof_guard() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NEW.verification_verifier IS NOT NULL AND NEW.verification_verifier IS DISTINCT FROM OLD.verification_verifier
       AND NEW.verification_emission_id=OLD.verification_emission_id THEN
        RAISE EXCEPTION 'Replacement verification proof requires a new emission';
    END IF;
    RETURN NEW;
END $$;


--
-- Name: identity_revoke_sensitive_sessions(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.identity_revoke_sensitive_sessions() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
 IF NEW.password_hash IS DISTINCT FROM OLD.password_hash OR NEW.email IS DISTINCT FROM OLD.email
    OR NEW.role IS DISTINCT FROM OLD.role OR NEW.status IS DISTINCT FROM OLD.status
    OR (OLD.verified_at IS NOT NULL AND NEW.verified_at IS NULL) THEN
   UPDATE identity_sessions SET revoked_at=coalesce(revoked_at,CURRENT_TIMESTAMP) WHERE account_id=NEW.id;
   UPDATE identity_session_tokens SET recovery_ciphertext=NULL,recovery_until=NULL
     WHERE session_id IN (SELECT id FROM identity_sessions WHERE account_id=NEW.id);
 END IF;
 RETURN NEW;
END $$;


--
-- Name: livestock_protect_code_history(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.livestock_protect_code_history() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    RAISE EXCEPTION 'Animal code reservations and history are immutable' USING ERRCODE='23514';
END $$;


--
-- Name: livestock_reserve_animal_code(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.livestock_reserve_animal_code() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE reserved_animal UUID;
BEGIN
    IF TG_OP = 'UPDATE' THEN
        IF NEW.id IS DISTINCT FROM OLD.id OR NEW.owner_id IS DISTINCT FROM OLD.owner_id
           OR NEW.farm_id IS DISTINCT FROM OLD.farm_id THEN
            RAISE EXCEPTION 'Animal identity and ownership are immutable' USING ERRCODE='23514';
        END IF;
        IF NEW.code IS DISTINCT FROM OLD.code AND OLD.status <> 'ACTIVO' THEN
            RAISE EXCEPTION 'Inactive animal codes cannot change' USING ERRCODE='23514';
        END IF;
        NEW.version := OLD.version + 1;
    END IF;
    IF TG_OP = 'INSERT' OR NEW.code IS DISTINCT FROM OLD.code THEN
        INSERT INTO livestock_animal_codes(owner_id, code, animal_id)
            VALUES (NEW.owner_id, NEW.code, NEW.id) ON CONFLICT DO NOTHING;
        SELECT animal_id INTO reserved_animal FROM livestock_animal_codes
            WHERE owner_id=NEW.owner_id AND code=NEW.code;
        IF reserved_animal IS DISTINCT FROM NEW.id THEN
            RAISE EXCEPTION 'duplicate key value violates unique constraint "uq_animal_codes_owner_code"'
                USING ERRCODE='23505', CONSTRAINT='uq_animal_codes_owner_code';
        END IF;
        IF TG_OP = 'UPDATE' THEN
            -- Only the owning farmer can edit through the API; its UUID is the audit author.
            INSERT INTO livestock_code_changes(animal_id, old_code, new_code, author_id)
                VALUES (NEW.id, OLD.code, NEW.code, NEW.owner_id);
        END IF;
    END IF;
    RETURN NEW;
END $$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: care_appointments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.care_appointments (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    animal_id uuid NOT NULL,
    owner_id uuid NOT NULL,
    veterinarian_id uuid NOT NULL,
    type character varying(10) NOT NULL,
    scheduled_at timestamp with time zone NOT NULL,
    reason character varying(255),
    status character varying(20) DEFAULT 'PROGRAMADA'::character varying NOT NULL,
    origin_attention_id uuid,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT care_appointments_schedule_after_creation CHECK ((scheduled_at > created_at)),
    CONSTRAINT care_appointments_status_check CHECK (((status)::text = ANY ((ARRAY['PROGRAMADA'::character varying, 'COMPLETADA'::character varying, 'CANCELADA'::character varying])::text[]))),
    CONSTRAINT care_appointments_type_check CHECK (((type)::text = ANY ((ARRAY['VISITA'::character varying, 'CONTROL'::character varying])::text[])))
);


--
-- Name: care_instruction_versions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.care_instruction_versions (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    care_record_id uuid NOT NULL,
    content text NOT NULL,
    author_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT care_instruction_versions_content_check CHECK ((btrim(content) <> ''::text))
);


--
-- Name: care_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.care_items (
    id uuid NOT NULL,
    care_record_id uuid NOT NULL,
    content text NOT NULL,
    author_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    CONSTRAINT care_items_content_check CHECK ((btrim(content) <> ''::text))
);


--
-- Name: care_record_edit_history; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.care_record_edit_history (
    care_record_id uuid NOT NULL,
    version bigint NOT NULL,
    title character varying(150) NOT NULL,
    description text,
    attention_date date NOT NULL,
    edited_by uuid NOT NULL,
    edited_at timestamp with time zone NOT NULL,
    CONSTRAINT care_record_edit_history_version_check CHECK ((version >= 0))
);


--
-- Name: care_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.care_records (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    animal_id uuid NOT NULL,
    owner_id uuid NOT NULL,
    veterinarian_id uuid NOT NULL,
    appointment_id uuid,
    title character varying(150) NOT NULL,
    description text,
    attention_date date NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    version bigint DEFAULT 0 NOT NULL,
    CONSTRAINT care_records_attention_date_check CHECK ((attention_date <= CURRENT_DATE)),
    CONSTRAINT care_records_version_check CHECK ((version >= 0))
);


--
-- Name: care_treatments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.care_treatments (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    care_record_id uuid NOT NULL,
    description text NOT NULL,
    applied_date date NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    name character varying(150),
    CONSTRAINT care_treatments_applied_date_check CHECK ((applied_date <= CURRENT_DATE)),
    CONSTRAINT care_treatments_description_check CHECK ((btrim(description) <> ''::text)),
    CONSTRAINT care_treatments_name_check CHECK (((name IS NULL) OR (btrim((name)::text) <> ''::text)))
);


--
-- Name: care_vaccinations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.care_vaccinations (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    care_record_id uuid NOT NULL,
    name character varying(150) NOT NULL,
    applied_date date NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    observations text,
    CONSTRAINT care_vaccinations_applied_date_check CHECK ((applied_date <= CURRENT_DATE)),
    CONSTRAINT care_vaccinations_observations_check CHECK (((observations IS NULL) OR (btrim(observations) <> ''::text)))
);


--
-- Name: identity_accounts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.identity_accounts (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    email character varying(150) NOT NULL,
    password_hash character varying(255) NOT NULL,
    name character varying(100) NOT NULL,
    last_name character varying(100) NOT NULL,
    photo_url text,
    address character varying(255),
    dni character varying(15),
    phone character varying(20),
    role character varying(20) NOT NULL,
    status character varying(20) DEFAULT 'PENDIENTE'::character varying NOT NULL,
    verification_code character varying(6),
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
    CONSTRAINT identity_accounts_role_check CHECK (((role)::text = ANY ((ARRAY['GANADERO'::character varying, 'VETERINARIO'::character varying])::text[]))),
    CONSTRAINT identity_accounts_status_check CHECK (((status)::text = ANY ((ARRAY['PENDIENTE'::character varying, 'ACTIVA'::character varying, 'SUSPENDIDA'::character varying])::text[]))),
    CONSTRAINT identity_verification_no_plaintext CHECK ((verification_code IS NULL)),
    CONSTRAINT identity_verification_proof_shape CHECK (((verification_verifier IS NULL) OR ((octet_length(verification_verifier) = 32) AND (verification_attempts < 5) AND (verification_sent_at IS NOT NULL) AND (verification_expires_at IS NOT NULL))))
);


--
-- Name: identity_email_delivery_gate; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.identity_email_delivery_gate (
    id smallint NOT NULL,
    paused_until timestamp with time zone NOT NULL,
    error_category character varying(40),
    CONSTRAINT identity_email_delivery_gate_id_check CHECK ((id = 1))
);


--
-- Name: identity_email_outbox; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.identity_email_outbox (
    id uuid NOT NULL,
    account_id uuid NOT NULL,
    purpose character varying(30) NOT NULL,
    emission_id uuid NOT NULL,
    state character varying(20) NOT NULL,
    ciphertext bytea,
    nonce bytea,
    crypto_version smallint DEFAULT 1 NOT NULL,
    attempts integer DEFAULT 0 NOT NULL,
    next_attempt_at timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    claim_id uuid,
    claim_until timestamp with time zone,
    idempotency_key character varying(64) NOT NULL,
    provider_id uuid,
    error_category character varying(40),
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    completed_at timestamp with time zone,
    CONSTRAINT identity_email_outbox_attempts_check CHECK (((attempts >= 0) AND (attempts <= 5))),
    CONSTRAINT identity_email_outbox_check CHECK (((expires_at > created_at) AND (expires_at <= (created_at + '24:00:00'::interval)))),
    CONSTRAINT identity_email_outbox_check1 CHECK (((idempotency_key)::text = ('anitec-email/'::text || (id)::text))),
    CONSTRAINT identity_email_outbox_check2 CHECK (((((state)::text = ANY ((ARRAY['PENDING'::character varying, 'PROCESSING'::character varying, 'RETRY_WAIT'::character varying])::text[])) AND (ciphertext IS NOT NULL) AND (octet_length(ciphertext) >= 16) AND (octet_length(nonce) = 12) AND (completed_at IS NULL)) OR (((state)::text = ANY ((ARRAY['ACCEPTED'::character varying, 'CANCELLED'::character varying, 'EXPIRED'::character varying, 'FAILED'::character varying, 'UNKNOWN'::character varying])::text[])) AND (ciphertext IS NULL) AND (nonce IS NULL) AND (completed_at IS NOT NULL)))),
    CONSTRAINT identity_email_outbox_check3 CHECK (((((state)::text = 'PROCESSING'::text) AND (claim_id IS NOT NULL) AND (claim_until IS NOT NULL)) OR (((state)::text <> 'PROCESSING'::text) AND (claim_id IS NULL) AND (claim_until IS NULL)))),
    CONSTRAINT identity_email_outbox_check4 CHECK ((((state)::text <> 'ACCEPTED'::text) OR (provider_id IS NOT NULL))),
    CONSTRAINT identity_email_outbox_check5 CHECK ((((state)::text <> 'PENDING'::text) OR (attempts = 0))),
    CONSTRAINT identity_email_outbox_check6 CHECK ((((state)::text <> 'PROCESSING'::text) OR ((attempts >= 1) AND (attempts <= 5)))),
    CONSTRAINT identity_email_outbox_check7 CHECK ((((state)::text <> 'RETRY_WAIT'::text) OR ((attempts >= 1) AND (attempts <= 4)))),
    CONSTRAINT identity_email_outbox_crypto_version_check CHECK ((crypto_version = 1)),
    CONSTRAINT identity_email_outbox_purpose_check CHECK (((purpose)::text = ANY ((ARRAY['EMAIL_VERIFICATION'::character varying, 'PASSWORD_RECOVERY'::character varying])::text[]))),
    CONSTRAINT identity_email_outbox_state_check CHECK (((state)::text = ANY ((ARRAY['PENDING'::character varying, 'PROCESSING'::character varying, 'RETRY_WAIT'::character varying, 'ACCEPTED'::character varying, 'CANCELLED'::character varying, 'EXPIRED'::character varying, 'FAILED'::character varying, 'UNKNOWN'::character varying])::text[])))
);


--
-- Name: identity_password_recovery; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.identity_password_recovery (
    account_id uuid NOT NULL,
    purpose character varying(30) NOT NULL,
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


--
-- Name: identity_refresh_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.identity_refresh_tokens (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    account_id uuid NOT NULL,
    token_digest character varying(64) NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    revoked_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: identity_session_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.identity_session_tokens (
    token_digest character varying(64) NOT NULL,
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    consumed_at timestamp with time zone,
    operation_id uuid,
    successor_digest character varying(64),
    recovery_ciphertext bytea,
    recovery_until timestamp with time zone,
    CONSTRAINT identity_session_tokens_check CHECK ((((consumed_at IS NULL) AND (operation_id IS NULL) AND (successor_digest IS NULL)) OR ((consumed_at IS NOT NULL) AND (operation_id IS NOT NULL) AND (successor_digest IS NOT NULL)))),
    CONSTRAINT identity_session_tokens_check1 CHECK (((recovery_ciphertext IS NULL) OR (consumed_at IS NOT NULL))),
    CONSTRAINT identity_session_tokens_check2 CHECK (((successor_digest IS NULL) OR ((successor_digest)::text <> (token_digest)::text))),
    CONSTRAINT identity_session_tokens_check3 CHECK ((expires_at > created_at)),
    CONSTRAINT identity_session_tokens_token_digest_check CHECK (((token_digest)::text ~ '^[0-9a-f]{64}$'::text))
);


--
-- Name: identity_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.identity_sessions (
    id uuid NOT NULL,
    account_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT identity_sessions_check CHECK (((expires_at > created_at) AND (expires_at <= (created_at + '168:00:00'::interval))))
);


--
-- Name: linking_capacity; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.linking_capacity (
    vet_id uuid NOT NULL,
    allowed_ranchers integer NOT NULL,
    active_links integer DEFAULT 0 NOT NULL,
    last_plan_revision bigint DEFAULT 0 NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    version bigint DEFAULT 0 NOT NULL
);


--
-- Name: linking_invitations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.linking_invitations (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    farmer_id uuid NOT NULL,
    vet_email character varying(150) NOT NULL,
    vet_id uuid,
    status character varying(20) DEFAULT 'PENDIENTE'::character varying NOT NULL,
    email_delivery character varying(20),
    sent_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    responded_at timestamp with time zone,
    CONSTRAINT linking_invitations_email_delivery_check CHECK (((email_delivery IS NULL) OR ((email_delivery)::text = ANY ((ARRAY['SENT'::character varying, 'UNCONFIRMED'::character varying])::text[])))),
    CONSTRAINT linking_invitations_status_check CHECK (((status)::text = ANY ((ARRAY['PENDIENTE'::character varying, 'ACEPTADA'::character varying, 'RECHAZADA'::character varying, 'VENCIDA'::character varying])::text[])))
);


--
-- Name: linking_links; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.linking_links (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    invitation_id uuid,
    farmer_id uuid NOT NULL,
    vet_id uuid NOT NULL,
    status character varying(20) DEFAULT 'ACTIVA'::character varying NOT NULL,
    linked_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT linking_links_status_check CHECK (((status)::text = ANY ((ARRAY['ACTIVA'::character varying, 'REVOCADA'::character varying])::text[])))
);


--
-- Name: livestock_animal_codes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livestock_animal_codes (
    owner_id uuid NOT NULL,
    code character varying(30) NOT NULL,
    animal_id uuid NOT NULL,
    reserved_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT livestock_animal_codes_code_check CHECK ((((code)::text ~ '^[A-Z0-9-]{1,30}$'::text) AND ((code)::text ~ '[A-Z0-9]'::text)))
);


--
-- Name: livestock_animals; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livestock_animals (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    farm_id uuid NOT NULL,
    owner_id uuid NOT NULL,
    species_id uuid NOT NULL,
    code character varying(30) NOT NULL,
    name character varying(100),
    breed character varying(100),
    sex character varying(11) NOT NULL,
    birth_date date,
    status character varying(20) DEFAULT 'ACTIVO'::character varying NOT NULL,
    photo_url text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    version bigint DEFAULT 0 NOT NULL,
    CONSTRAINT ck_animal_code_format CHECK ((((code)::text ~ '^[A-Z0-9-]{1,30}$'::text) AND ((code)::text ~ '[A-Z0-9]'::text))),
    CONSTRAINT livestock_animals_birth_date_check CHECK (((birth_date IS NULL) OR (birth_date <= CURRENT_DATE))),
    CONSTRAINT livestock_animals_sex_check CHECK (((sex)::text = ANY ((ARRAY['MACHO'::character varying, 'HEMBRA'::character varying, 'DESCONOCIDO'::character varying])::text[]))),
    CONSTRAINT livestock_animals_status_check CHECK (((status)::text = ANY ((ARRAY['ACTIVO'::character varying, 'INACTIVO'::character varying, 'VENDIDO'::character varying, 'FALLECIDO'::character varying])::text[])))
);


--
-- Name: livestock_code_changes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livestock_code_changes (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    animal_id uuid NOT NULL,
    old_code character varying(30) NOT NULL,
    new_code character varying(30) NOT NULL,
    author_id uuid NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    CONSTRAINT livestock_code_changes_check CHECK (((old_code)::text <> (new_code)::text))
);


--
-- Name: livestock_code_counters; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livestock_code_counters (
    owner_id uuid NOT NULL,
    next_value bigint DEFAULT 1 NOT NULL,
    CONSTRAINT livestock_code_counters_next_value_check CHECK ((next_value > 0))
);


--
-- Name: livestock_farms; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livestock_farms (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    farmer_id uuid NOT NULL,
    name character varying(150) NOT NULL,
    location character varying(255),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: livestock_inventory_capacity; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livestock_inventory_capacity (
    owner_id uuid NOT NULL,
    allowed_animals integer NOT NULL,
    active_animals integer DEFAULT 0 NOT NULL,
    last_plan_revision bigint DEFAULT 0 NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    version bigint DEFAULT 0 NOT NULL
);


--
-- Name: livestock_observations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livestock_observations (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    animal_id uuid NOT NULL,
    author_id uuid NOT NULL,
    text text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT livestock_observations_text_check CHECK ((btrim(text) <> ''::text))
);


--
-- Name: livestock_species; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livestock_species (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    photo_url text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: notification_notifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notification_notifications (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    user_id uuid NOT NULL,
    type character varying(50) NOT NULL,
    title character varying(150) NOT NULL,
    message text NOT NULL,
    is_read boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: subscriptions_payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.subscriptions_payments (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    subscription_id uuid NOT NULL,
    account_id uuid NOT NULL,
    plan_id uuid NOT NULL,
    gateway_ref character varying(100) NOT NULL,
    amount numeric(10,2) NOT NULL,
    currency character varying(3) DEFAULT 'PEN'::character varying NOT NULL,
    status character varying(20) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT subscriptions_payments_status_check CHECK (((status)::text = ANY ((ARRAY['PENDING'::character varying, 'APPROVED'::character varying, 'DECLINED'::character varying])::text[])))
);


--
-- Name: subscriptions_plans; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.subscriptions_plans (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    name character varying(50) NOT NULL,
    profile character varying(20) NOT NULL,
    plan_type character varying(20) NOT NULL,
    price numeric(10,2) DEFAULT 0 NOT NULL,
    currency character varying(3) DEFAULT 'PEN'::character varying NOT NULL,
    billing_period character varying(20) DEFAULT 'MENSUAL'::character varying NOT NULL,
    capacity_limit integer NOT NULL,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT subscriptions_plans_plan_type_check CHECK (((plan_type)::text = ANY ((ARRAY['GRATUITO'::character varying, 'PREMIUM'::character varying])::text[]))),
    CONSTRAINT subscriptions_plans_profile_check CHECK (((profile)::text = ANY ((ARRAY['GANADERO'::character varying, 'VETERINARIO'::character varying])::text[])))
);


--
-- Name: subscriptions_subscriptions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.subscriptions_subscriptions (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    account_id uuid NOT NULL,
    profile character varying(20) NOT NULL,
    plan_id uuid NOT NULL,
    plan_type character varying(20) NOT NULL,
    status character varying(20) DEFAULT 'ACTIVA'::character varying NOT NULL,
    renewal_enabled boolean DEFAULT true NOT NULL,
    allowed_capacity integer NOT NULL,
    revision bigint DEFAULT 1 NOT NULL,
    started_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    ends_at timestamp with time zone,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT subscriptions_subscriptions_plan_type_check CHECK (((plan_type)::text = ANY ((ARRAY['GRATUITO'::character varying, 'PREMIUM'::character varying])::text[]))),
    CONSTRAINT subscriptions_subscriptions_profile_check CHECK (((profile)::text = ANY ((ARRAY['GANADERO'::character varying, 'VETERINARIO'::character varying])::text[]))),
    CONSTRAINT subscriptions_subscriptions_status_check CHECK (((status)::text = ANY ((ARRAY['ACTIVA'::character varying, 'VENCIDA'::character varying, 'CANCELADA'::character varying])::text[])))
);


--
-- Name: care_appointments care_appointments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_appointments
    ADD CONSTRAINT care_appointments_pkey PRIMARY KEY (id);


--
-- Name: care_instruction_versions care_instruction_versions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_instruction_versions
    ADD CONSTRAINT care_instruction_versions_pkey PRIMARY KEY (id);


--
-- Name: care_items care_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_items
    ADD CONSTRAINT care_items_pkey PRIMARY KEY (id);


--
-- Name: care_record_edit_history care_record_edit_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_record_edit_history
    ADD CONSTRAINT care_record_edit_history_pkey PRIMARY KEY (care_record_id, version);


--
-- Name: care_records care_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_records
    ADD CONSTRAINT care_records_pkey PRIMARY KEY (id);


--
-- Name: care_treatments care_treatments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_treatments
    ADD CONSTRAINT care_treatments_pkey PRIMARY KEY (id);


--
-- Name: care_vaccinations care_vaccinations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_vaccinations
    ADD CONSTRAINT care_vaccinations_pkey PRIMARY KEY (id);


--
-- Name: identity_accounts identity_accounts_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_accounts
    ADD CONSTRAINT identity_accounts_email_key UNIQUE (email);


--
-- Name: identity_accounts identity_accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_accounts
    ADD CONSTRAINT identity_accounts_pkey PRIMARY KEY (id);


--
-- Name: identity_email_delivery_gate identity_email_delivery_gate_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_email_delivery_gate
    ADD CONSTRAINT identity_email_delivery_gate_pkey PRIMARY KEY (id);


--
-- Name: identity_email_outbox identity_email_outbox_claim_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_claim_id_key UNIQUE (claim_id);


--
-- Name: identity_email_outbox identity_email_outbox_idempotency_key_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_idempotency_key_key UNIQUE (idempotency_key);


--
-- Name: identity_email_outbox identity_email_outbox_nonce_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_nonce_key UNIQUE (nonce);


--
-- Name: identity_email_outbox identity_email_outbox_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_pkey PRIMARY KEY (id);


--
-- Name: identity_email_outbox identity_email_outbox_purpose_emission_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_purpose_emission_id_key UNIQUE (purpose, emission_id);


--
-- Name: identity_password_recovery identity_password_recovery_emission_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_password_recovery
    ADD CONSTRAINT identity_password_recovery_emission_id_key UNIQUE (emission_id);


--
-- Name: identity_password_recovery identity_password_recovery_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_password_recovery
    ADD CONSTRAINT identity_password_recovery_pkey PRIMARY KEY (account_id);


--
-- Name: identity_refresh_tokens identity_refresh_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_refresh_tokens
    ADD CONSTRAINT identity_refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: identity_refresh_tokens identity_refresh_tokens_token_digest_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_refresh_tokens
    ADD CONSTRAINT identity_refresh_tokens_token_digest_key UNIQUE (token_digest);


--
-- Name: identity_session_tokens identity_session_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_pkey PRIMARY KEY (token_digest);


--
-- Name: identity_session_tokens identity_session_tokens_session_id_operation_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_session_id_operation_id_key UNIQUE (session_id, operation_id);


--
-- Name: identity_session_tokens identity_session_tokens_session_id_token_digest_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_session_id_token_digest_key UNIQUE (session_id, token_digest);


--
-- Name: identity_session_tokens identity_session_tokens_successor_digest_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_successor_digest_key UNIQUE (successor_digest);


--
-- Name: identity_sessions identity_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_sessions
    ADD CONSTRAINT identity_sessions_pkey PRIMARY KEY (id);


--
-- Name: linking_capacity linking_capacity_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.linking_capacity
    ADD CONSTRAINT linking_capacity_pkey PRIMARY KEY (vet_id);


--
-- Name: linking_invitations linking_invitations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.linking_invitations
    ADD CONSTRAINT linking_invitations_pkey PRIMARY KEY (id);


--
-- Name: linking_links linking_links_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.linking_links
    ADD CONSTRAINT linking_links_pkey PRIMARY KEY (id);


--
-- Name: livestock_animals livestock_animals_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_animals
    ADD CONSTRAINT livestock_animals_pkey PRIMARY KEY (id);


--
-- Name: livestock_code_changes livestock_code_changes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_code_changes
    ADD CONSTRAINT livestock_code_changes_pkey PRIMARY KEY (id);


--
-- Name: livestock_code_counters livestock_code_counters_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_code_counters
    ADD CONSTRAINT livestock_code_counters_pkey PRIMARY KEY (owner_id);


--
-- Name: livestock_farms livestock_farms_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_farms
    ADD CONSTRAINT livestock_farms_pkey PRIMARY KEY (id);


--
-- Name: livestock_inventory_capacity livestock_inventory_capacity_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_inventory_capacity
    ADD CONSTRAINT livestock_inventory_capacity_pkey PRIMARY KEY (owner_id);


--
-- Name: livestock_observations livestock_observations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_observations
    ADD CONSTRAINT livestock_observations_pkey PRIMARY KEY (id);


--
-- Name: livestock_species livestock_species_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_species
    ADD CONSTRAINT livestock_species_name_key UNIQUE (name);


--
-- Name: livestock_species livestock_species_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_species
    ADD CONSTRAINT livestock_species_pkey PRIMARY KEY (id);


--
-- Name: notification_notifications notification_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_notifications
    ADD CONSTRAINT notification_notifications_pkey PRIMARY KEY (id);


--
-- Name: subscriptions_payments subscriptions_payments_gateway_ref_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions_payments
    ADD CONSTRAINT subscriptions_payments_gateway_ref_key UNIQUE (gateway_ref);


--
-- Name: subscriptions_payments subscriptions_payments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions_payments
    ADD CONSTRAINT subscriptions_payments_pkey PRIMARY KEY (id);


--
-- Name: subscriptions_plans subscriptions_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions_plans
    ADD CONSTRAINT subscriptions_plans_pkey PRIMARY KEY (id);


--
-- Name: subscriptions_subscriptions subscriptions_subscriptions_account_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions_subscriptions
    ADD CONSTRAINT subscriptions_subscriptions_account_id_key UNIQUE (account_id);


--
-- Name: subscriptions_subscriptions subscriptions_subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions_subscriptions
    ADD CONSTRAINT subscriptions_subscriptions_pkey PRIMARY KEY (id);


--
-- Name: livestock_animal_codes uq_animal_codes_owner_code; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_animal_codes
    ADD CONSTRAINT uq_animal_codes_owner_code PRIMARY KEY (owner_id, code);


--
-- Name: care_records uq_care_records_appointment; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_records
    ADD CONSTRAINT uq_care_records_appointment UNIQUE (appointment_id);


--
-- Name: livestock_animals uq_livestock_animal_owner_code; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_animals
    ADD CONSTRAINT uq_livestock_animal_owner_code UNIQUE (owner_id, code);


--
-- Name: livestock_animals uq_livestock_owner_animal; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_animals
    ADD CONSTRAINT uq_livestock_owner_animal UNIQUE (owner_id, id);


--
-- Name: identity_email_outbox_due; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX identity_email_outbox_due ON public.identity_email_outbox USING btree (next_attempt_at) WHERE ((state)::text = ANY ((ARRAY['PENDING'::character varying, 'RETRY_WAIT'::character varying, 'PROCESSING'::character varying])::text[]));


--
-- Name: identity_email_outbox_retention; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX identity_email_outbox_retention ON public.identity_email_outbox USING btree (completed_at) WHERE (completed_at IS NOT NULL);


--
-- Name: identity_verification_emission_unique; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX identity_verification_emission_unique ON public.identity_accounts USING btree (verification_emission_id);


--
-- Name: idx_animal_code_changes; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_animal_code_changes ON public.livestock_code_changes USING btree (animal_id, changed_at);


--
-- Name: idx_animals_farm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_animals_farm ON public.livestock_animals USING btree (farm_id);


--
-- Name: idx_animals_owner_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_animals_owner_status ON public.livestock_animals USING btree (owner_id, status);


--
-- Name: idx_animals_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_animals_search ON public.livestock_animals USING btree (farm_id, code, name);


--
-- Name: idx_animals_species; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_animals_species ON public.livestock_animals USING btree (farm_id, species_id);


--
-- Name: idx_appointments_owner; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_appointments_owner ON public.care_appointments USING btree (owner_id, scheduled_at);


--
-- Name: idx_appointments_vet_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_appointments_vet_date ON public.care_appointments USING btree (veterinarian_id, scheduled_at);


--
-- Name: idx_care_items_record_order; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_care_items_record_order ON public.care_items USING btree (care_record_id, created_at DESC, id DESC);


--
-- Name: idx_care_records_animal; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_care_records_animal ON public.care_records USING btree (animal_id, attention_date DESC);


--
-- Name: idx_care_records_owner; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_care_records_owner ON public.care_records USING btree (owner_id, id);


--
-- Name: idx_care_records_vet; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_care_records_vet ON public.care_records USING btree (veterinarian_id, attention_date DESC);


--
-- Name: idx_identity_session_tokens_session; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_identity_session_tokens_session ON public.identity_session_tokens USING btree (session_id);


--
-- Name: idx_identity_sessions_account; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_identity_sessions_account ON public.identity_sessions USING btree (account_id);


--
-- Name: idx_instructions_record; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_instructions_record ON public.care_instruction_versions USING btree (care_record_id, created_at DESC);


--
-- Name: idx_invitations_vet_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_invitations_vet_status ON public.linking_invitations USING btree (vet_id, status);


--
-- Name: idx_links_farmer_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_links_farmer_active ON public.linking_links USING btree (farmer_id, status);


--
-- Name: idx_links_vet_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_links_vet_active ON public.linking_links USING btree (vet_id, status);


--
-- Name: idx_notifications_user; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_user ON public.notification_notifications USING btree (user_id, is_read, created_at DESC);


--
-- Name: idx_observations_animal; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_observations_animal ON public.livestock_observations USING btree (animal_id, created_at DESC);


--
-- Name: idx_refresh_tokens_account; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_refresh_tokens_account ON public.identity_refresh_tokens USING btree (account_id);


--
-- Name: idx_reserved_codes_animal; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reserved_codes_animal ON public.livestock_animal_codes USING btree (animal_id);


--
-- Name: idx_subscriptions_account; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_subscriptions_account ON public.subscriptions_subscriptions USING btree (account_id);


--
-- Name: uq_active_link; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_active_link ON public.linking_links USING btree (farmer_id, vet_id) WHERE ((status)::text = 'ACTIVA'::text);


--
-- Name: uq_invitation_pending; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_invitation_pending ON public.linking_invitations USING btree (farmer_id, vet_id) WHERE ((status)::text = 'PENDIENTE'::text);


--
-- Name: care_appointments care_require_future_schedule; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER care_require_future_schedule BEFORE INSERT OR UPDATE OF scheduled_at ON public.care_appointments FOR EACH ROW EXECUTE FUNCTION public.care_require_future_schedule();


--
-- Name: identity_email_outbox identity_email_outbox_guard; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER identity_email_outbox_guard BEFORE UPDATE ON public.identity_email_outbox FOR EACH ROW EXECUTE FUNCTION public.identity_email_outbox_guard();


--
-- Name: identity_accounts identity_email_verification_proof_guard; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER identity_email_verification_proof_guard BEFORE UPDATE ON public.identity_accounts FOR EACH ROW EXECUTE FUNCTION public.identity_email_verification_proof_guard();


--
-- Name: identity_accounts identity_sensitive_session_revocation; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER identity_sensitive_session_revocation AFTER UPDATE ON public.identity_accounts FOR EACH ROW EXECUTE FUNCTION public.identity_revoke_sensitive_sessions();


--
-- Name: identity_session_tokens identity_session_token_expiry; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER identity_session_token_expiry BEFORE INSERT OR UPDATE OF expires_at, session_id ON public.identity_session_tokens FOR EACH ROW EXECUTE FUNCTION public.identity_bound_session_token();


--
-- Name: livestock_code_changes protect_code_changes; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER protect_code_changes BEFORE DELETE OR UPDATE ON public.livestock_code_changes FOR EACH ROW EXECUTE FUNCTION public.livestock_protect_code_history();


--
-- Name: livestock_animal_codes protect_reserved_codes; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER protect_reserved_codes BEFORE DELETE OR UPDATE ON public.livestock_animal_codes FOR EACH ROW EXECUTE FUNCTION public.livestock_protect_code_history();


--
-- Name: livestock_animals reserve_animal_code; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER reserve_animal_code BEFORE INSERT OR UPDATE ON public.livestock_animals FOR EACH ROW EXECUTE FUNCTION public.livestock_reserve_animal_code();


--
-- Name: care_instruction_versions care_instruction_versions_care_record_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_instruction_versions
    ADD CONSTRAINT care_instruction_versions_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id) ON DELETE CASCADE;


--
-- Name: care_items care_items_care_record_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_items
    ADD CONSTRAINT care_items_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id);


--
-- Name: care_record_edit_history care_record_edit_history_care_record_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_record_edit_history
    ADD CONSTRAINT care_record_edit_history_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id);


--
-- Name: care_records care_records_appointment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_records
    ADD CONSTRAINT care_records_appointment_id_fkey FOREIGN KEY (appointment_id) REFERENCES public.care_appointments(id) ON DELETE SET NULL;


--
-- Name: care_treatments care_treatments_care_record_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_treatments
    ADD CONSTRAINT care_treatments_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id) ON DELETE CASCADE;


--
-- Name: care_vaccinations care_vaccinations_care_record_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.care_vaccinations
    ADD CONSTRAINT care_vaccinations_care_record_id_fkey FOREIGN KEY (care_record_id) REFERENCES public.care_records(id) ON DELETE CASCADE;


--
-- Name: livestock_animal_codes fk_reserved_animal; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_animal_codes
    ADD CONSTRAINT fk_reserved_animal FOREIGN KEY (owner_id, animal_id) REFERENCES public.livestock_animals(owner_id, id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: identity_email_outbox identity_email_outbox_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_email_outbox
    ADD CONSTRAINT identity_email_outbox_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.identity_accounts(id) ON DELETE CASCADE;


--
-- Name: identity_password_recovery identity_password_recovery_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_password_recovery
    ADD CONSTRAINT identity_password_recovery_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.identity_accounts(id) ON DELETE CASCADE;


--
-- Name: identity_refresh_tokens identity_refresh_tokens_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_refresh_tokens
    ADD CONSTRAINT identity_refresh_tokens_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.identity_accounts(id) ON DELETE CASCADE;


--
-- Name: identity_session_tokens identity_session_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.identity_sessions(id) ON DELETE CASCADE;


--
-- Name: identity_session_tokens identity_session_tokens_session_id_successor_digest_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_session_tokens
    ADD CONSTRAINT identity_session_tokens_session_id_successor_digest_fkey FOREIGN KEY (session_id, successor_digest) REFERENCES public.identity_session_tokens(session_id, token_digest);


--
-- Name: identity_sessions identity_sessions_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.identity_sessions
    ADD CONSTRAINT identity_sessions_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.identity_accounts(id) ON DELETE CASCADE;


--
-- Name: linking_links linking_links_invitation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.linking_links
    ADD CONSTRAINT linking_links_invitation_id_fkey FOREIGN KEY (invitation_id) REFERENCES public.linking_invitations(id);


--
-- Name: livestock_animals livestock_animals_farm_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_animals
    ADD CONSTRAINT livestock_animals_farm_id_fkey FOREIGN KEY (farm_id) REFERENCES public.livestock_farms(id) ON DELETE CASCADE;


--
-- Name: livestock_animals livestock_animals_species_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_animals
    ADD CONSTRAINT livestock_animals_species_id_fkey FOREIGN KEY (species_id) REFERENCES public.livestock_species(id);


--
-- Name: livestock_code_changes livestock_code_changes_animal_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_code_changes
    ADD CONSTRAINT livestock_code_changes_animal_id_fkey FOREIGN KEY (animal_id) REFERENCES public.livestock_animals(id);


--
-- Name: livestock_observations livestock_observations_animal_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livestock_observations
    ADD CONSTRAINT livestock_observations_animal_id_fkey FOREIGN KEY (animal_id) REFERENCES public.livestock_animals(id) ON DELETE CASCADE;


--
-- Name: subscriptions_payments subscriptions_payments_subscription_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions_payments
    ADD CONSTRAINT subscriptions_payments_subscription_id_fkey FOREIGN KEY (subscription_id) REFERENCES public.subscriptions_subscriptions(id);


--
-- Name: subscriptions_subscriptions subscriptions_subscriptions_plan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions_subscriptions
    ADD CONSTRAINT subscriptions_subscriptions_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES public.subscriptions_plans(id);


--
-- PostgreSQL database dump complete
--
