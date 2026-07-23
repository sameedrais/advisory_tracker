--
-- PostgreSQL database dump
--

\restrict gBjTm8pFAOOeV3Hv9Ll4nEN1ekv8xf5faAOhUBJKGy1Rsgp3h0GJBX9B8KtaItc

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: custom_advisories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.custom_advisories (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    exec_summary text NOT NULL,
    file_path character varying(255),
    url character varying(255),
    affected_products text,
    view_count integer DEFAULT 0,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    download_count integer DEFAULT 0
);


ALTER TABLE public.custom_advisories OWNER TO postgres;

--
-- Name: custom_advisories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.custom_advisories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.custom_advisories_id_seq OWNER TO postgres;

--
-- Name: custom_advisories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.custom_advisories_id_seq OWNED BY public.custom_advisories.id;


--
-- Name: edited_entries_tracking; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.edited_entries_tracking (
    id integer NOT NULL,
    user_id integer NOT NULL,
    sheet_id integer NOT NULL,
    entry_id integer NOT NULL,
    response_id integer,
    first_edited_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    last_edited_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    edit_count integer DEFAULT 1
);


ALTER TABLE public.edited_entries_tracking OWNER TO postgres;

--
-- Name: edited_entries_tracking_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.edited_entries_tracking_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.edited_entries_tracking_id_seq OWNER TO postgres;

--
-- Name: edited_entries_tracking_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.edited_entries_tracking_id_seq OWNED BY public.edited_entries_tracking.id;


--
-- Name: entry_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entry_logs (
    id integer NOT NULL,
    entry_id integer NOT NULL,
    user_id integer,
    action character varying(255) NOT NULL,
    details text,
    metadata json,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.entry_logs OWNER TO postgres;

--
-- Name: entry_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.entry_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.entry_logs_id_seq OWNER TO postgres;

--
-- Name: entry_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.entry_logs_id_seq OWNED BY public.entry_logs.id;


--
-- Name: knex_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.knex_migrations (
    id integer NOT NULL,
    name character varying(255),
    batch integer,
    migration_time timestamp with time zone
);


ALTER TABLE public.knex_migrations OWNER TO postgres;

--
-- Name: knex_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.knex_migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.knex_migrations_id_seq OWNER TO postgres;

--
-- Name: knex_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.knex_migrations_id_seq OWNED BY public.knex_migrations.id;


--
-- Name: knex_migrations_lock; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.knex_migrations_lock (
    index integer NOT NULL,
    is_locked integer
);


ALTER TABLE public.knex_migrations_lock OWNER TO postgres;

--
-- Name: knex_migrations_lock_index_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.knex_migrations_lock_index_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.knex_migrations_lock_index_seq OWNER TO postgres;

--
-- Name: knex_migrations_lock_index_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.knex_migrations_lock_index_seq OWNED BY public.knex_migrations_lock.index;


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notifications (
    id integer NOT NULL,
    user_id integer,
    admin_id integer,
    type character varying(255) NOT NULL,
    title character varying(255) NOT NULL,
    message text,
    entry_id integer,
    is_read boolean DEFAULT false,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    read_at timestamp with time zone,
    data jsonb
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.notifications_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.notifications_id_seq OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.notifications_id_seq OWNED BY public.notifications.id;


--
-- Name: permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.permissions (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255),
    resource character varying(255) NOT NULL,
    action character varying(255) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.permissions OWNER TO postgres;

--
-- Name: permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.permissions_id_seq OWNER TO postgres;

--
-- Name: permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.permissions_id_seq OWNED BY public.permissions.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    vendor_id integer,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: role_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role_permissions (
    id integer NOT NULL,
    role_id integer NOT NULL,
    permission_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.role_permissions OWNER TO postgres;

--
-- Name: role_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.role_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.role_permissions_id_seq OWNER TO postgres;

--
-- Name: role_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.role_permissions_id_seq OWNED BY public.role_permissions.id;


--
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255),
    is_active boolean DEFAULT true,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO postgres;

--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: sheet_entries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sheet_entries (
    id integer NOT NULL,
    sheet_id integer,
    product_name character varying(1000),
    status character varying(255),
    deployed_in_ke character varying(255),
    team character varying(255),
    date character varying(255),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    product_id integer,
    vendor_id integer,
    oem_vendor character varying(255),
    source character varying(255),
    risk_level character varying(255),
    cve character varying(2000),
    distribution_site character varying(255),
    vendor_contacted text DEFAULT 'N'::text,
    vendor_contact_date date,
    patching_est_release_date date,
    implementation_date date,
    compensatory_controls_provided text DEFAULT 'N'::text,
    compensatory_controls_details character varying(255),
    estimated_time character varying(255),
    comments text,
    current_status character varying(255),
    patching text,
    site character varying(255) DEFAULT NULL::character varying,
    estimated_completion_date date,
    assigned_team character varying(255),
    assigned_to integer,
    selected_at timestamp with time zone,
    is_completed boolean DEFAULT false,
    completed_at timestamp with time zone,
    product_price numeric(10,2),
    technical_specs text,
    advisory_id character varying(255),
    advisory_title character varying(255),
    advisory_link character varying(255),
    advisory_date date,
    advisory_type character varying(255),
    CONSTRAINT sheet_entries_compensatory_controls_provided_check CHECK ((compensatory_controls_provided = ANY (ARRAY['Y'::text, 'N'::text, 'Yes'::text, 'No'::text]))),
    CONSTRAINT sheet_entries_vendor_contacted_check CHECK ((vendor_contacted = ANY (ARRAY['Y'::text, 'N'::text, 'Yes'::text, 'No'::text])))
);


ALTER TABLE public.sheet_entries OWNER TO postgres;

--
-- Name: COLUMN sheet_entries.advisory_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sheet_entries.advisory_id IS 'CISA advisory ID (e.g., ICSA-25-001)';


--
-- Name: COLUMN sheet_entries.advisory_title; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sheet_entries.advisory_title IS 'CISA advisory title';


--
-- Name: COLUMN sheet_entries.advisory_link; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sheet_entries.advisory_link IS 'CISA advisory URL';


--
-- Name: COLUMN sheet_entries.advisory_date; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sheet_entries.advisory_date IS 'CISA advisory publication date';


--
-- Name: COLUMN sheet_entries.advisory_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sheet_entries.advisory_type IS 'CISA advisory type (ICS Advisory, etc.)';


--
-- Name: sheet_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sheet_entries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sheet_entries_id_seq OWNER TO postgres;

--
-- Name: sheet_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sheet_entries_id_seq OWNED BY public.sheet_entries.id;


--
-- Name: sheet_responses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sheet_responses (
    id integer NOT NULL,
    team_sheet_id integer NOT NULL,
    original_entry_id integer NOT NULL,
    status character varying(255),
    current_status character varying(255),
    deployed_in_ke character varying(50),
    vendor_contact_date date,
    patching_est_release_date date,
    implementation_date date,
    estimated_completion_date date,
    vendor_contacted character varying(10),
    compensatory_controls_provided character varying(10),
    compensatory_controls_details text,
    estimated_time character varying(255),
    comments text,
    updated_by integer,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    site character varying(255)
);


ALTER TABLE public.sheet_responses OWNER TO postgres;

--
-- Name: sheet_responses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sheet_responses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sheet_responses_id_seq OWNER TO postgres;

--
-- Name: sheet_responses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sheet_responses_id_seq OWNED BY public.sheet_responses.id;


--
-- Name: sheets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sheets (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    file_name character varying(255) NOT NULL,
    file_path character varying(255) NOT NULL,
    month_year date NOT NULL,
    uploaded_by integer NOT NULL,
    status text DEFAULT 'draft'::text,
    distributed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    distributed_to_teams json,
    CONSTRAINT sheets_status_check CHECK ((status = ANY (ARRAY['draft'::text, 'distributed'::text, 'in_progress'::text, 'completed'::text])))
);


ALTER TABLE public.sheets OWNER TO postgres;

--
-- Name: sheets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sheets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sheets_id_seq OWNER TO postgres;

--
-- Name: sheets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sheets_id_seq OWNED BY public.sheets.id;


--
-- Name: team_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.team_products (
    id integer NOT NULL,
    team_id integer NOT NULL,
    product_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.team_products OWNER TO postgres;

--
-- Name: team_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.team_products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.team_products_id_seq OWNER TO postgres;

--
-- Name: team_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.team_products_id_seq OWNED BY public.team_products.id;


--
-- Name: team_sheet_responses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.team_sheet_responses (
    id integer NOT NULL,
    team_sheet_id integer,
    response_data text,
    submitted_by integer,
    submitted_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.team_sheet_responses OWNER TO postgres;

--
-- Name: team_sheet_responses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.team_sheet_responses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.team_sheet_responses_id_seq OWNER TO postgres;

--
-- Name: team_sheet_responses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.team_sheet_responses_id_seq OWNED BY public.team_sheet_responses.id;


--
-- Name: team_sheets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.team_sheets (
    id integer NOT NULL,
    sheet_id integer NOT NULL,
    team_id integer NOT NULL,
    status text DEFAULT 'assigned'::text,
    assigned_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    completed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    assigned_by integer,
    started_by integer,
    completed_by integer,
    started_at timestamp with time zone,
    CONSTRAINT team_sheets_status_check CHECK ((status = ANY (ARRAY['assigned'::text, 'in_progress'::text, 'completed'::text])))
);


ALTER TABLE public.team_sheets OWNER TO postgres;

--
-- Name: team_sheets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.team_sheets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.team_sheets_id_seq OWNER TO postgres;

--
-- Name: team_sheets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.team_sheets_id_seq OWNED BY public.team_sheets.id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teams (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255),
    is_active boolean DEFAULT true,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.teams OWNER TO postgres;

--
-- Name: teams_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teams_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teams_id_seq OWNER TO postgres;

--
-- Name: teams_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teams_id_seq OWNED BY public.teams.id;


--
-- Name: user_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_permissions (
    id integer NOT NULL,
    user_id integer,
    permission character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.user_permissions OWNER TO postgres;

--
-- Name: user_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_permissions_id_seq OWNER TO postgres;

--
-- Name: user_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_permissions_id_seq OWNED BY public.user_permissions.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    password_hash character varying(255) NOT NULL,
    first_name character varying(255) NOT NULL,
    last_name character varying(255) NOT NULL,
    role_id integer,
    team_id integer,
    is_active boolean DEFAULT true,
    last_login timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    site character varying(255)
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: vendors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vendors (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.vendors OWNER TO postgres;

--
-- Name: vendors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vendors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vendors_id_seq OWNER TO postgres;

--
-- Name: vendors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vendors_id_seq OWNED BY public.vendors.id;


--
-- Name: custom_advisories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.custom_advisories ALTER COLUMN id SET DEFAULT nextval('public.custom_advisories_id_seq'::regclass);


--
-- Name: edited_entries_tracking id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edited_entries_tracking ALTER COLUMN id SET DEFAULT nextval('public.edited_entries_tracking_id_seq'::regclass);


--
-- Name: entry_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entry_logs ALTER COLUMN id SET DEFAULT nextval('public.entry_logs_id_seq'::regclass);


--
-- Name: knex_migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.knex_migrations ALTER COLUMN id SET DEFAULT nextval('public.knex_migrations_id_seq'::regclass);


--
-- Name: knex_migrations_lock index; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.knex_migrations_lock ALTER COLUMN index SET DEFAULT nextval('public.knex_migrations_lock_index_seq'::regclass);


--
-- Name: notifications id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications ALTER COLUMN id SET DEFAULT nextval('public.notifications_id_seq'::regclass);


--
-- Name: permissions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissions ALTER COLUMN id SET DEFAULT nextval('public.permissions_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: role_permissions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions ALTER COLUMN id SET DEFAULT nextval('public.role_permissions_id_seq'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: sheet_entries id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_entries ALTER COLUMN id SET DEFAULT nextval('public.sheet_entries_id_seq'::regclass);


--
-- Name: sheet_responses id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_responses ALTER COLUMN id SET DEFAULT nextval('public.sheet_responses_id_seq'::regclass);


--
-- Name: sheets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheets ALTER COLUMN id SET DEFAULT nextval('public.sheets_id_seq'::regclass);


--
-- Name: team_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_products ALTER COLUMN id SET DEFAULT nextval('public.team_products_id_seq'::regclass);


--
-- Name: team_sheet_responses id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_sheet_responses ALTER COLUMN id SET DEFAULT nextval('public.team_sheet_responses_id_seq'::regclass);


--
-- Name: team_sheets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_sheets ALTER COLUMN id SET DEFAULT nextval('public.team_sheets_id_seq'::regclass);


--
-- Name: teams id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teams ALTER COLUMN id SET DEFAULT nextval('public.teams_id_seq'::regclass);


--
-- Name: user_permissions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_permissions ALTER COLUMN id SET DEFAULT nextval('public.user_permissions_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: vendors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendors ALTER COLUMN id SET DEFAULT nextval('public.vendors_id_seq'::regclass);


--
-- Data for Name: custom_advisories; Type: TABLE DATA; Schema: public; Owner: postgres
--


--
-- Data for Name: custom_advisories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.custom_advisories (id, title, exec_summary, file_path, url, affected_products, view_count, created_at, updated_at, download_count) FROM stdin;
1	CISA ICS Advisory Digest – April 2026	Summary of ICS/SCADA advisories published by CISA in April 2026. Critical vulnerabilities were identified in ABB, Siemens, and Schneider Electric products commonly deployed in operational technology environments. Teams are advised to review and assess impact against their installed base.	\N	https://www.cisa.gov/ics-advisories	ABB Ability Symphony Plus, Siemens SINEC NMS, Schneider Electric EcoStruxure	14	2026-07-21 17:50:00+05	2026-07-21 17:50:00+05	3
2	CISA ICS Advisory Digest – May 2026	May 2026 CISA advisory digest covering vulnerabilities in Siemens SIPROTEC 5, Rockwell Automation Arena Simulation, Fortinet FortiOS, and Cisco Industrial Network Director. Several critical-rated CVEs require immediate patching or compensatory controls.	\N	https://www.cisa.gov/ics-advisories	Siemens SIPROTEC 5, Rockwell Automation Arena, Fortinet FortiOS, Cisco IND	8	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	2
3	CISA ICS Advisory Digest – June 2026	June 2026 CISA advisory digest. High and critical vulnerabilities reported across Delta Electronics PLCs, Schneider Electric RTU/protection relays, Rockwell Automation FactoryTalk, and Siemens SIMATIC WinCC. OT/SCADA teams must prioritise assessment of deployed products.	\N	https://www.cisa.gov/ics-advisories	Delta Electronics DVP PLC, Schneider Electric EasyLogic, Rockwell FactoryTalk, Siemens SIMATIC	22	2026-07-22 13:05:00+05	2026-07-22 13:05:00+05	7
\.


--
-- Data for Name: edited_entries_tracking; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.edited_entries_tracking (id, user_id, sheet_id, entry_id, response_id, first_edited_at, last_edited_at, edit_count) FROM stdin;
1	71	128	8549	5635	2026-07-22 14:10:00+05	2026-07-22 14:15:00+05	2
2	71	128	8552	5638	2026-07-22 14:20:00+05	2026-07-22 14:25:00+05	1
3	71	130	8587	\N	2026-07-22 15:00:00+05	2026-07-22 15:05:00+05	1
4	71	130	8616	\N	2026-07-22 15:10:00+05	2026-07-22 15:12:00+05	1
\.


--
-- Data for Name: entry_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entry_logs (id, entry_id, user_id, action, details, metadata, created_at, updated_at) FROM stdin;
1	8549	70	created	Entry created during sheet distribution	\N	2026-07-21 17:48:16+05	2026-07-21 17:48:16+05
2	8549	71	updated	Status updated to Under Review	{"field": "status", "old": null, "new": "Under Review"}	2026-07-22 14:15:00+05	2026-07-22 14:15:00+05
3	8552	71	updated	Vendor contact initiated	{"field": "vendor_contacted", "old": "N", "new": "Y"}	2026-07-22 14:25:00+05	2026-07-22 14:25:00+05
4	8616	71	updated	Compensatory controls documented	{"field": "compensatory_controls_provided", "old": "N", "new": "Y"}	2026-07-22 15:12:00+05	2026-07-22 15:12:00+05
\.


--
-- Data for Name: knex_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.knex_migrations (id, name, batch, migration_time) FROM stdin;
5	20241219_001_create_rbac_tables.js	1	2025-07-28 16:31:54.975+05
6	20241219_002_create_teams_and_sheets.js	1	2025-07-28 16:31:55.005+05
7	20241219_003_create_products_vendors.js	2	2025-07-29 10:48:07.66+05
8	20241219_004_add_product_vendor_to_entries.js	2	2025-07-29 10:48:07.668+05
9	20241219_004_simplify_vendors_products.js	3	2025-07-29 11:04:59.459+05
10	20241219_005_add_missing_columns.js	4	2025-07-29 11:05:47.605+05
11	20241219_006_fix_technical_specs_type.js	5	2025-07-29 11:07:59.512+05
12	20241219_006_add_comprehensive_columns.js	6	2025-07-29 11:10:18.201+05
16	20250729075832_create_user_permissions_table.js	7	2025-07-29 12:59:00.889+05
17	20250729102000_add_site_field_to_sheet_entries.js	8	2025-07-29 15:30:35.502+05
18	20250729120000_add_estimated_completion_date.js	9	2025-07-29 15:57:46.719+05
19	20250729130000_create_notifications_table.js	10	2025-07-29 16:09:48.756+05
20	20241229_008_update_users_table.js	11	\N
21	20250729101500_add_conditional_fields_to_sheet_entries.js	12	\N
22	20250731_fix_team_sheets.js	13	\N
23	20250731_create_sheet_responses.js	14	\N
30	20250807_001_add_entry_locking.js	21	2025-08-07 16:51:29.054+05
31	20241219_003_create_sheet_entries.js	22	2026-07-22 11:10:50.42+05
32	20241219_006_simplify_vendors_products.js	22	2026-07-22 11:10:50.453+05
33	20241219_015_create_notifications_table.js	22	2026-07-22 11:10:50.454+05
34	20241219_016_fix_team_sheets.js	22	2026-07-22 11:10:50.462+05
35	20241220_001_refactor_sheet_responses.js	22	2026-07-22 11:10:50.472+05
36	20250102_002_add_data_column_to_notifications.js	22	2026-07-22 11:10:50.477+05
37	20250801_create_edited_entries_tracking.js	22	2026-07-22 11:10:50.478+05
38	20250813202628_add_missing_sheet_response_columns.js	22	2026-07-22 11:10:50.484+05
39	20250814_drop_file_type_column.js	22	2026-07-22 11:10:50.488+05
40	20250801_add_generation_workflow_support.js	22	2026-07-22 11:10:50.488+05
41	20260511115136_create_custom_advisories.js	22	2026-07-22 11:10:50.488+05
42	20241219_005_add_product_vendor_to_entries.js	23	2026-07-22 11:17:18.244+05
43	20241219_009_fix_technical_specs_type.js	23	2026-07-22 11:17:18.262+05
44	20241219_011_create_user_permissions_table.js	23	2026-07-22 11:17:18.263+05
45	20241220_002_add_original_entry_id.js	23	2026-07-22 11:17:18.264+05
46	20241220_003_add_site_column.js	23	2026-07-22 11:17:18.264+05
47	20250102_001_add_cisa_advisory_metadata.js	23	2026-07-22 11:17:18.284+05
48	20250801_create_entry_logs_table.js	23	2026-07-22 11:17:18.32+05
49	20250801_fix_cve_column_length.js	23	2026-07-22 11:17:18.321+05
50	20250812071900_add_site_column.js	23	2026-07-22 11:17:18.322+05
51	20260512_001_create_custom_advisories.js	23	2026-07-22 11:17:18.328+05
52	20260601_001_update_custom_advisory_stats.js	23	2026-07-22 11:17:18.33+05
53	20260721_001_create_team_products.js	24	2026-07-22 11:23:21.826+05
\.


--
-- Data for Name: knex_migrations_lock; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.knex_migrations_lock (index, is_locked) FROM stdin;
3	0
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (id, user_id, admin_id, type, title, message, entry_id, is_read, created_at, read_at, data) FROM stdin;
1	\N	\N	info	System Initialized	Advisory Tracker system has been initialized with current CISA ICS advisory data.	\N	t	2026-07-20 00:20:00+05	2026-07-20 00:20:00+05	\N
2	\N	\N	info	Sheet Uploaded – April 2026	Monthly Advisory Report for April 2026 has been uploaded and is ready for distribution.	\N	t	2026-07-21 17:48:16+05	2026-07-21 17:48:16+05	\N
3	\N	\N	info	Sheet Distributed – April 2026	Monthly Advisory Report for April 2026 has been distributed to all 7 teams.	\N	t	2026-07-21 17:48:53+05	2026-07-21 17:48:53+05	\N
4	\N	\N	info	Sheet Uploaded – May 2026	Monthly Advisory Report for May 2026 has been uploaded and distributed to all teams.	\N	t	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	\N
5	\N	\N	info	Sheet Uploaded – June 2026	Monthly Advisory Report for June 2026 has been uploaded with 48 advisory entries covering ICS/SCADA vulnerabilities.	\N	f	2026-07-22 13:01:37+05	\N	\N
6	\N	\N	info	Sheet Distributed – June 2026	Monthly Advisory Report for June 2026 has been distributed to all 7 teams.	\N	f	2026-07-22 13:54:00+05	\N	\N
7	71	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for June 2026. Please review and respond.	\N	f	2026-07-22 13:54:00+05	\N	{"action": "sheet_assigned", "sheet_id": 130, "sheet_title": "Monthly Advisory Report - 2026-June", "team_name": "Cyber Security"}
8	71	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for July 2026. Please review and respond.	\N	f	2026-07-22 13:56:44+05	\N	{"action": "sheet_assigned", "sheet_id": 131, "sheet_title": "Monthly Advisory Report - 2026-July", "team_name": "Cyber Security"}
9	71	\N	advisory_alert	Critical Advisory: FortiGate Firewall	A critical-severity advisory has been identified for FortiGate Firewall (CVE-2026-32756). Please assess impact on your deployed assets.	\N	f	2026-07-22 14:00:00+05	\N	{"advisory_id": "icsa-26-134-01", "risk_level": "Critical", "product": "FortiGate Firewall"}
10	\N	\N	info	Sheet Uploaded – July 2026	Monthly Advisory Report for July 2026 has been uploaded and distributed to all teams.	\N	f	2026-07-22 13:56:06+05	\N	\N
\.


--
-- Data for Name: permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.permissions (id, name, description, resource, action, created_at, updated_at) FROM stdin;
248	create_users	Create new users	users	create	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
249	read_users	View user information	users	read	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
250	update_users	Update user information	users	update	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
251	delete_users	Delete users	users	delete	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
252	create_roles	Create new roles	roles	create	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
253	read_roles	View role information	roles	read	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
254	update_roles	Update role information	roles	update	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
255	delete_roles	Delete roles	roles	delete	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
256	create_teams	Create new teams	teams	create	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
257	read_teams	View team information	teams	read	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
258	update_teams	Update team information	teams	update	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
259	delete_teams	Delete teams	teams	delete	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
260	manage_team_members	Add/remove team members	teams	manage_members	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
261	create_sheets	Create and upload new sheets	sheets	create	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
262	read_sheets	View sheet information	sheets	read	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
263	update_sheets	Update sheet information	sheets	update	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
264	delete_sheets	Delete sheets	sheets	delete	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
265	distribute_sheets	Distribute sheets to teams	sheets	distribute	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
266	fill_sheets	Fill out assigned sheets	sheets	fill	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
267	export_sheet_data	Export sheet response data	sheets	export	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
268	filter_sheet_data	Filter and analyze sheet response data	sheets	filter	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
269	view_monthly_summary	View monthly sheet summaries	sheets	view_summary	2026-07-20 00:19:06.667989+05	2026-07-20 00:19:06.667989+05
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, name, vendor_id, created_at, updated_at) FROM stdin;
9	Ability Symphony Plus	49	2026-07-22 11:33:40.295+05	2026-07-22 11:33:40.295+05
10	AC800M Product line (System 800xA)	49	2026-07-22 11:33:40.301+05	2026-07-22 11:33:40.301+05
11	SIMATIC S7-1200/1500 PLC	50	2026-07-22 11:33:40.302+05	2026-07-22 11:33:40.302+05
12	SICAM PAS/PQS	50	2026-07-22 11:33:40.304+05	2026-07-22 11:33:40.304+05
13	SINEC NMS	50	2026-07-22 11:33:40.305+05	2026-07-22 11:33:40.305+05
14	EcoStruxure Power SCADA	51	2026-07-22 11:33:40.306+05	2026-07-22 11:33:40.306+05
15	Modicon PLC	51	2026-07-22 11:33:40.307+05	2026-07-22 11:33:40.307+05
16	Allen-Bradley ControlLogix	52	2026-07-22 11:33:40.308+05	2026-07-22 11:33:40.308+05
17	FactoryTalk View	52	2026-07-22 11:33:40.309+05	2026-07-22 11:33:40.309+05
18	Milesight IoT Camera/Gateway	53	2026-07-22 11:33:40.311+05	2026-07-22 11:33:40.311+05
19	IP Camera/DVR Firmware	54	2026-07-22 11:33:40.312+05	2026-07-22 11:33:40.312+05
20	Cisco IOS XE Switches	55	2026-07-22 11:33:40.316+05	2026-07-22 11:33:40.316+05
21	Cisco ASA Firewall	55	2026-07-22 11:33:40.318+05	2026-07-22 11:33:40.318+05
22	FortiGate Firewall	56	2026-07-22 11:33:40.319+05	2026-07-22 11:33:40.319+05
23	FortiManager	56	2026-07-22 11:33:40.320+05	2026-07-22 11:33:40.320+05
24	Windows Server	57	2026-07-22 11:33:40.321+05	2026-07-22 11:33:40.321+05
25	Microsoft Exchange Server	57	2026-07-22 11:33:40.321+05	2026-07-22 11:33:40.321+05
26	Active Directory	57	2026-07-22 11:33:40.322+05	2026-07-22 11:33:40.322+05
27	vCenter Server	58	2026-07-22 11:33:40.323+05	2026-07-22 11:33:40.323+05
28	ESXi Hypervisor	58	2026-07-22 11:33:40.324+05	2026-07-22 11:33:40.324+05
29	PAN-OS Firewall	59	2026-07-22 11:33:40.326+05	2026-07-22 11:33:40.326+05
30	Junos OS Router/Switch	60	2026-07-22 11:33:40.327+05	2026-07-22 11:33:40.327+05
\.


--
-- Data for Name: role_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role_permissions (id, role_id, permission_id, created_at, updated_at) FROM stdin;
415	34	248	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
416	34	249	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
417	34	250	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
418	34	251	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
419	34	252	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
420	34	253	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
421	34	254	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
422	34	255	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
423	34	256	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
424	34	257	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
425	34	258	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
426	34	259	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
427	34	260	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
428	34	261	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
429	34	262	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
430	34	263	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
431	34	264	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
432	34	265	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
433	34	266	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
434	34	267	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
435	34	268	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
436	34	269	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
437	35	249	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
438	35	257	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
439	35	258	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
440	35	260	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
441	35	262	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
442	35	266	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
443	35	267	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
444	35	268	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
445	35	269	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
446	36	249	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
447	36	257	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
448	36	262	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
449	36	266	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id, name, description, is_active, created_at, updated_at) FROM stdin;
34	admin	System administrator with full access	t	2026-07-20 00:19:06.657173+05	2026-07-20 00:19:06.657173+05
35	team_lead	Team leader with team management permissions	t	2026-07-20 00:19:06.657173+05	2026-07-20 00:19:06.657173+05
36	team_member	Regular team member with basic permissions	t	2026-07-20 00:19:06.657173+05	2026-07-20 00:19:06.657173+05
\.


--
-- Data for Name: sheet_entries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sheet_entries (id, sheet_id, product_name, status, deployed_in_ke, team, date, created_at, updated_at, product_id, vendor_id, oem_vendor, source, risk_level, cve, distribution_site, vendor_contacted, vendor_contact_date, patching_est_release_date, implementation_date, compensatory_controls_provided, compensatory_controls_details, estimated_time, comments, current_status, patching, site, estimated_completion_date, assigned_team, assigned_to, selected_at, is_completed, completed_at, product_price, technical_specs, advisory_id, advisory_title, advisory_link, advisory_date, advisory_type) FROM stdin;
8549	128	Ability Symphony Plus	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	9	49	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-06	High	CVE-2023-5869, CVE-2023-39417, CVE-2024-7348, CVE-2024-0985	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-120-06	ABB Ability Symphony Plus	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-06	2026-04-30	ICS
8550	128	Ability Symphony Plus	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	9	49	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-05	High	CVE-2025-12485	\N	Y	2026-07-15	2026-09-01	\N	N	\N	\N	Vendor confirmed patch in development. ETA September 2026.	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-120-05	ABB Ability Symphony Plus (Update)	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-05	2026-04-30	ICS
8551	128	Ability OPTIMAX	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-04	High	CVE-2025-14510	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-120-04	ABB Ability OPTIMAX	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-04	2026-04-30	ICS
8552	128	Ability Edgenius	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-03	Critical	CVE-2025-10571	\N	N	\N	\N	\N	Y	Network segmentation applied; access restricted to authorized personnel only.	\N	Critical vuln – deployed compensatory controls pending patch.	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-120-03	ABB Ability Edgenius	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-03	2026-04-30	ICS
8553	128	Protection and Control IED Manager	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-02	Medium	CVE-2018-1002208	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-120-02	ABB Protection and Control IED Manager	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-02	2026-04-30	ICS
8554	128	AC800M Product line (System 800xA)	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	10	49	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-01	Medium	CVE-2025-3756	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-120-01	ABB AC800M (System 800xA)	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-01	2026-04-30	ICS
8563	128	Industrial Edge Management Pro V1	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-11	High	CVE-2026-33892	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-111-11	Siemens Industrial Edge Management Pro	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-11	2026-04-21	ICS
8565	128	SINEC NMS	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	13	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-09	High	CVE-2026-25654	\N	Y	2026-07-10	\N	\N	N	\N	2-3 weeks	Vendor patch available. Scheduled for deployment in maintenance window.	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-111-09	Siemens SINEC NMS	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-09	2026-04-21	ICS
8567	128	SCALANCE W721-1 RJ45	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-07	Critical	CVE-2020-24588, CVE-2020-26139, CVE-2022-31765, CVE-2022-36323, CVE-2023-44373	\N	N	\N	\N	\N	Y	WiFi management interface disabled; wired-only access enforced.	1 month	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-111-07	Siemens SCALANCE W721-1	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-07	2026-04-21	ICS
8571	128	SINEC NMS	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	13	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-03	High	CVE-2026-24032	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-111-03	Siemens SINEC NMS (Update B)	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-03	2026-04-21	ICS
8572	128	RUGGEDCOM CROSSBOW SAM-P	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-02	High	CVE-2026-27668	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-111-02	Siemens RUGGEDCOM CROSSBOW SAM-P	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-02	2026-04-21	ICS
8573	128	SIMATIC CN 4100	\N	N	\N	\N	2026-07-21 17:48:16.522+05	2026-07-21 17:48:16.522+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-01	Medium	CVE-2025-2884	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-111-01	Siemens SIMATIC CN 4100	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-01	2026-04-21	ICS
9001	129	SIPROTEC 5	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	12	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-141-01	Critical	CVE-2026-38412, CVE-2026-38413	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-141-01	Siemens SIPROTEC 5	https://www.cisa.gov/news-events/ics-advisories/icsa-26-141-01	2026-05-21	ICS
9002	129	ASPECT-Enterprise	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	9	49	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-141-02	High	CVE-2026-22312, CVE-2026-22313	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-141-02	ABB ASPECT-Enterprise	https://www.cisa.gov/news-events/ics-advisories/icsa-26-141-02	2026-05-21	ICS
9003	129	SAGE RTU	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	14	51	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-141-03	High	CVE-2026-19981, CVE-2026-19982	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-141-03	Schneider Electric SAGE RTU	https://www.cisa.gov/news-events/ics-advisories/icsa-26-141-03	2026-05-21	ICS
9004	129	Arena Simulation Software	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	16	52	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-141-04	Critical	CVE-2026-21453	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-141-04	Rockwell Automation Arena	https://www.cisa.gov/news-events/ics-advisories/icsa-26-141-04	2026-05-21	ICS
9005	129	FortiOS / FortiGate	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	22	56	Fortinet	https://www.cisa.gov/news-events/ics-advisories/icsa-26-134-01	Critical	CVE-2026-32756	\N	Y	2026-07-18	2026-08-01	\N	Y	SSL VPN access restricted to management VLAN only.	1 week	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-134-01	Fortinet FortiOS SSL VPN	https://www.cisa.gov/news-events/ics-advisories/icsa-26-134-01	2026-05-14	ICS
9006	129	Industrial Network Director	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	20	55	Cisco	https://www.cisa.gov/news-events/ics-advisories/icsa-26-134-03	High	CVE-2026-20352	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-134-03	Cisco Industrial Network Director	https://www.cisa.gov/news-events/ics-advisories/icsa-26-134-03	2026-05-14	ICS
9007	129	System Platform	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-127-01	Critical	CVE-2026-18752, CVE-2026-18753	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-127-01	AVEVA System Platform	https://www.cisa.gov/news-events/ics-advisories/icsa-26-127-01	2026-05-07	ICS
9008	129	Ovation DCS Workstation	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	\N	\N	Emerson	https://www.cisa.gov/news-events/ics-advisories/icsa-26-127-02	High	CVE-2026-17841	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-127-02	Emerson Ovation DCS	https://www.cisa.gov/news-events/ics-advisories/icsa-26-127-02	2026-05-07	ICS
9009	129	EcoStruxure Power SCADA Operation	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	14	51	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-127-03	High	CVE-2026-17904, CVE-2026-17905	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-127-03	Schneider Electric EcoStruxure Power SCADA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-127-03	2026-05-07	ICS
9010	129	Cisco ASA Software	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	21	55	Cisco	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-07	High	CVE-2026-13721	\N	Y	2026-07-20	\N	\N	N	\N	\N	Patch confirmed available from Cisco. Scheduling upgrade.	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-120-07	Cisco ASA Software	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-07	2026-04-30	ICS
9011	129	FactoryTalk Logix Echo	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	16	52	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-148-01	High	CVE-2026-24761	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-148-01	Rockwell Automation FactoryTalk Logix Echo	https://www.cisa.gov/news-events/ics-advisories/icsa-26-148-01	2026-05-28	ICS
9012	129	FortiManager	\N	N	\N	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	23	56	Fortinet	https://www.cisa.gov/news-events/ics-advisories/icsa-26-148-02	Critical	CVE-2026-33142	\N	N	\N	\N	\N	Y	FortiManager access restricted to management network segment only.	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-148-02	Fortinet FortiManager	https://www.cisa.gov/news-events/ics-advisories/icsa-26-148-02	2026-05-28	ICS
8584	130	DVP12SE PLC	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-181-07	Critical	CVE-2026-12819, CVE-2026-12818	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-181-07	Delta Electronics DVP12SE PLC	https://www.cisa.gov/news-events/ics-advisories/icsa-26-181-07	2026-06-30	ICS
8587	130	EasyLogic T150 Remote Terminal Unit	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	14	51	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-181-04	High	CVE-2026-9650, CVE-2026-9651	\N	Y	2026-07-15	2026-08-15	\N	N	\N	3 weeks	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-181-04	Schneider Electric EasyLogic T150	https://www.cisa.gov/news-events/ics-advisories/icsa-26-181-04	2026-06-30	ICS
8588	130	EcoStruxure IT Data Center Expert	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	14	51	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-181-03	Medium	CVE-2026-8045	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-181-03	Schneider Electric EcoStruxure IT DCE	https://www.cisa.gov/news-events/ics-advisories/icsa-26-181-03	2026-06-30	ICS
8590	130	MELSOFT Update Manager SW1DND-UDM-M	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-181-01	High	CVE-2025-53816, CVE-2025-53817, CVE-2025-55188, CVE-2025-11001	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-181-01	Mitsubishi Electric MELSOFT Update Manager	https://www.cisa.gov/news-events/ics-advisories/icsa-26-181-01	2026-06-30	ICS
8594	130	PowerLogic P7 Power Meter	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	14	51	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-176-07	High	CVE-2026-9716, CVE-2026-9717, CVE-2026-9718	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-176-07	Schneider Electric PowerLogic P7	https://www.cisa.gov/news-events/ics-advisories/icsa-26-176-07	2026-06-25	ICS
8604	130	SINEC INS	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	13	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-174-04	High	CVE-2026-46746, CVE-2026-46747, CVE-2026-46748, CVE-2026-46749	\N	Y	2026-07-18	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-174-04	Siemens SINEC INS	https://www.cisa.gov/news-events/ics-advisories/icsa-26-174-04	2026-06-23	ICS
8607	130	SIMATIC WinCC Unified PC Runtime V16	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	11	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-174-01	High	CVE-2026-24349	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-174-01	Siemens SIMATIC WinCC Unified	https://www.cisa.gov/news-events/ics-advisories/icsa-26-174-01	2026-06-23	ICS
8609	130	Easergy MiCOM C264	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	14	51	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-169-07	High	CVE-2026-4827	\N	N	\N	\N	\N	Y	Remote access to MiCOM device blocked at perimeter firewall.	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-169-07	Schneider Electric Easergy MiCOM C264	https://www.cisa.gov/news-events/ics-advisories/icsa-26-169-07	2026-06-18	ICS
8613	130	FactoryTalk Historian SE	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	17	52	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-169-03	High	CVE-2025-13036, CVE-2025-44019, CVE-2025-36539	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-169-03	Rockwell Automation FactoryTalk Historian SE	https://www.cisa.gov/news-events/ics-advisories/icsa-26-169-03	2026-06-18	ICS
8616	130	1794-AENTR FLEX I/O EtherNet/IP Adapter	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	16	52	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-167-05	Critical	CVE-2026-0646, CVE-2026-0647	\N	N	\N	\N	\N	Y	EtherNet/IP adapter isolated to dedicated OT VLAN; network access controls enforced.	1 month	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-167-05	Rockwell Automation 1794-AENTR FLEX I/O	https://www.cisa.gov/news-events/ics-advisories/icsa-26-167-05	2026-06-16	ICS
8617	130	CompactLogix 5370 L1	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	16	52	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-167-04	High	CVE-2025-11694, CVE-2026-9307	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-167-04	Rockwell Automation CompactLogix 5370 L1	https://www.cisa.gov/news-events/ics-advisories/icsa-26-167-04	2026-06-16	ICS
8619	130	RSLinx Classic	\N	Y	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	16	52	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-167-02	High	CVE-2020-13573	\N	Y	2026-07-01	2026-09-15	2026-09-20	N	\N	\N	Product EOL. Migration plan to RSLinx Enterprise in progress.	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-167-02	Rockwell Automation RSLinx Classic	https://www.cisa.gov/news-events/ics-advisories/icsa-26-167-02	2026-06-16	ICS
8625	130	blueplanet 100 NX3 M8	\N	N	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	11	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-160-02	High	CVE-2025-40946, CVE-2026-41125	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-160-02	Siemens blueplanet 100 NX3 M8	https://www.cisa.gov/news-events/ics-advisories/icsa-26-160-02	2026-06-09	ICS
8626	130	Connexium Managed Industrial Switches	\N	Y	\N	\N	2026-07-22 13:01:37.095+05	2026-07-22 13:01:37.095+05	14	51	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-160-01	Critical	CVE-2024-3596	\N	Y	2026-07-05	\N	\N	Y	RADIUS authentication traffic restricted to isolated management VLAN.	2 weeks	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-160-01	Schneider Electric Connexium Managed Switches	https://www.cisa.gov/news-events/ics-advisories/icsa-26-160-01	2026-06-09	ICS
9013	131	SICAM A8000 CP-8031 / CP-8050	\N	N	\N	\N	2026-07-22 13:56:06.465+05	2026-07-22 13:56:06.465+05	12	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-01	High	CVE-2026-48712, CVE-2026-48713	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-197-01	Siemens SICAM A8000	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-01	2026-07-16	ICS
9014	131	Triconex TriStation 1131	\N	N	\N	\N	2026-07-22 13:56:06.465+05	2026-07-22 13:56:06.465+05	14	51	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-01	Critical	CVE-2026-47003, CVE-2026-47004	\N	N	\N	\N	\N	Y	Safety system isolated from corporate network; air-gap enforced.	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-190-01	Schneider Electric Triconex TriStation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-01	2026-07-09	ICS
9015	131	PowerMonitor 5000	\N	N	\N	\N	2026-07-22 13:56:06.465+05	2026-07-22 13:56:06.465+05	17	52	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-02	High	CVE-2026-43182	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-190-02	Rockwell Automation PowerMonitor 5000	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-02	2026-07-09	ICS
9016	131	Grid Solutions Reason RT43x	\N	N	\N	\N	2026-07-22 13:56:06.465+05	2026-07-22 13:56:06.465+05	\N	\N	GE Vernova	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-02	Critical	CVE-2026-49001	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-197-02	GE Vernova Grid Solutions Reason RT43x	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-02	2026-07-16	ICS
9017	131	ABB Electrification FCOM	\N	N	\N	\N	2026-07-22 13:56:06.465+05	2026-07-22 13:56:06.465+05	9	49	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-183-01	High	CVE-2026-45182	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-183-01	ABB Electrification FCOM	https://www.cisa.gov/news-events/ics-advisories/icsa-26-183-01	2026-07-02	ICS
9018	131	PAN-OS Web Interface	\N	N	\N	\N	2026-07-22 13:56:06.465+05	2026-07-22 13:56:06.465+05	29	59	Palo Alto Networks	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-03	Critical	CVE-2026-40430	\N	Y	2026-07-20	\N	\N	Y	Management interface access restricted to dedicated management VLAN.	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-197-03	Palo Alto Networks PAN-OS	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-03	2026-07-16	ICS
9019	131	Junos OS EX Series	\N	N	\N	\N	2026-07-22 13:56:06.465+05	2026-07-22 13:56:06.465+05	30	60	Juniper Networks	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-03	High	CVE-2026-44017	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-190-03	Juniper Networks Junos OS EX Series	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-03	2026-07-09	ICS
9020	131	FortiGate Next-Gen Firewall 7.x	\N	N	\N	\N	2026-07-22 13:56:06.465+05	2026-07-22 13:56:06.465+05	22	56	Fortinet	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-04	High	CVE-2026-41207	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-197-04	Fortinet FortiGate 7.x	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-04	2026-07-16	ICS
\.


--
-- Data for Name: sheet_responses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sheet_responses (id, team_sheet_id, original_entry_id, status, current_status, deployed_in_ke, vendor_contact_date, patching_est_release_date, implementation_date, estimated_completion_date, vendor_contacted, compensatory_controls_provided, compensatory_controls_details, estimated_time, comments, updated_by, created_at, updated_at, site) FROM stdin;
5635	642	8549	Under Review	Under Review	N	\N	\N	\N	\N	N	N	\N	\N	Assessing which generation assets run Symphony Plus software.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5636	642	8550	In Progress	Vendor Contacted	N	2026-07-15	2026-09-01	\N	\N	Y	N	\N	2-3 months	Vendor patch expected Q3 2026.	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5637	642	8551	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5638	642	8552	In Progress	Compensatory Controls Applied	N	\N	\N	\N	\N	N	Y	Network access to Edgenius servers restricted to OT subnet.	1 month	Critical – compensatory controls in place while patch is sourced.	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5639	642	8553	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	IED Manager not deployed in Generation environment.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5640	642	8554	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	AC800M deployed in control rooms. Assessing patch compatibility.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5641	642	8563	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5642	642	8565	In Progress	Patch Scheduled	Y	2026-07-10	2026-08-01	\N	\N	Y	N	\N	2-3 weeks	Siemens patch V2.0 confirmed. Scheduling downtime window.	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5643	642	8567	In Progress	Compensatory Controls Applied	Y	\N	\N	\N	\N	N	Y	WiFi disabled on all SCALANCE units; wired-only operation enforced.	1 month	Pending firmware update coordination with vendor.	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5644	642	8571	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5645	642	8572	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	RUGGEDCOM SAM-P not in use in this environment.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5646	642	8573	Under Review	Under Review	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5647	640	8549	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5648	640	8550	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5649	640	8551	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5650	640	8552	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5651	640	8553	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5652	640	8554	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5653	640	8563	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5654	640	8565	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5655	640	8567	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5656	640	8571	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5657	640	8572	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5658	640	8573	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5659	641	8549	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5660	641	8550	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5661	641	8551	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5662	641	8552	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5663	641	8553	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5664	641	8554	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5665	641	8563	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5666	641	8565	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5667	641	8567	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5668	641	8571	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5669	641	8572	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5670	641	8573	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5671	643	9001	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5672	643	9002	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5673	643	9003	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5674	643	9004	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5675	643	9005	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5676	643	9006	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5677	643	9007	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5678	643	9008	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5679	643	9009	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5680	643	9010	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5681	643	9011	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5682	643	9012	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5683	644	9001	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5684	644	9002	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5685	644	9003	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5686	644	9004	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5687	644	9005	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5688	644	9006	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5689	644	9007	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5690	644	9008	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5691	644	9009	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5692	644	9010	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5693	644	9011	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5694	644	9012	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5695	645	9001	In Progress	Compensatory Controls Applied	Y	\N	\N	\N	\N	N	Y	SIPROTEC 5 management port firewalled; remote access disabled.	\N	Critical vulnerability – immediate action taken.	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5696	645	9002	Under Review	Under Review	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5697	645	9003	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	SAGE RTU deployed at generation substations. Reviewing patch applicability.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5698	645	9004	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	Arena Simulation Software not used in Generation.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5699	645	9005	In Progress	Patch Scheduled	Y	2026-07-18	2026-08-01	\N	\N	Y	Y	FortiGate management plane access restricted.	1 week	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5700	645	9006	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5701	645	9007	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	AVEVA deployed at DCS level. Coordinating with SCADA team.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5702	645	9008	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5703	645	9009	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5704	645	9010	In Progress	Patch Scheduled	Y	2026-07-20	2026-08-05	\N	\N	Y	N	\N	2 weeks	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5705	645	9011	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5706	645	9012	In Progress	Compensatory Controls Applied	Y	\N	\N	\N	\N	N	Y	FortiManager restricted to management VLAN; no external access.	\N	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5707	649	8584	Under Review	Under Review	N	\N	\N	\N	\N	N	N	\N	\N	Delta DVP PLC not confirmed deployed. Checking with OT team.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5708	649	8587	In Progress	Vendor Contacted	Y	2026-07-15	2026-08-15	\N	\N	Y	N	\N	3 weeks	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5709	649	8588	Under Review	Under Review	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5710	649	8590	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	Mitsubishi MELSOFT not in use in this environment.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5711	649	8594	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	PowerLogic P7 meters deployed at multiple sites. Assessment ongoing.	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5712	649	8604	In Progress	Vendor Contacted	Y	2026-07-18	\N	\N	\N	Y	N	\N	2 weeks	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5713	649	8607	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5714	649	8609	In Progress	Compensatory Controls Applied	Y	\N	\N	\N	\N	N	Y	Remote access to MiCOM C264 blocked at perimeter firewall.	\N	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5715	649	8613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5716	649	8616	In Progress	Compensatory Controls Applied	Y	\N	\N	\N	\N	N	Y	FLEX I/O isolated to OT VLAN; firewall rules applied.	1 month	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5717	649	8617	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5718	649	8619	In Progress	Migration in Progress	Y	2026-07-01	2026-09-15	2026-09-20	\N	Y	N	\N	\N	RSLinx Classic EOL. Migration to RSLinx Enterprise approved.	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5719	649	8625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5720	649	8626	In Progress	Compensatory Controls Applied	Y	2026-07-05	\N	\N	\N	Y	Y	RADIUS auth traffic restricted to management VLAN.	2 weeks	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5721	646	8584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5722	646	8587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5723	646	8588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5724	646	8590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5725	646	8594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5726	646	8604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5727	646	8607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5728	646	8609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5729	646	8613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5730	646	8616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5731	646	8617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5732	646	8619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5733	646	8625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5734	646	8626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5735	647	8584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5736	647	8587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5737	647	8588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5738	647	8590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5739	647	8594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5740	647	8604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5741	647	8607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5742	647	8609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5743	647	8613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5744	647	8616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5745	647	8617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5746	647	8619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5747	647	8625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5748	647	8626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5749	648	8584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5750	648	8587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5751	648	8588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5752	648	8590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5753	648	8594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5754	648	8604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5755	648	8607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5756	648	8609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5757	648	8613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5758	648	8616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5759	648	8617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5760	648	8619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5761	648	8625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5762	648	8626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5763	650	8584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5764	650	8587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5765	650	8588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5766	650	8590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5767	650	8594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5768	650	8604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5769	650	8607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5770	650	8609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5771	650	8613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5772	650	8616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5773	650	8617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5774	650	8619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5775	650	8625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5776	650	8626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5777	651	8584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5778	651	8587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5779	651	8588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5780	651	8590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5781	651	8594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5782	651	8604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5783	651	8607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5784	651	8609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5785	651	8613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5786	651	8616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5787	651	8617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5788	651	8619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5789	651	8625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5790	651	8626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5791	652	8584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5792	652	8587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5793	652	8588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5794	652	8590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5795	652	8594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5796	652	8604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5797	652	8607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5798	652	8609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5799	652	8613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5800	652	8616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5801	652	8617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5802	652	8619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5803	652	8625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5804	652	8626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5805	656	9013	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5806	656	9014	In Progress	Compensatory Controls Applied	N	\N	\N	\N	\N	N	Y	Safety system air-gapped; no external connections.	\N	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5807	656	9015	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5808	656	9016	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5809	656	9017	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5810	656	9018	In Progress	Patch Scheduled	Y	2026-07-20	2026-08-01	\N	\N	Y	Y	Management interface restricted to management VLAN.	1 week	\N	71	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5811	656	9019	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5812	656	9020	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5813	653	9013	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5814	653	9014	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5815	653	9015	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5816	653	9016	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5817	653	9017	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5818	653	9018	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5819	653	9019	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5820	653	9020	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5821	654	9013	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5822	654	9014	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5823	654	9015	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5824	654	9016	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5825	654	9017	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5826	654	9018	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5827	654	9019	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5828	654	9020	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5829	655	9013	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5830	655	9014	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5831	655	9015	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5832	655	9016	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5833	655	9017	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5834	655	9018	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5835	655	9019	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5836	655	9020	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5837	657	9013	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5838	657	9014	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5839	657	9015	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5840	657	9016	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5841	657	9017	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5842	657	9018	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5843	657	9019	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5844	657	9020	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5845	658	9013	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5846	658	9014	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5847	658	9015	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5848	658	9016	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5849	658	9017	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5850	658	9018	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5851	658	9019	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5852	658	9020	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5853	659	9013	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5854	659	9014	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5855	659	9015	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5856	659	9016	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5857	659	9017	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5858	659	9018	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5859	659	9019	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
5860	659	9020	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-22 12:33:21+05	2026-07-22 12:33:21+05	\N
\.


--
-- Data for Name: sheets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sheets (id, title, description, file_name, file_path, month_year, uploaded_by, status, distributed_at, created_at, updated_at, distributed_to_teams) FROM stdin;
128	Monthly Advisory Report - 2026-April	Uploaded sheet for 2026-April	CISA_Advisories_4_2026.xlsx	uploads/2026-07/CISA_Advisories_4_2026.xlsx	2026-04-01	70	distributed	2026-07-21 17:48:16.753+05	2026-07-21 17:48:16.502+05	2026-07-22 13:54:00+05	["distribution","transmission","generation","cyber security","networking","it","scada/ot"]
129	Monthly Advisory Report - 2026-May	Uploaded sheet for 2026-May	CISA_Advisories_5_2026.xlsx	uploads/2026-07/CISA_Advisories_5_2026.xlsx	2026-05-01	70	distributed	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	["distribution","transmission","generation","cyber security","networking","it","scada/ot"]
130	Monthly Advisory Report - 2026-June	Uploaded sheet for 2026-June	CISA_Advisories_6_2026.xlsx	uploads/2026-07/CISA_Advisories_6_2026.xlsx	2026-06-01	70	distributed	2026-07-22 13:01:37.289+05	2026-07-22 13:01:37.076+05	2026-07-22 13:53:59+05	["distribution","transmission","generation","cyber security","networking","it","scada/ot"]
131	Monthly Advisory Report - 2026-July	Uploaded sheet for 2026-July	CISA_Advisories_7_2026.xlsx	uploads/2026-07/CISA_Advisories_7_2026.xlsx	2026-07-01	70	distributed	2026-07-22 13:56:06.592+05	2026-07-22 13:56:06.465+05	2026-07-22 13:56:44+05	["distribution","transmission","generation","cyber security","networking","it","scada/ot"]
\.


--
-- Data for Name: team_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team_products (id, team_id, product_id, created_at, updated_at) FROM stdin;
2	55	18	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
3	55	19	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
4	55	14	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
5	56	12	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
6	56	15	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
7	56	16	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
8	56	14	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
9	57	9	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
10	57	10	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
11	57	17	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
12	57	11	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
13	61	11	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
14	61	9	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
15	61	10	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
16	61	15	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
17	61	17	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
18	61	19	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
23	58	22	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
24	58	23	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
25	58	29	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
26	58	26	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
27	58	19	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
28	58	18	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
29	60	24	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
30	60	25	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
31	60	27	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
32	60	28	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
38	59	21	2026-07-22 12:34:01.676+05	2026-07-22 12:34:01.676+05
39	59	20	2026-07-22 12:34:01.676+05	2026-07-22 12:34:01.676+05
40	59	22	2026-07-22 12:34:01.676+05	2026-07-22 12:34:01.676+05
41	59	30	2026-07-22 12:34:01.676+05	2026-07-22 12:34:01.676+05
\.


--
-- Data for Name: team_sheet_responses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team_sheet_responses (id, team_sheet_id, response_data, submitted_by, submitted_at, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: team_sheets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team_sheets (id, sheet_id, team_id, status, assigned_at, completed_at, created_at, updated_at, assigned_by, started_by, completed_by, started_at) FROM stdin;
640	128	55	assigned	2026-07-21 17:48:16.738+05	\N	2026-07-21 17:48:16.739+05	2026-07-21 17:48:16.739+05	70	\N	\N	\N
641	128	56	assigned	2026-07-21 17:48:16.747+05	\N	2026-07-21 17:48:16.748+05	2026-07-21 17:48:16.748+05	70	\N	\N	\N
642	128	57	in_progress	2026-07-21 17:48:16.750+05	\N	2026-07-21 17:48:16.751+05	2026-07-22 14:25:00+05	70	71	\N	2026-07-22 14:10:00+05
643	129	55	assigned	2026-07-21 18:00:00+05	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	70	\N	\N	\N
644	129	56	assigned	2026-07-21 18:00:00+05	\N	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	70	\N	\N	\N
645	129	57	in_progress	2026-07-21 18:00:00+05	\N	2026-07-21 18:00:00+05	2026-07-22 15:00:00+05	70	71	\N	2026-07-22 15:00:00+05
646	130	55	assigned	2026-07-22 13:01:37.280+05	\N	2026-07-22 13:01:37.280+05	2026-07-22 13:01:37.280+05	70	\N	\N	\N
647	130	56	assigned	2026-07-22 13:01:37.282+05	\N	2026-07-22 13:01:37.282+05	2026-07-22 13:01:37.282+05	70	\N	\N	\N
648	130	57	assigned	2026-07-22 13:01:37.283+05	\N	2026-07-22 13:01:37.283+05	2026-07-22 13:01:37.283+05	70	\N	\N	\N
649	130	58	in_progress	2026-07-22 13:01:37.284+05	\N	2026-07-22 13:01:37.284+05	2026-07-22 15:30:00+05	70	71	\N	2026-07-22 15:00:00+05
650	130	59	assigned	2026-07-22 13:01:37.286+05	\N	2026-07-22 13:01:37.286+05	2026-07-22 13:01:37.286+05	70	\N	\N	\N
651	130	60	assigned	2026-07-22 13:01:37.287+05	\N	2026-07-22 13:01:37.287+05	2026-07-22 13:01:37.287+05	70	\N	\N	\N
652	130	61	assigned	2026-07-22 13:01:37.288+05	\N	2026-07-22 13:01:37.288+05	2026-07-22 13:01:37.288+05	70	\N	\N	\N
653	131	55	assigned	2026-07-22 13:56:06.579+05	\N	2026-07-22 13:56:06.579+05	2026-07-22 13:56:06.579+05	70	\N	\N	\N
654	131	56	assigned	2026-07-22 13:56:06.584+05	\N	2026-07-22 13:56:06.584+05	2026-07-22 13:56:06.584+05	70	\N	\N	\N
655	131	57	assigned	2026-07-22 13:56:06.586+05	\N	2026-07-22 13:56:06.586+05	2026-07-22 13:56:06.586+05	70	\N	\N	\N
656	131	58	in_progress	2026-07-22 13:56:06.587+05	\N	2026-07-22 13:56:06.587+05	2026-07-22 14:00:00+05	70	71	\N	2026-07-22 14:00:00+05
657	131	59	assigned	2026-07-22 13:56:06.589+05	\N	2026-07-22 13:56:06.589+05	2026-07-22 13:56:06.589+05	70	\N	\N	\N
658	131	60	assigned	2026-07-22 13:56:06.590+05	\N	2026-07-22 13:56:06.590+05	2026-07-22 13:56:06.590+05	70	\N	\N	\N
659	131	61	assigned	2026-07-22 13:56:06.591+05	\N	2026-07-22 13:56:06.591+05	2026-07-22 13:56:06.591+05	70	\N	\N	\N
\.


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teams (id, name, description, is_active, created_at, updated_at) FROM stdin;
55	Distribution	Distribution team responsible for power distribution networks	t	2026-07-20 00:19:06.680665+05	2026-07-20 00:19:06.680665+05
56	Transmission	Transmission team responsible for power transmission infrastructure	t	2026-07-20 00:19:06.680665+05	2026-07-20 00:19:06.680665+05
57	Generation	Generation team responsible for power generation assets	t	2026-07-20 00:19:06.680665+05	2026-07-20 00:19:06.680665+05
58	Cyber Security	Cybersecurity governance and IT/OT security incident response	t	2026-07-22 11:28:43.403113+05	2026-07-22 11:28:43.403113+05
59	Networking	Enterprise and OT network infrastructure management	t	2026-07-22 11:28:43.403113+05	2026-07-22 11:28:43.403113+05
60	IT	Enterprise IT systems and applications	t	2026-07-22 11:28:43.403113+05	2026-07-22 11:28:43.403113+05
61	SCADA/OT	SCADA/DCS and industrial control systems ownership	t	2026-07-22 11:28:43.403113+05	2026-07-22 11:28:43.403113+05
\.


--
-- Data for Name: user_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_permissions (id, user_id, permission, created_at) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, email, password_hash, first_name, last_name, role_id, team_id, is_active, last_login, created_at, updated_at, site) FROM stdin;
70	admin	admin@advisorytracker.com	$2b$10$2tTCJlgjuernLIUxp0POTeXlmCwwkGI3T0WWoVg1ZdVDhUo2nzwxe	System	Administrator	34	\N	t	\N	2026-07-20 00:19:06.975+05	2026-07-20 00:19:06.975+05	\N
71	Sameed-Rais	sheikhsameed4@gmail.com	$2b$10$1OMwFPhOG4kozFI8d7DEW.NxtknKW8lu2Kh6X0Ljd79vp8xCPYY3e	Muhammad	Sameed	36	58	t	\N	2026-07-20 12:18:57.301+05	2026-07-20 12:18:57.301+05	\N
\.


--
-- Data for Name: vendors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vendors (id, name, created_at, updated_at) FROM stdin;
49	ABB	2026-07-22 11:29:02.596+05	2026-07-22 11:29:02.596+05
50	Siemens	2026-07-22 11:29:02.599+05	2026-07-22 11:29:02.599+05
51	Schneider Electric	2026-07-22 11:29:02.601+05	2026-07-22 11:29:02.601+05
52	Rockwell Automation	2026-07-22 11:29:02.603+05	2026-07-22 11:29:02.603+05
53	Milesight	2026-07-22 11:29:02.604+05	2026-07-22 11:29:02.604+05
54	Hangzhou Xiongmai Technology	2026-07-22 11:29:02.605+05	2026-07-22 11:29:02.605+05
55	Cisco	2026-07-22 11:29:02.606+05	2026-07-22 11:29:02.606+05
56	Fortinet	2026-07-22 11:29:02.607+05	2026-07-22 11:29:02.607+05
57	Microsoft	2026-07-22 11:29:02.608+05	2026-07-22 11:29:02.608+05
58	VMware	2026-07-22 11:29:02.609+05	2026-07-22 11:29:02.609+05
59	Palo Alto Networks	2026-07-22 11:29:02.610+05	2026-07-22 11:29:02.610+05
60	Juniper Networks	2026-07-22 11:29:02.611+05	2026-07-22 11:29:02.611+05
\.


--
--
-- Additional high-quality seed data (users, vendors, products, August sheet, notifications)
--

COPY public.users (id, username, email, password_hash, first_name, last_name, role_id, team_id, is_active, last_login, created_at, updated_at, site) FROM stdin;
72	ayesha.farooq	ayesha.farooq@advisorytracker.com	$2b$10$3ChxSlZDNpWibZXdfEYAB.EQFzJmef.r7wH4XUzOyowu/W2CVbAJ6	Ayesha	Farooq	35	55	t	2026-07-22 18:12:00+05	2026-07-22 16:12:00+05	2026-07-22 16:12:00+05	\N
73	bilal.hussain	bilal.hussain@advisorytracker.com	$2b$10$x6tt52xJ4KVpojEpgWIPIeNhe8aI373wr7VaaH/y9cCpYwIRgDnQO	Bilal	Hussain	36	55	t	2026-07-22 18:13:00+05	2026-07-22 16:13:00+05	2026-07-22 16:13:00+05	\N
74	zainab.malik	zainab.malik@advisorytracker.com	$2b$10$RYT5sW0nq09dkE.NaSrvjO8//Tiu88e9V9i2951uoj3ir7.2gig1u	Zainab	Malik	36	55	t	2026-07-22 18:14:00+05	2026-07-22 16:14:00+05	2026-07-22 16:14:00+05	\N
75	usman.tariq	usman.tariq@advisorytracker.com	$2b$10$fbARm0lEQsSMLKoytKurQuY6Dq1ECz6x/khp3Y6zPDfHoIDZCNJWe	Usman	Tariq	36	55	t	\N	2026-07-22 16:15:00+05	2026-07-22 16:15:00+05	\N
76	hina.siddiqui	hina.siddiqui@advisorytracker.com	$2b$10$/BXia1Ir7aedgrocEnqR9uoboZrutrst8h6p7Evu2KGs6mMVffLRC	Hina	Siddiqui	36	55	t	\N	2026-07-22 16:16:00+05	2026-07-22 16:16:00+05	\N
77	farhan.qureshi	farhan.qureshi@advisorytracker.com	$2b$10$BUeD/Ebcg4Cmx1WYc91r0uf1V.zkFUsiufcJ.DyTALHDiHP7eG8HW	Farhan	Qureshi	35	56	t	2026-07-22 18:17:00+05	2026-07-22 16:17:00+05	2026-07-22 16:17:00+05	\N
78	sana.iqbal	sana.iqbal@advisorytracker.com	$2b$10$IhHUZ3wHa00j7ABwpUroLOCEXQqlzZnEcnJBMesbaLc/y3e0/FOra	Sana	Iqbal	36	56	t	2026-07-22 18:18:00+05	2026-07-22 16:18:00+05	2026-07-22 16:18:00+05	\N
79	adeel.raza	adeel.raza@advisorytracker.com	$2b$10$vTY126s.xgboedL2hgFRpuflRhMuT5O1Nn3ErYeqtgfQiujvsbzg6	Adeel	Raza	36	56	t	2026-07-22 18:19:00+05	2026-07-22 16:19:00+05	2026-07-22 16:19:00+05	\N
80	mariam.sheikh	mariam.sheikh@advisorytracker.com	$2b$10$v4y.chP1uuUDKifjX6Q4cuVwP0rJJ4S1fi40bkzDALaYezGVJrPa.	Mariam	Sheikh	36	56	t	\N	2026-07-22 16:20:00+05	2026-07-22 16:20:00+05	\N
81	kashif.nawaz	kashif.nawaz@advisorytracker.com	$2b$10$7U8fhvautgq6119ZyMcWF.ohsS1Scmq1xrTkpwPIe4lD.ZNZQEOwu	Kashif	Nawaz	36	56	t	\N	2026-07-22 16:21:00+05	2026-07-22 16:21:00+05	\N
82	nida.baig	nida.baig@advisorytracker.com	$2b$10$VE76obZZT/2go6sn6eDLOertg9vF4uiXNJRXOjRH7EedKOVLKAufS	Nida	Baig	35	57	t	2026-07-22 18:22:00+05	2026-07-22 16:22:00+05	2026-07-22 16:22:00+05	\N
83	omar.aslam	omar.aslam@advisorytracker.com	$2b$10$H0jwXXD3rKqs7qxGKsl6Ru/kXPwFGSYhp9Cq4esowAwhjeohXCUL6	Omar	Aslam	36	57	t	2026-07-22 18:23:00+05	2026-07-22 16:23:00+05	2026-07-22 16:23:00+05	\N
84	rabia.zafar	rabia.zafar@advisorytracker.com	$2b$10$HCB0GZ0VvW5Lxreaa2vN5OyPO52cfMFpUTOBK02lRP6L56SxYig/2	Rabia	Zafar	36	57	t	2026-07-22 18:24:00+05	2026-07-22 16:24:00+05	2026-07-22 16:24:00+05	\N
85	tariq.mehmood	tariq.mehmood@advisorytracker.com	$2b$10$3qXxXsCTFvgLNW4qcHXBxuIsPi0Th0JNjz3H26OTSthEr1Vz9OXMO	Tariq	Mehmood	36	57	t	\N	2026-07-22 16:25:00+05	2026-07-22 16:25:00+05	\N
86	sadia.anwar	sadia.anwar@advisorytracker.com	$2b$10$xB1pCuYO3tmbURd4W01TcOwK1dxu3nzYMJnMAenbYk.8lcVXx4GB6	Sadia	Anwar	36	57	t	\N	2026-07-22 16:26:00+05	2026-07-22 16:26:00+05	\N
87	junaid.akhtar	junaid.akhtar@advisorytracker.com	$2b$10$GwHFKivFoTABKrTINWGuHeoYfs23afyUbM0rcYaNB68fxIXVT6EGW	Junaid	Akhtar	35	58	t	2026-07-22 18:27:00+05	2026-07-22 16:27:00+05	2026-07-22 16:27:00+05	\N
88	amna.rashid	amna.rashid@advisorytracker.com	$2b$10$Zr/rvTqQJZfQ2AkgFOnX/OvhLd/C6yebD4eAkGMDkHFRHy2wOPIum	Amna	Rashid	36	58	t	2026-07-22 18:28:00+05	2026-07-22 16:28:00+05	2026-07-22 16:28:00+05	\N
89	waqas.latif	waqas.latif@advisorytracker.com	$2b$10$wVLkJKJ9umx314t25ee6.OTXxMLGO/h/TblD4HgLu7vAA6dE5LZM6	Waqas	Latif	36	58	t	2026-07-22 18:29:00+05	2026-07-22 16:29:00+05	2026-07-22 16:29:00+05	\N
90	fatima.shah	fatima.shah@advisorytracker.com	$2b$10$H3xPk1Z3Rrdjf/VNU.QmSOjm45FJ8OMNNtvCQLKrpeHEjMoiz2jr2	Fatima	Shah	36	58	t	\N	2026-07-22 16:30:00+05	2026-07-22 16:30:00+05	\N
91	imran.chaudhry	imran.chaudhry@advisorytracker.com	$2b$10$xdQ.q8XyNNhuKDEx/AEwMOKkEWT9uwzlNGhCAYqTNso251kvj9l72	Imran	Chaudhry	36	58	t	\N	2026-07-22 16:31:00+05	2026-07-22 16:31:00+05	\N
92	saima.yousaf	saima.yousaf@advisorytracker.com	$2b$10$lgNTzx49ZC.npgg9xyxnrO.D60KkM.uH7.w6d3L3LnaTzj.SeS4Ti	Saima	Yousaf	35	59	t	2026-07-22 18:32:00+05	2026-07-22 16:32:00+05	2026-07-22 16:32:00+05	\N
93	hamza.riaz	hamza.riaz@advisorytracker.com	$2b$10$g0K2opmz9vWSEvuS40xEsezyHOLvLNeQiZYdplwVy88lPq2bK1IsK	Hamza	Riaz	36	59	t	2026-07-22 18:33:00+05	2026-07-22 16:33:00+05	2026-07-22 16:33:00+05	\N
94	tehmina.javed	tehmina.javed@advisorytracker.com	$2b$10$.PcHvoBUdLhDYo0oyxj.KOSXKiY9IX8yAC/.yJB4VyiGgrxZtxjFm	Tehmina	Javed	36	59	t	2026-07-22 18:34:00+05	2026-07-22 16:34:00+05	2026-07-22 16:34:00+05	\N
95	asad.bhatti	asad.bhatti@advisorytracker.com	$2b$10$RuacfOKLkb6DkHGKwNV8IeKvYm9zOexfQsEB9wWdDWdnQsXHEbXyW	Asad	Bhatti	36	59	t	\N	2026-07-22 16:35:00+05	2026-07-22 16:35:00+05	\N
96	noreen.aziz	noreen.aziz@advisorytracker.com	$2b$10$vQDKVVsn47AOxoz2JQHelOyUqujAN0EOZo111jgMiU5ORtN1289ay	Noreen	Aziz	36	59	t	\N	2026-07-22 16:36:00+05	2026-07-22 16:36:00+05	\N
97	faisal.khokhar	faisal.khokhar@advisorytracker.com	$2b$10$w9AaLdX9SZyzacQgSyOYY.UP5c.Y6B6/fCAyffzxBlKsJVOHhGLoG	Faisal	Khokhar	35	60	t	2026-07-22 18:37:00+05	2026-07-22 16:37:00+05	2026-07-22 16:37:00+05	\N
98	mahnoor.gill	mahnoor.gill@advisorytracker.com	$2b$10$Ulv9kjwnVGJ8WJ5wn.yT1upoJu1OTHQPZCf7QSs26oswQ8wDCeXV.	Mahnoor	Gill	36	60	t	2026-07-22 18:38:00+05	2026-07-22 16:38:00+05	2026-07-22 16:38:00+05	\N
99	salman.dar	salman.dar@advisorytracker.com	$2b$10$68L0phS9GoRX9TRzy7N9OOe3PByZ9y40ME/BwrR5e61pbMcVFinU.	Salman	Dar	36	60	t	2026-07-22 18:39:00+05	2026-07-22 16:39:00+05	2026-07-22 16:39:00+05	\N
100	rukhsana.butt	rukhsana.butt@advisorytracker.com	$2b$10$l6p4vXNVdp9MWcZFCS/4NeRUK6htHjGiEui/CH/E7rWXxhDjmQnOK	Rukhsana	Butt	36	60	t	\N	2026-07-22 16:40:00+05	2026-07-22 16:40:00+05	\N
101	zeeshan.abbasi	zeeshan.abbasi@advisorytracker.com	$2b$10$nI9TPBGQ1DSi2RyrXA/PxuCWUIRo/fyfO0C1CGZsLqAeQkwZXE.VC	Zeeshan	Abbasi	36	60	t	\N	2026-07-22 16:41:00+05	2026-07-22 16:41:00+05	\N
102	anum.waheed	anum.waheed@advisorytracker.com	$2b$10$dNn4Sbz3mlEmQvpmS8pP..WIfZHDd7lGnHv2LCMl1.dS24kFLy0fG	Anum	Waheed	35	61	t	2026-07-22 18:42:00+05	2026-07-22 16:42:00+05	2026-07-22 16:42:00+05	\N
103	naveed.sarwar	naveed.sarwar@advisorytracker.com	$2b$10$7dVidUyZFzPlm9x7uuB2JePhbY6rB4sAJF/sd0wjWGpT9.GPU7zfq	Naveed	Sarwar	36	61	t	2026-07-22 18:43:00+05	2026-07-22 16:43:00+05	2026-07-22 16:43:00+05	\N
104	farzana.khan	farzana.khan@advisorytracker.com	$2b$10$UPJJXR/TZQx1kerlx1vtFuabIzVgKRu5q2AqM5RfiBjGpUA7aRSbi	Farzana	Khan	36	61	t	2026-07-22 18:44:00+05	2026-07-22 16:44:00+05	2026-07-22 16:44:00+05	\N
105	rizwan.cheema	rizwan.cheema@advisorytracker.com	$2b$10$tRnutvlxv4qr3jr1yIFf6uPDvnX2MwJOOmGrKudEHXXeMup8RIT8S	Rizwan	Cheema	36	61	t	\N	2026-07-22 16:45:00+05	2026-07-22 16:45:00+05	\N
106	sobia.mirza	sobia.mirza@advisorytracker.com	$2b$10$1I985Wr0STXB.hm2rjwJjODfTacZgsDlG4jQGtzXdmmKakOH/iXHe	Sobia	Mirza	36	61	t	\N	2026-07-22 16:46:00+05	2026-07-22 16:46:00+05	\N
\.

COPY public.vendors (id, name, created_at, updated_at) FROM stdin;
61	Honeywell	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
62	Yokogawa Electric	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
63	Mitsubishi Electric	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
64	Delta Electronics	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
65	GE Vernova	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
66	Moxa	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
67	SonicWall	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
68	Check Point Software Technologies	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
\.

COPY public.products (id, name, vendor_id, created_at, updated_at) FROM stdin;
31	Experion PKS	61	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
32	ControlEdge PLC	61	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
33	CENTUM VP	62	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
34	ProSafe-RS	62	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
35	MELSEC iQ-R PLC	63	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
36	GOT2000 HMI	63	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
37	DVP-ES2 PLC	64	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
38	DIAEnergie	64	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
39	CIMPLICITY SCADA	65	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
40	Mark VIe Controller	65	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
41	EDS Industrial Switch	66	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
42	NPort Serial Device Server	66	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
43	NSa Firewall	67	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
44	Global VPN Client	67	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
45	Quantum Security Gateway	68	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
46	CloudGuard	68	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
\.

COPY public.sheets (id, title, description, file_name, file_path, month_year, uploaded_by, status, distributed_at, created_at, updated_at, distributed_to_teams) FROM stdin;
132	Monthly Advisory Report - 2026-August	Uploaded sheet for 2026-August	CISA_Advisories_8_2026.xlsx	uploads/2026-08/CISA_Advisories_8_2026.xlsx	2026-08-01	70	distributed	2026-07-22 17:30:00+05	2026-07-22 17:00:00+05	2026-07-22 17:30:00+05	["distribution", "transmission", "generation", "cyber security", "networking", "it", "scada/ot"]
\.

COPY public.sheet_entries (id, sheet_id, product_name, status, deployed_in_ke, team, date, created_at, updated_at, product_id, vendor_id, oem_vendor, source, risk_level, cve, distribution_site, vendor_contacted, vendor_contact_date, patching_est_release_date, implementation_date, compensatory_controls_provided, compensatory_controls_details, estimated_time, comments, current_status, patching, site, estimated_completion_date, assigned_team, assigned_to, selected_at, is_completed, completed_at, product_price, technical_specs, advisory_id, advisory_title, advisory_link, advisory_date, advisory_type) FROM stdin;
9021	132	Experion PKS	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	31	61	Honeywell	https://www.cisa.gov/news-events/ics-advisories/icsa-26-215-01	Critical	CVE-2026-21044	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-215-01	Honeywell Experion PKS	https://www.cisa.gov/news-events/ics-advisories/icsa-26-215-01	2026-08-03	ICS
9022	132	ControlEdge PLC	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	32	61	Honeywell	https://www.cisa.gov/news-events/ics-advisories/icsa-26-215-02	High	CVE-2026-21045	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-215-02	Honeywell ControlEdge PLC	https://www.cisa.gov/news-events/ics-advisories/icsa-26-215-02	2026-08-03	ICS
9023	132	CENTUM VP	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	33	62	Yokogawa Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-217-01	Medium	CVE-2026-22110	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-217-01	Yokogawa CENTUM VP	https://www.cisa.gov/news-events/ics-advisories/icsa-26-217-01	2026-08-05	ICS
9024	132	ProSafe-RS	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	34	62	Yokogawa Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-217-02	High	CVE-2026-22111	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-217-02	Yokogawa ProSafe-RS	https://www.cisa.gov/news-events/ics-advisories/icsa-26-217-02	2026-08-05	ICS
9025	132	MELSEC iQ-R PLC	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	35	63	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-220-01	Critical	CVE-2026-23200, CVE-2026-23201	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-220-01	Mitsubishi Electric MELSEC iQ-R Series	https://www.cisa.gov/news-events/ics-advisories/icsa-26-220-01	2026-08-08	ICS
9026	132	GOT2000 HMI	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	36	63	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-220-02	Medium	CVE-2026-23202	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-220-02	Mitsubishi Electric GOT2000 Series	https://www.cisa.gov/news-events/ics-advisories/icsa-26-220-02	2026-08-08	ICS
9027	132	DVP-ES2 PLC	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	37	64	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-222-01	High	CVE-2026-24010	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-222-01	Delta Electronics DVP-ES2 Series PLC	https://www.cisa.gov/news-events/ics-advisories/icsa-26-222-01	2026-08-10	ICS
9028	132	DIAEnergie	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	38	64	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-222-02	Medium	CVE-2026-24011	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-222-02	Delta Electronics DIAEnergie	https://www.cisa.gov/news-events/ics-advisories/icsa-26-222-02	2026-08-10	ICS
9029	132	CIMPLICITY SCADA	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	39	65	GE Vernova	https://www.cisa.gov/news-events/ics-advisories/icsa-26-225-01	Critical	CVE-2026-25330	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-225-01	GE Vernova CIMPLICITY	https://www.cisa.gov/news-events/ics-advisories/icsa-26-225-01	2026-08-12	ICS
9030	132	Mark VIe Controller	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	40	65	GE Vernova	https://www.cisa.gov/news-events/ics-advisories/icsa-26-225-02	High	CVE-2026-25331	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-225-02	GE Vernova Mark VIe Controller	https://www.cisa.gov/news-events/ics-advisories/icsa-26-225-02	2026-08-12	ICS
9031	132	EDS Industrial Switch	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	41	66	Moxa	https://www.cisa.gov/news-events/ics-advisories/icsa-26-228-01	High	CVE-2026-26440	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-228-01	Moxa EDS Series Switches	https://www.cisa.gov/news-events/ics-advisories/icsa-26-228-01	2026-08-14	ICS
9032	132	NPort Serial Device Server	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	42	66	Moxa	https://www.cisa.gov/news-events/ics-advisories/icsa-26-228-02	Medium	CVE-2026-26441	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-228-02	Moxa NPort Serial Device Server	https://www.cisa.gov/news-events/ics-advisories/icsa-26-228-02	2026-08-14	ICS
9033	132	NSa Firewall	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	43	67	SonicWall	https://www.cisa.gov/news-events/ics-advisories/icsa-26-230-01	Critical	CVE-2026-27550	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-230-01	SonicWall NSa Series Firewall	https://www.cisa.gov/news-events/ics-advisories/icsa-26-230-01	2026-08-17	ICS
9034	132	Global VPN Client	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	44	67	SonicWall	https://www.cisa.gov/news-events/ics-advisories/icsa-26-230-02	Medium	CVE-2026-27551	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-230-02	SonicWall Global VPN Client	https://www.cisa.gov/news-events/ics-advisories/icsa-26-230-02	2026-08-17	ICS
9035	132	Quantum Security Gateway	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	45	68	Check Point Software Technologies	https://www.cisa.gov/news-events/ics-advisories/icsa-26-232-01	High	CVE-2026-28660	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-232-01	Check Point Quantum Security Gateway	https://www.cisa.gov/news-events/ics-advisories/icsa-26-232-01	2026-08-19	ICS
9036	132	CloudGuard	\N	N	\N	\N	2026-07-22 17:05:00+05	2026-07-22 17:05:00+05	46	68	Check Point Software Technologies	https://www.cisa.gov/news-events/ics-advisories/icsa-26-232-02	Medium	CVE-2026-28661	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	ICSA-26-232-02	Check Point CloudGuard	https://www.cisa.gov/news-events/ics-advisories/icsa-26-232-02	2026-08-19	ICS
\.

COPY public.team_sheets (id, sheet_id, team_id, status, assigned_at, completed_at, created_at, updated_at, assigned_by, started_by, completed_by, started_at) FROM stdin;
660	132	55	assigned	2026-07-22 17:30:00+05	\N	2026-07-22 17:30:00+05	2026-07-22 17:30:00+05	70	\N	\N	\N
661	132	56	assigned	2026-07-22 17:30:00+05	\N	2026-07-22 17:30:00+05	2026-07-22 17:30:00+05	70	\N	\N	\N
662	132	57	in_progress	2026-07-22 17:30:00+05	\N	2026-07-22 17:30:00+05	2026-07-22 20:30:00+05	70	82	\N	2026-07-22 20:30:00+05
663	132	58	assigned	2026-07-22 17:30:00+05	\N	2026-07-22 17:30:00+05	2026-07-22 17:30:00+05	70	\N	\N	\N
664	132	59	in_progress	2026-07-22 17:30:00+05	\N	2026-07-22 17:30:00+05	2026-07-22 20:30:00+05	70	92	\N	2026-07-22 20:30:00+05
665	132	60	assigned	2026-07-22 17:30:00+05	\N	2026-07-22 17:30:00+05	2026-07-22 17:30:00+05	70	\N	\N	\N
666	132	61	assigned	2026-07-22 17:30:00+05	\N	2026-07-22 17:30:00+05	2026-07-22 17:30:00+05	70	\N	\N	\N
\.

COPY public.sheet_responses (id, team_sheet_id, original_entry_id, status, current_status, deployed_in_ke, vendor_contact_date, patching_est_release_date, implementation_date, estimated_completion_date, vendor_contacted, compensatory_controls_provided, compensatory_controls_details, estimated_time, comments, updated_by, created_at, updated_at, site) FROM stdin;
5861	660	9021	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Distribution team.	72	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5862	660	9022	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Distribution team assessing exposure of ControlEdge PLC in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5863	660	9023	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding CENTUM VP; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5864	660	9024	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to ProSafe-RS restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for ProSafe-RS while awaiting vendor patch.	72	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5865	660	9025	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	MELSEC iQ-R PLC not deployed within Distribution operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5866	660	9026	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Distribution team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5867	660	9027	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Distribution team assessing exposure of DVP-ES2 PLC in the environment.	72	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5868	660	9028	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding DIAEnergie; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5869	660	9029	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to CIMPLICITY SCADA restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for CIMPLICITY SCADA while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5870	660	9030	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	Mark VIe Controller not deployed within Distribution operational environment.	72	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5871	660	9031	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Distribution team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5872	660	9032	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Distribution team assessing exposure of NPort Serial Device Server in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5873	660	9033	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding NSa Firewall; patch timeline pending confirmation.	72	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5874	660	9034	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to Global VPN Client restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for Global VPN Client while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5875	660	9035	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	Quantum Security Gateway not deployed within Distribution operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5876	660	9036	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Distribution team.	72	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5877	661	9021	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Transmission team assessing exposure of Experion PKS in the environment.	77	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5878	661	9022	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding ControlEdge PLC; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5879	661	9023	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to CENTUM VP restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for CENTUM VP while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5880	661	9024	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	ProSafe-RS not deployed within Transmission operational environment.	77	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5881	661	9025	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Transmission team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5882	661	9026	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Transmission team assessing exposure of GOT2000 HMI in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5883	661	9027	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding DVP-ES2 PLC; patch timeline pending confirmation.	77	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5884	661	9028	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to DIAEnergie restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for DIAEnergie while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5885	661	9029	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	CIMPLICITY SCADA not deployed within Transmission operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5886	661	9030	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Transmission team.	77	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5887	661	9031	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Transmission team assessing exposure of EDS Industrial Switch in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5888	661	9032	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding NPort Serial Device Server; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5889	661	9033	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to NSa Firewall restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for NSa Firewall while awaiting vendor patch.	77	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5890	661	9034	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	Global VPN Client not deployed within Transmission operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5891	661	9035	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Transmission team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5892	661	9036	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Transmission team assessing exposure of CloudGuard in the environment.	77	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5893	662	9021	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding Experion PKS; patch timeline pending confirmation.	82	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5894	662	9022	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to ControlEdge PLC restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for ControlEdge PLC while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5895	662	9023	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	CENTUM VP not deployed within Generation operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5896	662	9024	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Generation team.	82	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5897	662	9025	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Generation team assessing exposure of MELSEC iQ-R PLC in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5898	662	9026	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding GOT2000 HMI; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5899	662	9027	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to DVP-ES2 PLC restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for DVP-ES2 PLC while awaiting vendor patch.	82	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5900	662	9028	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	DIAEnergie not deployed within Generation operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5901	662	9029	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Generation team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5902	662	9030	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Generation team assessing exposure of Mark VIe Controller in the environment.	82	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5903	662	9031	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding EDS Industrial Switch; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5904	662	9032	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to NPort Serial Device Server restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for NPort Serial Device Server while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5905	662	9033	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	NSa Firewall not deployed within Generation operational environment.	82	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5906	662	9034	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Generation team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5907	662	9035	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Generation team assessing exposure of Quantum Security Gateway in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5908	662	9036	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding CloudGuard; patch timeline pending confirmation.	82	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5909	663	9021	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to Experion PKS restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for Experion PKS while awaiting vendor patch.	87	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5910	663	9022	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	ControlEdge PLC not deployed within Cyber Security operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5911	663	9023	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Cyber Security team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5912	663	9024	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Cyber Security team assessing exposure of ProSafe-RS in the environment.	87	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5913	663	9025	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding MELSEC iQ-R PLC; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5914	663	9026	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to GOT2000 HMI restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for GOT2000 HMI while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5915	663	9027	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	DVP-ES2 PLC not deployed within Cyber Security operational environment.	87	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5916	663	9028	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Cyber Security team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5917	663	9029	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Cyber Security team assessing exposure of CIMPLICITY SCADA in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5918	663	9030	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding Mark VIe Controller; patch timeline pending confirmation.	87	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5919	663	9031	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to EDS Industrial Switch restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for EDS Industrial Switch while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5920	663	9032	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	NPort Serial Device Server not deployed within Cyber Security operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5921	663	9033	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Cyber Security team.	87	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5922	663	9034	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Cyber Security team assessing exposure of Global VPN Client in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5923	663	9035	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding Quantum Security Gateway; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5924	663	9036	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to CloudGuard restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for CloudGuard while awaiting vendor patch.	87	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5925	664	9021	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	Experion PKS not deployed within Networking operational environment.	92	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5926	664	9022	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Networking team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5927	664	9023	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Networking team assessing exposure of CENTUM VP in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5928	664	9024	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding ProSafe-RS; patch timeline pending confirmation.	92	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5929	664	9025	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to MELSEC iQ-R PLC restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for MELSEC iQ-R PLC while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5930	664	9026	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	GOT2000 HMI not deployed within Networking operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5931	664	9027	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Networking team.	92	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5932	664	9028	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Networking team assessing exposure of DIAEnergie in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5933	664	9029	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding CIMPLICITY SCADA; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5934	664	9030	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to Mark VIe Controller restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for Mark VIe Controller while awaiting vendor patch.	92	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5935	664	9031	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	EDS Industrial Switch not deployed within Networking operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5936	664	9032	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by Networking team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5937	664	9033	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	Networking team assessing exposure of NSa Firewall in the environment.	92	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5938	664	9034	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding Global VPN Client; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5939	664	9035	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to Quantum Security Gateway restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for Quantum Security Gateway while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5940	664	9036	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	CloudGuard not deployed within Networking operational environment.	92	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5941	665	9021	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by IT team.	97	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5942	665	9022	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	IT team assessing exposure of ControlEdge PLC in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5943	665	9023	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding CENTUM VP; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5944	665	9024	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to ProSafe-RS restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for ProSafe-RS while awaiting vendor patch.	97	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5945	665	9025	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	MELSEC iQ-R PLC not deployed within IT operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5946	665	9026	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by IT team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5947	665	9027	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	IT team assessing exposure of DVP-ES2 PLC in the environment.	97	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5948	665	9028	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding DIAEnergie; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5949	665	9029	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to CIMPLICITY SCADA restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for CIMPLICITY SCADA while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5950	665	9030	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	Mark VIe Controller not deployed within IT operational environment.	97	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5951	665	9031	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by IT team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5952	665	9032	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	IT team assessing exposure of NPort Serial Device Server in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5953	665	9033	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding NSa Firewall; patch timeline pending confirmation.	97	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5954	665	9034	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to Global VPN Client restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for Global VPN Client while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5955	665	9035	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	Quantum Security Gateway not deployed within IT operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5956	665	9036	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by IT team.	97	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5957	666	9021	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	SCADA/OT team assessing exposure of Experion PKS in the environment.	102	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5958	666	9022	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding ControlEdge PLC; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5959	666	9023	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to CENTUM VP restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for CENTUM VP while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5960	666	9024	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	ProSafe-RS not deployed within SCADA/OT operational environment.	102	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5961	666	9025	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by SCADA/OT team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5962	666	9026	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	SCADA/OT team assessing exposure of GOT2000 HMI in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5963	666	9027	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding DVP-ES2 PLC; patch timeline pending confirmation.	102	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5964	666	9028	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to DIAEnergie restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for DIAEnergie while awaiting vendor patch.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5965	666	9029	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	CIMPLICITY SCADA not deployed within SCADA/OT operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5966	666	9030	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by SCADA/OT team.	102	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5967	666	9031	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	SCADA/OT team assessing exposure of EDS Industrial Switch in the environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5968	666	9032	In Progress	Vendor Contacted	Y	2026-08-15	2026-10-01	\N	\N	Y	N	\N	6-8 weeks	Vendor engaged regarding NPort Serial Device Server; patch timeline pending confirmation.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5969	666	9033	In Progress	Compensatory Controls Applied	Y	2026-08-15	2026-10-01	\N	\N	Y	Y	Access to NSa Firewall restricted to authorized OT personnel pending patch.	6-8 weeks	Interim controls applied for NSa Firewall while awaiting vendor patch.	102	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5970	666	9034	Not Applicable	Not Deployed	N	\N	\N	\N	\N	N	N	\N	\N	Global VPN Client not deployed within SCADA/OT operational environment.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5971	666	9035	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	Entry logged for review by SCADA/OT team.	\N	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
5972	666	9036	Under Review	Under Review	Y	\N	\N	\N	\N	N	N	\N	\N	SCADA/OT team assessing exposure of CloudGuard in the environment.	102	2026-07-22 18:30:00+05	2026-07-22 18:30:00+05	\N
\.

COPY public.notifications (id, user_id, admin_id, type, title, message, entry_id, is_read, created_at, read_at, data) FROM stdin;
11	\N	\N	info	Sheet Uploaded – August 2026	Monthly Advisory Report for August 2026 has been uploaded and is ready for distribution.	\N	t	2026-07-22 17:00:00+05	2026-07-22 17:00:00+05	\N
12	\N	\N	info	Sheet Distributed – August 2026	Monthly Advisory Report for August 2026 has been distributed to all 7 teams.	\N	t	2026-07-22 17:30:00+05	2026-07-22 17:30:00+05	\N
13	72	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for August 2026. Please review and respond.	\N	f	2026-07-22 17:30:00+05	\N	{"action": "sheet_assigned", "sheet_id": 132, "sheet_title": "Monthly Advisory Report - 2026-August", "team_name": "Distribution"}
14	77	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for August 2026. Please review and respond.	\N	f	2026-07-22 17:30:00+05	\N	{"action": "sheet_assigned", "sheet_id": 132, "sheet_title": "Monthly Advisory Report - 2026-August", "team_name": "Transmission"}
15	82	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for August 2026. Please review and respond.	\N	f	2026-07-22 17:30:00+05	\N	{"action": "sheet_assigned", "sheet_id": 132, "sheet_title": "Monthly Advisory Report - 2026-August", "team_name": "Generation"}
16	87	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for August 2026. Please review and respond.	\N	f	2026-07-22 17:30:00+05	\N	{"action": "sheet_assigned", "sheet_id": 132, "sheet_title": "Monthly Advisory Report - 2026-August", "team_name": "Cyber Security"}
17	92	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for August 2026. Please review and respond.	\N	f	2026-07-22 17:30:00+05	\N	{"action": "sheet_assigned", "sheet_id": 132, "sheet_title": "Monthly Advisory Report - 2026-August", "team_name": "Networking"}
18	97	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for August 2026. Please review and respond.	\N	f	2026-07-22 17:30:00+05	\N	{"action": "sheet_assigned", "sheet_id": 132, "sheet_title": "Monthly Advisory Report - 2026-August", "team_name": "IT"}
19	102	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for August 2026. Please review and respond.	\N	f	2026-07-22 17:30:00+05	\N	{"action": "sheet_assigned", "sheet_id": 132, "sheet_title": "Monthly Advisory Report - 2026-August", "team_name": "SCADA/OT"}
20	87	\N	advisory_alert	Critical Advisory: Experion PKS	A critical-severity advisory has been identified for Experion PKS (CVE-2026-21044). Please assess impact on your deployed assets.	9021	f	2026-07-22 18:30:00+05	\N	{"advisory_id": "ICSA-26-215-01", "risk_level": "Critical", "product": "Experion PKS"}
21	87	\N	advisory_alert	Critical Advisory: MELSEC iQ-R PLC	A critical-severity advisory has been identified for MELSEC iQ-R PLC (CVE-2026-23200). Please assess impact on your deployed assets.	9025	f	2026-07-22 18:30:00+05	\N	{"advisory_id": "ICSA-26-220-01", "risk_level": "Critical", "product": "MELSEC iQ-R PLC"}
22	87	\N	advisory_alert	Critical Advisory: CIMPLICITY SCADA	A critical-severity advisory has been identified for CIMPLICITY SCADA (CVE-2026-25330). Please assess impact on your deployed assets.	9029	f	2026-07-22 18:30:00+05	\N	{"advisory_id": "ICSA-26-225-01", "risk_level": "Critical", "product": "CIMPLICITY SCADA"}
23	87	\N	advisory_alert	Critical Advisory: NSa Firewall	A critical-severity advisory has been identified for NSa Firewall (CVE-2026-27550). Please assess impact on your deployed assets.	9033	f	2026-07-22 18:30:00+05	\N	{"advisory_id": "ICSA-26-230-01", "risk_level": "Critical", "product": "NSa Firewall"}
24	72	70	info	Welcome to Advisory Tracker	Hi Ayesha, your account has been created and you have been assigned to your team. Please change your password after first login.	\N	f	2026-07-22 15:00:00+05	\N	\N
25	73	70	info	Welcome to Advisory Tracker	Hi Bilal, your account has been created and you have been assigned to your team. Please change your password after first login.	\N	f	2026-07-22 15:00:00+05	\N	\N
26	74	70	info	Welcome to Advisory Tracker	Hi Zainab, your account has been created and you have been assigned to your team. Please change your password after first login.	\N	f	2026-07-22 15:00:00+05	\N	\N
27	75	70	info	Welcome to Advisory Tracker	Hi Usman, your account has been created and you have been assigned to your team. Please change your password after first login.	\N	f	2026-07-22 15:00:00+05	\N	\N
28	76	70	info	Welcome to Advisory Tracker	Hi Hina, your account has been created and you have been assigned to your team. Please change your password after first login.	\N	f	2026-07-22 15:00:00+05	\N	\N
29	77	70	info	Welcome to Advisory Tracker	Hi Farhan, your account has been created and you have been assigned to your team. Please change your password after first login.	\N	f	2026-07-22 15:00:00+05	\N	\N
\.

COPY public.custom_advisories (id, title, exec_summary, file_path, url, affected_products, view_count, created_at, updated_at, download_count) FROM stdin;
4	CISA ICS Advisory Digest – August 2026	August 2026 CISA advisory digest covering vulnerabilities in Honeywell Experion PKS, Yokogawa CENTUM VP, Mitsubishi Electric MELSEC iQ-R, GE Vernova CIMPLICITY, and SonicWall NSa firewalls. Multiple critical-rated CVEs require prioritised assessment across OT and IT environments.	\N	https://www.cisa.gov/ics-advisories	Honeywell Experion PKS, Yokogawa CENTUM VP, Mitsubishi Electric MELSEC iQ-R, GE Vernova CIMPLICITY, SonicWall NSa	0	2026-07-22 17:30:00+05	2026-07-22 17:30:00+05	0
\.

COPY public.team_products (id, team_id, product_id, created_at, updated_at) FROM stdin;
42	61	31	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
43	61	32	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
44	61	33	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
45	61	34	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
46	61	35	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
47	61	36	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
48	57	37	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
49	57	38	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
50	57	39	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
51	57	40	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
52	59	41	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
53	59	42	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
54	59	43	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
55	59	44	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
56	58	45	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
57	58	46	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
\.


-- Sequence setvals
--

SELECT pg_catalog.setval('public.custom_advisories_id_seq', 4, true);
SELECT pg_catalog.setval('public.edited_entries_tracking_id_seq', 4, true);
SELECT pg_catalog.setval('public.entry_logs_id_seq', 4, true);
SELECT pg_catalog.setval('public.knex_migrations_id_seq', 53, true);
SELECT pg_catalog.setval('public.knex_migrations_lock_index_seq', 3, true);
SELECT pg_catalog.setval('public.notifications_id_seq', 29, true);
SELECT pg_catalog.setval('public.permissions_id_seq', 269, true);
SELECT pg_catalog.setval('public.products_id_seq', 46, true);
SELECT pg_catalog.setval('public.role_permissions_id_seq', 449, true);
SELECT pg_catalog.setval('public.roles_id_seq', 36, true);
SELECT pg_catalog.setval('public.sheet_entries_id_seq', 9036, true);
SELECT pg_catalog.setval('public.sheet_responses_id_seq', 5972, true);
SELECT pg_catalog.setval('public.sheets_id_seq', 132, true);
SELECT pg_catalog.setval('public.team_products_id_seq', 57, true);
SELECT pg_catalog.setval('public.team_sheet_responses_id_seq', 1, false);
SELECT pg_catalog.setval('public.team_sheets_id_seq', 666, true);
SELECT pg_catalog.setval('public.teams_id_seq', 61, true);
SELECT pg_catalog.setval('public.user_permissions_id_seq', 1, false);
SELECT pg_catalog.setval('public.users_id_seq', 106, true);
SELECT pg_catalog.setval('public.vendors_id_seq', 68, true);

-- Name: custom_advisories custom_advisories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.custom_advisories
    ADD CONSTRAINT custom_advisories_pkey PRIMARY KEY (id);


--
-- Name: edited_entries_tracking edited_entries_tracking_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edited_entries_tracking
    ADD CONSTRAINT edited_entries_tracking_pkey PRIMARY KEY (id);


--
-- Name: edited_entries_tracking edited_entries_tracking_user_id_sheet_id_entry_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edited_entries_tracking
    ADD CONSTRAINT edited_entries_tracking_user_id_sheet_id_entry_id_unique UNIQUE (user_id, sheet_id, entry_id);


--
-- Name: entry_logs entry_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entry_logs
    ADD CONSTRAINT entry_logs_pkey PRIMARY KEY (id);


--
-- Name: knex_migrations_lock knex_migrations_lock_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.knex_migrations_lock
    ADD CONSTRAINT knex_migrations_lock_pkey PRIMARY KEY (index);


--
-- Name: knex_migrations knex_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.knex_migrations
    ADD CONSTRAINT knex_migrations_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: permissions permissions_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_name_unique UNIQUE (name);


--
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: role_permissions role_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_pkey PRIMARY KEY (id);


--
-- Name: role_permissions role_permissions_role_id_permission_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_role_id_permission_id_unique UNIQUE (role_id, permission_id);


--
-- Name: roles roles_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_unique UNIQUE (name);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: sheet_entries sheet_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_entries
    ADD CONSTRAINT sheet_entries_pkey PRIMARY KEY (id);


--
-- Name: sheet_responses sheet_responses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_responses
    ADD CONSTRAINT sheet_responses_pkey PRIMARY KEY (id);


--
-- Name: sheet_responses sheet_responses_team_sheet_id_original_entry_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_responses
    ADD CONSTRAINT sheet_responses_team_sheet_id_original_entry_id_unique UNIQUE (team_sheet_id, original_entry_id);


--
-- Name: sheets sheets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheets
    ADD CONSTRAINT sheets_pkey PRIMARY KEY (id);


--
-- Name: team_products team_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_products
    ADD CONSTRAINT team_products_pkey PRIMARY KEY (id);


--
-- Name: team_products team_products_team_id_product_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_products
    ADD CONSTRAINT team_products_team_id_product_id_unique UNIQUE (team_id, product_id);


--
-- Name: team_sheet_responses team_sheet_responses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_sheet_responses
    ADD CONSTRAINT team_sheet_responses_pkey PRIMARY KEY (id);


--
-- Name: team_sheets team_sheets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_sheets
    ADD CONSTRAINT team_sheets_pkey PRIMARY KEY (id);


--
-- Name: team_sheets team_sheets_sheet_id_team_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_sheets
    ADD CONSTRAINT team_sheets_sheet_id_team_id_unique UNIQUE (sheet_id, team_id);


--
-- Name: teams teams_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_unique UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (id);


--
-- Name: user_permissions user_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_permissions
    ADD CONSTRAINT user_permissions_pkey PRIMARY KEY (id);


--
-- Name: user_permissions user_permissions_user_id_permission_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_permissions
    ADD CONSTRAINT user_permissions_user_id_permission_unique UNIQUE (user_id, permission);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_unique UNIQUE (username);


--
-- Name: vendors vendors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendors
    ADD CONSTRAINT vendors_pkey PRIMARY KEY (id);


--
-- Name: edited_entries_tracking_sheet_id_entry_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX edited_entries_tracking_sheet_id_entry_id_index ON public.edited_entries_tracking USING btree (sheet_id, entry_id);


--
-- Name: edited_entries_tracking_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX edited_entries_tracking_user_id_index ON public.edited_entries_tracking USING btree (user_id);


--
-- Name: edited_entries_tracking_user_id_sheet_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX edited_entries_tracking_user_id_sheet_id_index ON public.edited_entries_tracking USING btree (user_id, sheet_id);


--
-- Name: entry_logs_action_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX entry_logs_action_index ON public.entry_logs USING btree (action);


--
-- Name: entry_logs_created_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX entry_logs_created_at_index ON public.entry_logs USING btree (created_at);


--
-- Name: entry_logs_entry_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX entry_logs_entry_id_index ON public.entry_logs USING btree (entry_id);


--
-- Name: entry_logs_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX entry_logs_user_id_index ON public.entry_logs USING btree (user_id);


--
-- Name: idx_sheet_entries_advisory_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_sheet_entries_advisory_date ON public.sheet_entries USING btree (advisory_date);


--
-- Name: idx_sheet_entries_advisory_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_sheet_entries_advisory_id ON public.sheet_entries USING btree (advisory_id);


--
-- Name: idx_sheet_entries_assigned_team; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_sheet_entries_assigned_team ON public.sheet_entries USING btree (assigned_team);


--
-- Name: notifications_admin_id_is_read_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX notifications_admin_id_is_read_index ON public.notifications USING btree (admin_id, is_read);


--
-- Name: notifications_created_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX notifications_created_at_index ON public.notifications USING btree (created_at);


--
-- Name: notifications_type_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX notifications_type_index ON public.notifications USING btree (type);


--
-- Name: edited_entries_tracking edited_entries_tracking_entry_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edited_entries_tracking
    ADD CONSTRAINT edited_entries_tracking_entry_id_foreign FOREIGN KEY (entry_id) REFERENCES public.sheet_entries(id) ON DELETE CASCADE;


--
-- Name: edited_entries_tracking edited_entries_tracking_response_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edited_entries_tracking
    ADD CONSTRAINT edited_entries_tracking_response_id_foreign FOREIGN KEY (response_id) REFERENCES public.sheet_responses(id) ON DELETE CASCADE;


--
-- Name: edited_entries_tracking edited_entries_tracking_sheet_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edited_entries_tracking
    ADD CONSTRAINT edited_entries_tracking_sheet_id_foreign FOREIGN KEY (sheet_id) REFERENCES public.sheets(id) ON DELETE CASCADE;


--
-- Name: edited_entries_tracking edited_entries_tracking_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edited_entries_tracking
    ADD CONSTRAINT edited_entries_tracking_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: entry_logs entry_logs_entry_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entry_logs
    ADD CONSTRAINT entry_logs_entry_id_foreign FOREIGN KEY (entry_id) REFERENCES public.sheet_entries(id) ON DELETE CASCADE;


--
-- Name: entry_logs entry_logs_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entry_logs
    ADD CONSTRAINT entry_logs_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: notifications notifications_admin_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_admin_id_foreign FOREIGN KEY (admin_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: notifications notifications_entry_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_entry_id_foreign FOREIGN KEY (entry_id) REFERENCES public.sheet_entries(id) ON DELETE CASCADE;


--
-- Name: notifications notifications_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: products products_vendor_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_vendor_id_foreign FOREIGN KEY (vendor_id) REFERENCES public.vendors(id) ON DELETE SET NULL;


--
-- Name: role_permissions role_permissions_permission_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_permission_id_foreign FOREIGN KEY (permission_id) REFERENCES public.permissions(id) ON DELETE CASCADE;


--
-- Name: role_permissions role_permissions_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- Name: sheet_entries sheet_entries_assigned_to_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_entries
    ADD CONSTRAINT sheet_entries_assigned_to_foreign FOREIGN KEY (assigned_to) REFERENCES public.users(id);


--
-- Name: sheet_entries sheet_entries_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_entries
    ADD CONSTRAINT sheet_entries_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE SET NULL;


--
-- Name: sheet_entries sheet_entries_sheet_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_entries
    ADD CONSTRAINT sheet_entries_sheet_id_foreign FOREIGN KEY (sheet_id) REFERENCES public.sheets(id) ON DELETE CASCADE;


--
-- Name: sheet_entries sheet_entries_vendor_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_entries
    ADD CONSTRAINT sheet_entries_vendor_id_foreign FOREIGN KEY (vendor_id) REFERENCES public.vendors(id) ON DELETE SET NULL;


--
-- Name: sheet_responses sheet_responses_original_entry_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_responses
    ADD CONSTRAINT sheet_responses_original_entry_id_foreign FOREIGN KEY (original_entry_id) REFERENCES public.sheet_entries(id) ON DELETE CASCADE;


--
-- Name: sheet_responses sheet_responses_team_sheet_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_responses
    ADD CONSTRAINT sheet_responses_team_sheet_id_foreign FOREIGN KEY (team_sheet_id) REFERENCES public.team_sheets(id) ON DELETE CASCADE;


--
-- Name: sheet_responses sheet_responses_updated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheet_responses
    ADD CONSTRAINT sheet_responses_updated_by_foreign FOREIGN KEY (updated_by) REFERENCES public.users(id);


--
-- Name: sheets sheets_uploaded_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sheets
    ADD CONSTRAINT sheets_uploaded_by_foreign FOREIGN KEY (uploaded_by) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: team_products team_products_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_products
    ADD CONSTRAINT team_products_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: team_products team_products_team_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_products
    ADD CONSTRAINT team_products_team_id_foreign FOREIGN KEY (team_id) REFERENCES public.teams(id) ON DELETE CASCADE;


--
-- Name: team_sheet_responses team_sheet_responses_submitted_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_sheet_responses
    ADD CONSTRAINT team_sheet_responses_submitted_by_foreign FOREIGN KEY (submitted_by) REFERENCES public.users(id);


--
-- Name: team_sheet_responses team_sheet_responses_team_sheet_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_sheet_responses
    ADD CONSTRAINT team_sheet_responses_team_sheet_id_foreign FOREIGN KEY (team_sheet_id) REFERENCES public.team_sheets(id) ON DELETE CASCADE;


--
-- Name: team_sheets team_sheets_sheet_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_sheets
    ADD CONSTRAINT team_sheets_sheet_id_foreign FOREIGN KEY (sheet_id) REFERENCES public.sheets(id) ON DELETE CASCADE;


--
-- Name: team_sheets team_sheets_team_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team_sheets
    ADD CONSTRAINT team_sheets_team_id_foreign FOREIGN KEY (team_id) REFERENCES public.teams(id) ON DELETE CASCADE;


--
-- Name: user_permissions user_permissions_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_permissions
    ADD CONSTRAINT user_permissions_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: users users_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE SET NULL;


--
-- Name: users users_team_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_team_id_foreign FOREIGN KEY (team_id) REFERENCES public.teams(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict gBjTm8pFAOOeV3Hv9Ll4nEN1ekv8xf5faAOhUBJKGy1Rsgp3h0GJBX9B8KtaItc

