--
-- PostgreSQL database dump
--

\restrict Y3h4qRwOSL0gLW2SjeIkmOgluR6UB5XP3dLgt9NUImn4m7aJkFpKCTglzpZF5C2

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
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    version character varying(100)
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
    cve text,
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
    sites jsonb DEFAULT '[]'::jsonb,
    assigned_at timestamp with time zone,
    progress_status character varying(50),
    progress_notes text,
    patching_status character varying(50),
    patched_date timestamp with time zone,
    patch_version character varying(255),
    patch_notes text,
    last_updated timestamp with time zone,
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
    site character varying(255),
    sites jsonb DEFAULT '[]'::jsonb,
    completion_notes text,
    patch_applied_date date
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

COPY public.custom_advisories (id, title, exec_summary, file_path, url, affected_products, view_count, created_at, updated_at, download_count) FROM stdin;
3	CISA ICS Advisory Digest – June 2026	June 2026 CISA advisory digest. High and critical vulnerabilities reported across Delta Electronics PLCs, Schneider Electric RTU/protection relays, Rockwell Automation FactoryTalk, and Siemens SIMATIC WinCC. OT/SCADA teams must prioritise assessment of deployed products.	\N	https://www.cisa.gov/ics-advisories	Delta Electronics DVP PLC, Schneider Electric EasyLogic, Rockwell FactoryTalk, Siemens SIMATIC	23	2026-07-22 13:05:00+05	2026-07-22 13:05:00+05	7
2	CISA ICS Advisory Digest – May 2026	May 2026 CISA advisory digest covering vulnerabilities in Siemens SIPROTEC 5, Rockwell Automation Arena Simulation, Fortinet FortiOS, and Cisco Industrial Network Director. Several critical-rated CVEs require immediate patching or compensatory controls.	\N	https://www.cisa.gov/ics-advisories	Siemens SIPROTEC 5, Rockwell Automation Arena, Fortinet FortiOS, Cisco IND	13	2026-07-21 18:00:00+05	2026-07-21 18:00:00+05	3
1	CISA ICS Advisory Digest – April 2026	Summary of ICS/SCADA advisories published by CISA in April 2026. Critical vulnerabilities were identified in ABB, Siemens, and Schneider Electric products commonly deployed in operational technology environments. Teams are advised to review and assess impact against their installed base.	uploads\\custom-advisories\\1785737749486_CISA_Advisories_7_2026__5_.xlsx	https://www.cisa.gov/ics-advisories	ABB Ability Symphony Plus, Siemens SINEC NMS, Schneider Electric EcoStruxure	17	2026-07-21 17:50:00+05	2026-08-03 11:15:49.493309+05	5
4	CISA ICS Advisory Digest – August 2026	August 2026 CISA advisory digest covering vulnerabilities in Honeywell Experion PKS, Yokogawa CENTUM VP, Mitsubishi Electric MELSEC iQ-R, GE Vernova CIMPLICITY, and SonicWall NSa firewalls. Multiple critical-rated CVEs require prioritised assessment across OT and IT environments.	\N	https://www.cisa.gov/ics-advisories	Honeywell Experion PKS, Yokogawa CENTUM VP, Mitsubishi Electric MELSEC iQ-R, GE Vernova CIMPLICITY, SonicWall NSa	7	2026-07-22 17:30:00+05	2026-07-22 17:30:00+05	5
5	CISA Adds Two Known Exploited Vulnerabilities to KEV Catalog	On July 22, 2026, the Cybersecurity and Infrastructure Security Agency (CISA) added two actively exploited vulnerabilities to its Known Exploited Vulnerabilities (KEV) Catalog:\r\n\r\nCVE-2026-16232 – Check Point SmartConsole Improper Authentication Vulnerability\r\nCVE-2026-50522 – Microsoft SharePoint Deserialization of Untrusted Data Vulnerability\r\n\r\nCISA confirmed these vulnerabilities are being actively exploited and warned that they pose significant risks to organizations. Under Binding Operational Directive (BOD) 26-04, U.S. Federal Civilian Executive Branch (FCEB) agencies must prioritize remediation of KEV-listed vulnerabilities on publicly exposed systems and verify whether systems were compromised before applying patches. Although the directive applies only to federal agencies, CISA strongly recommends that all organizations adopt risk-based vulnerability management and promptly remediate KEV-listed vulnerabilities to reduce cyber risk.	\N	https://www.cisa.gov/news-events/alerts/2026/07/22/cisa-adds-two-known-exploited-vulnerabilities-catalog	Check Point SmartConsole Microsoft SharePoint	4	2026-07-23 10:09:25.625234+05	2026-07-23 10:09:25.625234+05	5
6	United State-Supported Cyber Actors Conduct Phishing Campaign Targeting Users of Zimbra Collaboration Suite	A group of Russian state-supported cyber actors has been targeting and compromising various Western government and commercial organizations using the Zimbra Collaboration Suite (ZCS) software since at least July 2025. The Russian state-supported advanced persistent threat (APT) group’s activity is tracked in the cybersecurity community under several names (see Cybersecurity industry tracking), primarily as “LAUNDRY BEAR,” a name initially coined by the Netherlands General Intelligence and Security Service (AIVD) and Defence Intelligence and Security Service (MIVD) [1].\r\n\r\nLAUNDRY BEAR’s targeting is almost certainly to gather sensitive information for the Russian Federation, with these actors primarily focusing on the covert acquisition of email data. Previous campaigns indicated LAUNDRY BEAR relied on unsophisticated initial access techniques—including password spraying, phishing, and pass-the-cookie—allowing the group to successfully run high-volume operations. The latest campaign targeting ZCS uses a novel exploit that was a zero-day vulnerability when first exploited and continues to be successfully exploited. The vulnerability, Common Vulnerabilities and Exposures (CVE) CVE-2025-66376, was patched in November 2025. This demonstrates LAUNDRY BEAR’s intent and ability to deploy increasingly sophisticated technical capabilities.\r\n\r\nUnlike traditional phishing campaigns that persuade a user into taking an action, such as clicking a link or opening a file, LAUNDRY BEAR’s latest campaign leverages a view-based exploit that only requires a user to view a malicious email within a vulnerable version of the webmail service. Once viewed, the exploit attempts to exfiltrate the victim’s last 90 days of email communications, the organization email directory (i.e., Global Address List [GAL]), and other sensitive information to servers controlled by LAUNDRY BEAR. The exploit also attempts to establish persistent access to victim accounts through a variety of means as detailed in the Persistence and credential access section.\r\n\r\nThis Cybersecurity Advisory (CSA) warns of this ongoing malicious threat activity and urges organizations to update their vulnerable software and implement additional mitigations to thwart these Russian state-supported actors’ continued success. The CSA is being released by the following authoring and co-sealing agencies:\r\n\r\nUnited States National Security Agency (NSA)\r\nUnited States Federal Bureau of Investigation (FBI)\r\nNetherlands Defence Intelligence and Security Service (MIVD)\r\nNetherlands General Intelligence and Security Service (AIVD)\r\nUnited States Cybersecurity and Infrastructure Security Agency (CISA)\r\nUnited States Defense Counterintelligence and Security Agency (DCSA)\r\nUnited States Department of Defense Cyber Crime Center (DC3)\r\nUnited States Department of the Treasury\r\nUnited States Naval Criminal Investigative Service (NCIS)\r\nAustralian Signals Directorate’s Australian Cyber Security Centre (ASD’s ACSC)\r\nCommunications Security Establishment Canada’s (CSE’s) Canadian Centre for Cyber Security (Cyber Centre)\r\nNew Zealand National Cyber Security Centre (NCSC-NZ)\r\nUnited Kingdom National Cyber Security Centre (NCSC-UK)\r\nCzech Republic National Cyber and Information Security Agency (NÚKIB)1\r\nDanish Defence Intelligence Service (DDIS)2\r\nEstonian Foreign Intelligence Service (EFIS)3\r\nFinnish Defence Intelligence (FDI)4\r\nFinnish Security and Intelligence Service (SUPO)5\r\nFrench General Directorate for Internal Security (DGSI)6\r\nFrench National Cybersecurity Agency (ANSSI)7\r\nItalian External Intelligence and Security Agency (AISE)8\r\nItalian Internal Intelligence and Security Agency (AISI)9\r\nSecurity and Intelligence Service of the Republic of Moldova (SIS RM)10\r\nPolish Foreign Intelligence Agency (AW)11\r\nThe Military Counterintelligence Service of Poland (SKW)12\r\nSpain National Intelligence Centre (CNI)13\r\nSweden National Cyber Security Centre (NCSC-SE)14\r\nThe authoring agencies urge any organizations using ZCS to implement the recommendations listed within the Mitigations section of this advisory to reduce the risk associated with this activity. This CSA also includes specific remediations for organizations to implement if they discover the presence of the listed Indicators of compromise (IOCs).  \r\n\r\nAs more organizations update their ZCS software based on this CSA, LAUNDRY BEAR may discontinue the current campaign exploiting this vulnerability; however, based on the success of this and previous campaigns, it is very likely that the group will continue to target ZCS and other email systems used by organizations in Western countries. The actors will almost certainly continue to rely on email to engage potential victims by exploiting novel vulnerabilities and, when necessary, use social engineering techniques to assist with their efforts. The authoring agencies recommend organizations regularly update their mail service software and continuously monitor their email systems and emails for malicious activity.\r\n\r\nFor a downloadable list of IOCs, see:\r\n\r\nAA26-204A.stix.xml (STIX XML)\r\nAA26-204A.stix.json (STIX JSON)\r\nCybersecurity industry tracking\r\nThe cybersecurity industry provides overlapping cyber threat intelligence, indicators of compromise (IOCs), and mitigation recommendations related to these Russian state-supported cyber actors. While not exhaustive, the following are threat group names commonly used for these actors within the cybersecurity community:\r\n\r\nLAUNDRY BEAR\r\nVoid Blizzard [2]\r\nCL-STA-1114 [3]\r\nTA488 (formerly UNK_PitStop) [4]\r\nNote: Cybersecurity companies have different methods of tracking and attributing cyber actors, and this may not be a 1:1 correlation to the U.S. government’s understanding for all activity related to these groupings.	uploads\\custom-advisories\\1785737832489_advisory-document.xlsx	https://www.cisa.gov/news-events/cybersecurity-advisories/aa26-204a	\N	14	2026-07-27 10:24:19.467055+05	2026-08-03 11:17:12.494421+05	10
\.


--
-- Data for Name: edited_entries_tracking; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.edited_entries_tracking (id, user_id, sheet_id, entry_id, response_id, first_edited_at, last_edited_at, edit_count) FROM stdin;
133	71	194	13832	13886	2026-08-05 17:51:33.32343+05	2026-08-05 17:51:33.32343+05	1
135	71	194	13834	13888	2026-08-05 17:51:33.384027+05	2026-08-05 17:51:33.384027+05	1
137	71	194	13836	13890	2026-08-05 17:51:33.449577+05	2026-08-05 17:51:33.449577+05	1
139	71	194	13838	13892	2026-08-05 17:51:33.514874+05	2026-08-05 17:51:33.514874+05	1
141	71	194	13840	13894	2026-08-05 17:51:33.583628+05	2026-08-05 17:51:33.583628+05	1
130	71	194	13842	13896	2026-08-05 13:02:11.617331+05	2026-08-05 17:51:33.648677+05	3
144	71	194	13844	13898	2026-08-05 17:51:33.706848+05	2026-08-05 17:51:33.706848+05	1
127	71	194	13828	13882	2026-08-05 11:43:39.095072+05	2026-08-06 09:42:25.743454+05	12
146	76	194	13828	13699	2026-08-06 09:55:39.093886+05	2026-08-06 09:57:24.432201+05	5
120	71	169	13203	9289	2026-07-28 11:02:08.778534+05	2026-07-28 11:29:47.665388+05	11
131	71	194	13830	13884	2026-08-05 17:51:33.252473+05	2026-08-06 10:05:19.057804+05	5
121	71	169	13173	9259	2026-07-28 11:26:51.331978+05	2026-07-29 10:27:59.671068+05	3
125	71	168	13138	8981	2026-08-04 16:09:22.389157+05	2026-08-04 16:09:24.856322+05	2
123	71	169	13174	9260	2026-07-29 11:56:50.50584+05	2026-08-04 17:00:14.476732+05	9
129	71	194	13829	13883	2026-08-05 12:13:49.404983+05	2026-08-05 17:51:33.21804+05	2
134	71	194	13833	13887	2026-08-05 17:51:33.354004+05	2026-08-05 17:51:33.354004+05	1
136	71	194	13835	13889	2026-08-05 17:51:33.415489+05	2026-08-05 17:51:33.415489+05	1
138	71	194	13837	13891	2026-08-05 17:51:33.481652+05	2026-08-05 17:51:33.481652+05	1
140	71	194	13839	13893	2026-08-05 17:51:33.549763+05	2026-08-05 17:51:33.549763+05	1
142	71	194	13841	13895	2026-08-05 17:51:33.616897+05	2026-08-05 17:51:33.616897+05	1
143	71	194	13843	13897	2026-08-05 17:51:33.677968+05	2026-08-05 17:51:33.677968+05	1
145	71	194	13845	13899	2026-08-05 17:51:33.737198+05	2026-08-05 17:51:33.737198+05	1
132	71	194	13831	13885	2026-08-05 17:51:33.290276+05	2026-08-06 10:03:24.718385+05	3
119	85	168	13138	8946	2026-07-27 00:32:11.990085+05	2026-07-27 00:32:12.030918+05	2
122	76	168	13138	8876	2026-07-29 11:42:43.483406+05	2026-07-29 11:43:05.789682+05	4
126	71	168	13139	8982	2026-08-04 17:06:40.072275+05	2026-08-04 17:06:41.884639+05	2
128	71	194	13846	13900	2026-08-05 12:11:12.982671+05	2026-08-05 12:11:12.982671+05	1
\.


--
-- Data for Name: entry_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entry_logs (id, entry_id, user_id, action, details, metadata, created_at, updated_at) FROM stdin;
5	13325	\N	claimed	Entry claimed by Nida Baig for site: null	\N	2026-08-04 17:07:04.915+05	2026-08-04 17:07:04.90838+05
6	13325	\N	released	Entry released and made available for others to claim	\N	2026-08-04 17:07:05.031+05	2026-08-04 17:07:05.029917+05
7	13326	\N	claimed	Entry claimed by Nida Baig for site: null	\N	2026-08-04 17:08:12.159+05	2026-08-04 17:08:12.147512+05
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
54	20260729_001_add_sites_array_column.js	25	2026-07-29 11:37:40.197+05
55	20260803_001_add_version_to_products.js	26	2026-08-03 14:28:02.549+05
56	20260803_002_widen_sheet_entries_cve.js	27	2026-08-03 15:34:37.952+05
57	20260804_001_add_missing_workflow_columns.js	28	2026-08-04 17:06:12.488+05
58	20260804_002_reconcile_schema_drift.js	28	2026-08-04 17:06:12.562+05
59	20260804_003_add_hot_path_indexes.js	28	2026-08-04 17:06:12.612+05
60	20260804_004_seed_missing_permissions.js	28	2026-08-04 17:06:12.659+05
61	20260805_001_remove_team_lead_role.js	29	2026-08-05 11:11:44.183+05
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
7	71	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for June 2026. Please review and respond.	\N	f	2026-07-22 13:54:00+05	\N	{"action": "sheet_assigned", "sheet_id": 130, "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-June"}
8	71	\N	team_sheet_assigned	New Sheet Assigned	You have been assigned the Monthly Advisory Report for July 2026. Please review and respond.	\N	f	2026-07-22 13:56:44+05	\N	{"action": "sheet_assigned", "sheet_id": 131, "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-July"}
9	71	\N	advisory_alert	Critical Advisory: FortiGate Firewall	A critical-severity advisory has been identified for FortiGate Firewall (CVE-2026-32756). Please assess impact on your deployed assets.	\N	f	2026-07-22 14:00:00+05	\N	{"product": "FortiGate Firewall", "risk_level": "Critical", "advisory_id": "icsa-26-134-01"}
10	\N	\N	info	Sheet Uploaded – July 2026	Monthly Advisory Report for July 2026 has been uploaded and distributed to all teams.	\N	f	2026-07-22 13:56:06+05	\N	\N
11	\N	\N	info	Sheet Uploaded – August 2026	Monthly Advisory Report for August 2026 has been uploaded and is ready for distribution.	\N	t	2026-07-22 17:00:00+05	2026-07-22 17:00:00+05	\N
12	\N	\N	info	Sheet Distributed – August 2026	Monthly Advisory Report for August 2026 has been distributed to all 7 teams.	\N	t	2026-07-22 17:30:00+05	2026-07-22 17:30:00+05	\N
30	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.711748+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5909"}
31	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.736058+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5910"}
32	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.757149+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5911"}
33	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.776348+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5912"}
34	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.800644+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5913"}
35	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.828999+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5914"}
36	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.862666+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5915"}
37	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.885888+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5916"}
38	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.902968+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5917"}
39	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.918559+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5918"}
40	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.934252+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5919"}
41	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.949204+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5920"}
42	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.96538+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5921"}
43	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.98229+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5922"}
44	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:51.999711+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5923"}
45	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:11:52.017156+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5924"}
46	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:12:33.212284+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5909"}
47	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-August"	\N	f	2026-07-22 16:12:33.218283+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 132, "team_name": "Cyber Security", "response_id": "5909"}
48	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-22 16:12:48.883531+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 131, "team_name": "Cyber Security", "response_id": "5805"}
49	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-22 16:12:48.905069+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 131, "team_name": "Cyber Security", "response_id": "5805"}
50	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-22 16:17:54.869182+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 131, "team_name": "Cyber Security", "response_id": "5805"}
51	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-22 16:17:54.871456+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 131, "team_name": "Cyber Security", "response_id": "5805"}
52	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-22 16:17:58.855017+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 131, "team_name": "Cyber Security", "response_id": "5810"}
53	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-22 16:17:58.856832+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 131, "team_name": "Cyber Security", "response_id": "5810"}
54	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-22 16:20:25.627129+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 130, "team_name": "Cyber Security", "response_id": "5720"}
55	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-22 16:20:25.665782+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 130, "team_name": "Cyber Security", "response_id": "5720"}
56	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-22 16:20:29.466726+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 130, "team_name": "Cyber Security", "response_id": "5708"}
57	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-22 16:20:29.467759+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 130, "team_name": "Cyber Security", "response_id": "5708"}
72	78	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-07-23 16:30:30.596987+05	\N	{"action": "sheet_unlocked", "reason": "Work again on this", "team_id": "56", "sheet_id": "132", "team_name": "Transmission", "unlocked_by": "admin"}
73	79	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-07-23 16:30:30.618695+05	\N	{"action": "sheet_unlocked", "reason": "Work again on this", "team_id": "56", "sheet_id": "132", "team_name": "Transmission", "unlocked_by": "admin"}
74	80	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-07-23 16:30:30.620378+05	\N	{"action": "sheet_unlocked", "reason": "Work again on this", "team_id": "56", "sheet_id": "132", "team_name": "Transmission", "unlocked_by": "admin"}
75	81	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-07-23 16:30:30.621898+05	\N	{"action": "sheet_unlocked", "reason": "Work again on this", "team_id": "56", "sheet_id": "132", "team_name": "Transmission", "unlocked_by": "admin"}
77	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:17:22.676409+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6161"}
78	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:17:22.694254+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6161"}
79	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:17:23.334286+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6161"}
80	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:17:23.334588+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6161"}
81	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:27.595054+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6162"}
82	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:27.595351+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6162"}
83	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:29.867802+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6163"}
86	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:34.709368+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6164"}
87	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:37.548605+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6165"}
90	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:39.641994+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6166"}
92	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:41.718233+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6167"}
93	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:44.1225+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6161"}
84	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:29.868326+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6163"}
85	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:34.708901+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6164"}
88	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:37.548944+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6165"}
89	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:39.641671+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6166"}
91	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:41.717779+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6167"}
94	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-June"	\N	f	2026-07-26 02:18:44.12421+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 142, "team_name": "Cyber Security", "response_id": "6161"}
95	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.168656+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
96	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.170817+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
97	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.544956+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
98	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.545178+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
99	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.545369+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
100	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.550819+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
101	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.552064+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
102	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.556745+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
103	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.609475+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
104	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.841425+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
105	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.852901+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
106	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:43.853111+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
107	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:44.006288+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
108	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:44.006783+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
109	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:44.776553+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
110	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 02:56:44.920764+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 149, "team_name": "Cyber Security", "response_id": "6695"}
111	\N	\N	info	Database Cleanup	All sheet entries (0 total) have been deleted from the database	\N	f	2026-07-26 20:47:18.334675+05	\N	\N
112	\N	\N	info	Database Cleanup	All sheet entries (2 total) have been deleted from the database	\N	f	2026-07-26 20:48:45.112375+05	\N	\N
113	\N	\N	info	Database Cleanup	All sheet entries (2 total) have been deleted from the database	\N	f	2026-07-26 20:49:24.041066+05	\N	\N
114	\N	\N	info	Database Cleanup	All sheet entries (0 total) have been deleted from the database	\N	f	2026-07-26 20:51:16.129751+05	\N	\N
115	\N	\N	info	Database Cleanup	All sheet entries (0 total) have been deleted from the database	\N	f	2026-07-26 20:53:14.445215+05	\N	\N
116	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:05.172828+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
117	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:05.193532+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
119	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:23.836625+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
121	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:29.335396+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
122	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:33.330477+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
124	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:43.083861+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
125	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:43.101109+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
126	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:00.745005+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
128	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:05.939739+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
130	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:09.100782+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
133	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:11.709462+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
134	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:15.024361+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
137	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:23.561153+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
138	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:26.482369+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
141	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:29.841542+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
142	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:34.411307+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
145	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:37.360108+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
146	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:46.666342+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
149	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:49.333251+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
150	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:52.194817+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
118	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:23.836273+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
120	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:29.332575+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
123	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:56:33.330666+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
127	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:00.74526+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
129	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:05.939904+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
131	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:09.102232+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
132	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:11.708997+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
135	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:15.024563+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
136	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:23.550567+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
139	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:26.482687+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
140	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:29.841276+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
143	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:34.411585+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
144	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:37.359894+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
147	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:46.666614+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
148	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:49.33268+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
151	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:52.195318+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
152	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:54.558359+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
153	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:54.558547+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
154	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:56.987885+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
155	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:57:56.988202+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
156	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:02.735521+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
157	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:02.736037+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6995"}
158	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:09.286882+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
159	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:09.287171+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6984"}
160	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:13.778643+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
161	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:13.780712+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6980"}
163	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:17.540737+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
164	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:28.964787+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
165	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:28.984912+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
166	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:31.027548+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
169	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:33.222017+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
170	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:36.205652+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
172	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:39.074797+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
177	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:44.790929+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
178	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:01.268904+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
179	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:01.283913+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
180	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:04.462003+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
185	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:14.307659+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
186	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:28.934335+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
189	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:00:46.699745+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
162	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:17.540531+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "6979"}
167	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:31.028536+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
168	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:33.221711+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
171	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:36.208519+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
173	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:39.076195+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
174	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:41.834293+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
175	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:41.848032+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
176	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:58:44.790639+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7012"}
181	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:04.462502+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
182	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:08.120053+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
183	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:08.129558+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
184	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:14.303208+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
187	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 20:59:28.934586+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
188	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:00:46.69297+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 152, "team_name": "Cyber Security", "response_id": "7001"}
190	\N	\N	info	Database Cleanup	All sheet entries (239 total) have been deleted from the database	\N	f	2026-07-26 21:12:06.075444+05	\N	\N
191	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:32:29.978825+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
192	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:32:29.997111+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
193	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:32:54.868813+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7017"}
194	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:32:54.870974+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7017"}
195	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:33:59.949888+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7014"}
196	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:33:59.966403+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7014"}
197	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:23.736879+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7046"}
198	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:23.737847+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7046"}
199	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:35.33652+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7038"}
200	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:35.345818+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7038"}
201	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:51.118863+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
202	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:51.139204+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
203	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:51.442184+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
204	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:51.458644+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
205	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:51.705157+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
207	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:51.982382+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
209	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:52.669837+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
211	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:52.926103+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
206	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:51.705439+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
208	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:51.98264+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
210	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:52.670081+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
212	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:52.926313+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
213	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:53.123579+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
214	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:34:53.138159+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7016"}
215	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:36:43.082984+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7014"}
216	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:36:43.084677+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7014"}
217	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:36:58.191733+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7015"}
218	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:36:58.191935+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 159, "team_name": "Cyber Security", "response_id": "7015"}
223	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:46:52.4293+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
224	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:46:52.431218+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
225	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:08.18224+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
226	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:08.182461+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
227	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:12.303542+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
228	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:12.30527+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
229	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:21.15058+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
230	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:21.150842+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
231	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:37.130863+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
232	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:37.131035+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
233	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:40.189422+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
234	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:40.189605+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
235	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:56.354813+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
238	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:01.857987+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
239	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:07.501378+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7155"}
242	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:10.069616+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7159"}
243	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:14.187827+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7159"}
246	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:17.40243+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7155"}
236	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:47:56.356717+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
237	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:01.857801+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7154"}
240	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:07.503799+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7155"}
241	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:10.058733+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7159"}
244	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:14.188034+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7159"}
245	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-26 21:48:17.402222+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 159, "team_name": "Generation", "response_id": "7155"}
247	\N	\N	info	Database Cleanup	All sheets (7) and their entries (35 total) have been deleted from the database	\N	f	2026-07-26 22:25:27.521641+05	\N	\N
248	78	\N	team_draft_saved	Team Draft Saved	sana.iqbal from Transmission saved a draft in sheet "Monthly Advisory Report - 2026-10"	\N	f	2026-07-26 22:27:29.714257+05	\N	{"action": "draft_saved", "team_id": 56, "sheet_id": 160, "team_name": "Transmission", "response_id": "7192"}
249	74	\N	team_draft_saved	Team Draft Saved	zainab.malik from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-10"	\N	f	2026-07-26 22:27:29.832139+05	\N	{"action": "draft_saved", "team_id": 55, "sheet_id": 160, "team_name": "Distribution", "response_id": "7189"}
250	\N	\N	info	Database Cleanup	All sheets (1) and their entries (2 total) have been deleted from the database	\N	f	2026-07-26 22:28:21.290293+05	\N	\N
251	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-26 23:01:31.66688+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 167, "team_name": "Generation", "response_id": "8700"}
252	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-26 23:01:31.692016+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 167, "team_name": "Generation", "response_id": "8700"}
253	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-26 23:01:38.476219+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 167, "team_name": "Generation", "response_id": "8699"}
254	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-26 23:01:38.483764+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 167, "team_name": "Generation", "response_id": "8699"}
255	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-26 23:02:23.03048+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 167, "team_name": "Generation", "response_id": "8699"}
256	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-07-26 23:02:23.046021+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 167, "team_name": "Generation", "response_id": "8699"}
257	\N	\N	info	Database Cleanup	All sheets (7) and their entries (239 total) have been deleted from the database	\N	f	2026-07-26 23:03:22.558084+05	\N	\N
258	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-27 00:32:11.999554+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 168, "team_name": "Generation", "response_id": "8946"}
259	85	\N	team_draft_saved	Team Draft Saved	tariq.mehmood from Generation saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-27 00:32:12.03554+05	\N	{"action": "draft_saved", "team_id": 57, "sheet_id": 168, "team_name": "Generation", "response_id": "8946"}
260	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:02:08.803412+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
261	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:03:08.929121+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
262	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:05:55.434823+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
263	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:06:03.497448+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
264	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:06:09.110431+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
265	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:26:51.337502+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9259"}
266	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:26:59.074909+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
267	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:28:38.973344+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
268	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:28:46.53005+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
269	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:28:58.072454+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
270	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:29:42.791375+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
271	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-28 11:29:47.669645+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9289"}
274	88	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:00:01.681086+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
275	88	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:00:01.837323+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
276	89	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:00:02.857789+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
277	89	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:00:03.101864+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
278	90	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:00:04.562081+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
279	90	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:00:04.565273+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
280	91	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:00:06.04614+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
281	91	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:00:06.072009+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
364	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-08-04 17:00:14.357179+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9260"}
366	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-08-04 17:06:40.088441+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 168, "team_name": "Cyber Security", "response_id": "8982"}
369	88	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-04 17:06:41.06247+05	\N	{"action": "sheet_unlocked", "reason": "Admin decision", "team_id": "58", "sheet_id": "168", "team_name": "Cyber Security", "unlocked_by": "admin"}
287	88	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:01:21.62036+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
288	89	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:01:23.509694+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
289	90	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:01:24.955538+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
290	91	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 10:01:26.089974+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
293	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-29 10:27:56.451326+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9259"}
294	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-29 10:27:59.676334+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9259"}
292	\N	70	patching_reminder_admin	Patching Reminder - Admin Alert	Team Cyber Security has 1 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2026-February".	\N	t	2026-07-29 10:01:29.377037+05	2026-07-29 11:42:15.199387+05	{"action": "patching_reminder_admin", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
295	76	\N	team_draft_saved	Team Draft Saved	hina.siddiqui from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-29 11:42:43.496437+05	\N	{"action": "draft_saved", "team_id": 55, "sheet_id": 168, "team_name": "Distribution", "response_id": "8876"}
296	76	\N	team_draft_saved	Team Draft Saved	hina.siddiqui from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-29 11:42:52.966032+05	\N	{"action": "draft_saved", "team_id": 55, "sheet_id": 168, "team_name": "Distribution", "response_id": "8876"}
297	76	\N	team_draft_saved	Team Draft Saved	hina.siddiqui from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-29 11:43:05.303767+05	\N	{"action": "draft_saved", "team_id": 55, "sheet_id": 168, "team_name": "Distribution", "response_id": "8876"}
298	76	\N	team_draft_saved	Team Draft Saved	hina.siddiqui from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-07-29 11:43:05.795652+05	\N	{"action": "draft_saved", "team_id": 55, "sheet_id": 168, "team_name": "Distribution", "response_id": "8876"}
299	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-29 11:56:50.515383+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9260"}
300	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-07-29 11:56:54.695947+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9260"}
303	88	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:11.199869+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
304	89	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:14.003116+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
312	91	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:51.399171+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
313	71	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:53.035909+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
305	90	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:34.571331+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
306	91	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:39.223104+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
307	88	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:42.748536+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
308	71	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:45.25547+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
309	89	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:45.716422+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
310	\N	70	patching_reminder_admin	Patching Reminder - Admin Alert	Team Cyber Security has 1 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2026-February".	\N	f	2026-07-29 14:40:47.355234+05	\N	{"action": "patching_reminder_admin", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
311	90	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:40:48.555999+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
321	90	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:45:31.160393+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
314	\N	70	patching_reminder_admin	Patching Reminder - Admin Alert	Team Cyber Security has 1 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2026-February".	\N	f	2026-07-29 14:40:55.981929+05	\N	{"action": "patching_reminder_admin", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
317	88	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:45:05.901162+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
318	88	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:45:06.06592+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
319	89	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:45:22.976013+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
320	89	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:45:25.406123+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
322	90	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:45:44.836246+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
323	91	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:46:04.368253+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
324	91	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:46:12.634668+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
325	71	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:46:13.064704+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
326	71	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 14:46:28.711491+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
327	\N	70	patching_reminder_admin	Patching Reminder - Admin Alert	Team Cyber Security has 1 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2026-February".	\N	f	2026-07-29 14:46:30.841821+05	\N	{"action": "patching_reminder_admin", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
328	\N	70	patching_reminder_admin	Patching Reminder - Admin Alert	Team Cyber Security has 1 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2026-February".	\N	f	2026-07-29 14:46:31.283725+05	\N	{"action": "patching_reminder_admin", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
331	88	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:07.811082+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
332	88	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:20.808559+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
365	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-08-04 17:00:14.482242+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9260"}
396	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.389585+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13888"}
397	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.420721+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13889"}
398	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.455537+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13890"}
399	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.487473+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13891"}
333	89	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:40.719863+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
334	89	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:41.010722+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
335	90	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:42.649389+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
339	71	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:45.171133+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
340	71	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:45.600955+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
341	\N	70	patching_reminder_admin	Patching Reminder - Admin Alert	Team Cyber Security has 1 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2026-February".	\N	f	2026-07-29 15:25:46.730496+05	\N	{"action": "patching_reminder_admin", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
342	\N	70	patching_reminder_admin	Patching Reminder - Admin Alert	Team Cyber Security has 1 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2026-February".	\N	f	2026-07-29 15:25:47.442869+05	\N	{"action": "patching_reminder_admin", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
336	90	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:42.651477+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
337	91	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:44.119869+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
338	91	\N	patching_reminder	Patching Reminder	Today is the implementation date for 1 patching task(s) in sheet "Monthly Advisory Report - 2026-February". Please review and update the status.	\N	f	2026-07-29 15:25:44.195797+05	\N	{"action": "patching_reminder", "team_id": "58", "team_name": "Cyber Security", "sheet_title": "Monthly Advisory Report - 2026-February", "response_count": 1, "implementation_date": "2026-07-29"}
343	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:00:54.564995+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
344	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:01:04.604918+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
345	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:01:38.405786+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
346	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:01:52.473536+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
347	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:01:56.946934+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
348	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:01:59.560251+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
349	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:03:52.092328+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
350	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:04:01.005203+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
351	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:04:19.472968+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
352	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:04:24.715038+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
353	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:04:52.029805+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
354	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:04:54.974269+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
355	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-03 17:04:59.974574+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
356	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-04 15:31:38.577676+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 191, "team_name": "Cyber Security", "response_id": "13441"}
357	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-08-04 16:00:52.190014+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9260"}
358	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-08-04 16:00:52.29612+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9260"}
359	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-08-04 16:09:22.400408+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 168, "team_name": "Cyber Security", "response_id": "8981"}
360	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-08-04 16:09:25.258742+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 168, "team_name": "Cyber Security", "response_id": "8981"}
361	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-08-04 16:21:14.617405+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9260"}
362	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-08-04 16:37:28.373932+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9260"}
363	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-08-04 16:45:17.017335+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 169, "team_name": "Cyber Security", "response_id": "9260"}
367	\N	\N	team_sheet_completed	Team Sheet Completed: Monthly Advisory Report - 2026-April	Team "Cyber Security" has completed all entries for sheet "Monthly Advisory Report - 2026-April". Total entries: 35	\N	f	2026-08-04 17:06:40.279606+05	\N	{"team_id": 58, "sheet_id": "168", "team_name": "Cyber Security", "sheet_name": "Monthly Advisory Report - 2026-April", "total_entries": 35, "completion_notes": "verified by audit"}
375	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-April"	\N	f	2026-08-04 17:06:41.891709+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 168, "team_name": "Cyber Security", "response_id": "8982"}
370	89	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-04 17:06:41.064466+05	\N	{"action": "sheet_unlocked", "reason": "Admin decision", "team_id": "58", "sheet_id": "168", "team_name": "Cyber Security", "unlocked_by": "admin"}
371	90	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-04 17:06:41.066523+05	\N	{"action": "sheet_unlocked", "reason": "Admin decision", "team_id": "58", "sheet_id": "168", "team_name": "Cyber Security", "unlocked_by": "admin"}
372	91	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-04 17:06:41.068161+05	\N	{"action": "sheet_unlocked", "reason": "Admin decision", "team_id": "58", "sheet_id": "168", "team_name": "Cyber Security", "unlocked_by": "admin"}
373	71	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-04 17:06:41.070513+05	\N	{"action": "sheet_unlocked", "reason": "Admin decision", "team_id": "58", "sheet_id": "168", "team_name": "Cyber Security", "unlocked_by": "admin"}
374	113	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-04 17:06:41.072767+05	\N	{"action": "sheet_unlocked", "reason": "Admin decision", "team_id": "58", "sheet_id": "168", "team_name": "Cyber Security", "unlocked_by": "admin"}
376	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 11:43:39.114532+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
377	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 12:11:13.011597+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13900"}
378	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 12:13:49.409922+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13883"}
379	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 12:14:27.646307+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
380	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 12:14:48.238022+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
381	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 12:28:50.438319+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
382	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 12:28:52.391413+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
383	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 13:02:11.624058+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13896"}
384	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 13:02:14.159481+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13896"}
385	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 14:44:57.507546+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
386	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 14:44:59.728416+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
387	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 14:45:02.281455+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
388	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 14:45:05.415098+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
389	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 14:45:07.530254+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
390	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.170252+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
391	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.224616+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13883"}
392	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.265548+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13884"}
393	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.297198+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13885"}
394	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.329539+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13886"}
395	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.360109+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13887"}
400	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.521205+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13892"}
402	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.589144+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13894"}
404	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.653793+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13896"}
406	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.712216+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13898"}
401	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.555982+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13893"}
403	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.623699+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13895"}
405	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.682925+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13897"}
407	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-05 17:51:33.742042+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13899"}
408	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 09:42:25.751947+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13882"}
409	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 09:42:42.324357+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13884"}
410	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 09:43:16.612877+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13885"}
411	76	\N	team_draft_saved	Team Draft Saved	hina.siddiqui from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 09:55:39.103765+05	\N	{"action": "draft_saved", "team_id": 55, "sheet_id": 194, "team_name": "Distribution", "response_id": "13699"}
412	76	\N	team_draft_saved	Team Draft Saved	hina.siddiqui from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 09:55:39.212152+05	\N	{"action": "draft_saved", "team_id": 55, "sheet_id": 194, "team_name": "Distribution", "response_id": "13699"}
413	76	\N	team_response_updated	Team Response Updated	hina.siddiqui from Distribution updated "lib60870" in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 09:57:06.175474+05	\N	{"action": "response_updated", "team_id": 55, "team_name": "Distribution", "response_id": "13699", "product_name": "lib60870", "updated_fields": ["deployed_in_ke"]}
414	76	\N	team_response_updated	Team Response Updated	hina.siddiqui from Distribution updated "lib60870" in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 09:57:06.262528+05	\N	{"action": "response_updated", "team_id": 55, "team_name": "Distribution", "response_id": "13699", "product_name": "lib60870", "updated_fields": ["deployed_in_ke", "sites", "vendor_contacted", "compensatory_controls_provided"]}
415	76	\N	team_draft_saved	Team Draft Saved	hina.siddiqui from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 09:57:06.353707+05	\N	{"action": "draft_saved", "team_id": 55, "sheet_id": 194, "team_name": "Distribution", "response_id": "13699"}
416	76	\N	team_draft_saved	Team Draft Saved	hina.siddiqui from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 09:57:24.436427+05	\N	{"action": "draft_saved", "team_id": 55, "sheet_id": 194, "team_name": "Distribution", "response_id": "13699"}
417	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 10:03:24.722852+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13885"}
418	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 10:03:33.160838+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13884"}
419	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 10:04:46.72714+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13884"}
420	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-July"	\N	f	2026-08-06 10:05:19.062008+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 194, "team_name": "Cyber Security", "response_id": "13884"}
421	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-08-06 12:17:41.776491+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 196, "team_name": "Cyber Security", "response_id": "14456"}
422	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-08-06 12:17:49.366425+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 196, "team_name": "Cyber Security", "response_id": "14456"}
423	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-08-06 12:17:57.448504+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 196, "team_name": "Cyber Security", "response_id": "14456"}
424	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-08-06 12:18:01.165199+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 196, "team_name": "Cyber Security", "response_id": "14456"}
425	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-08-06 17:45:43.398211+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 196, "team_name": "Cyber Security", "response_id": "14456"}
426	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-08-08 23:32:22.376474+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 196, "team_name": "Cyber Security", "response_id": 14456}
427	71	\N	team_draft_saved	Team Draft Saved	Sameed-Rais from Cyber Security saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-08-08 23:47:40.334332+05	\N	{"action": "draft_saved", "team_id": 58, "sheet_id": 196, "team_name": "Cyber Security", "response_id": 14460}
428	\N	\N	team_sheet_completed	Team Sheet Completed: Monthly Advisory Report - 2026-January	Team "Cyber Security" has completed all entries for sheet "Monthly Advisory Report - 2026-January". Total entries: 33	\N	f	2026-08-09 00:11:17.274731+05	\N	{"team_id": 58, "sheet_id": "196", "team_name": "Cyber Security", "sheet_name": "Monthly Advisory Report - 2026-January", "total_entries": 33, "completion_notes": "phase2 e2e verification"}
429	88	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:11:17.46035+05	\N	{"action": "sheet_unlocked", "reason": "phase2 verification", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
430	89	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:11:17.462307+05	\N	{"action": "sheet_unlocked", "reason": "phase2 verification", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
431	91	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:11:17.463871+05	\N	{"action": "sheet_unlocked", "reason": "phase2 verification", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
432	71	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:11:17.465491+05	\N	{"action": "sheet_unlocked", "reason": "phase2 verification", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
433	113	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:11:17.467028+05	\N	{"action": "sheet_unlocked", "reason": "phase2 verification", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
434	\N	\N	team_sheet_completed	Team Sheet Completed: Monthly Advisory Report - 2026-January	Team "Cyber Security" has completed all entries for sheet "Monthly Advisory Report - 2026-January". Total entries: 33	\N	f	2026-08-09 00:35:30.600174+05	\N	{"team_id": 58, "sheet_id": "196", "team_name": "Cyber Security", "sheet_name": "Monthly Advisory Report - 2026-January", "total_entries": 33, "completion_notes": "IDOR test"}
435	88	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:46:37.527528+05	\N	{"action": "sheet_unlocked", "reason": "Restoring state after Phase 3b security testing", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
436	89	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:46:37.530427+05	\N	{"action": "sheet_unlocked", "reason": "Restoring state after Phase 3b security testing", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
437	91	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:46:37.53117+05	\N	{"action": "sheet_unlocked", "reason": "Restoring state after Phase 3b security testing", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
438	71	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:46:37.531735+05	\N	{"action": "sheet_unlocked", "reason": "Restoring state after Phase 3b security testing", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
439	113	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-08-09 00:46:37.532337+05	\N	{"action": "sheet_unlocked", "reason": "Restoring state after Phase 3b security testing", "team_id": "58", "sheet_id": "196", "team_name": "Cyber Security", "unlocked_by": "admin"}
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
270	view_teams	View team information	teams	read	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
271	manage_teams	Create/update/delete teams	teams	manage	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
272	manage_users	Create/update/delete users	users	manage	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
273	edit_users	Edit user information	users	update	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
274	manage_products	Create/update/delete products	products	manage	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
275	manage_vendors	Create/update/delete vendors	vendors	manage	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
276	manage_roles	Create/update/delete roles	roles	manage	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
277	manage_permissions	Create/update/delete permissions	permissions	manage	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, name, vendor_id, created_at, updated_at, version) FROM stdin;
9	Ability Symphony Plus	49	2026-07-22 11:33:40.295+05	2026-07-22 11:33:40.295+05	\N
10	AC800M Product line (System 800xA)	49	2026-07-22 11:33:40.301+05	2026-07-22 11:33:40.301+05	\N
11	SIMATIC S7-1200/1500 PLC	50	2026-07-22 11:33:40.302+05	2026-07-22 11:33:40.302+05	\N
13	SINEC NMS	50	2026-07-22 11:33:40.305+05	2026-07-22 11:33:40.305+05	\N
15	Modicon PLC	51	2026-07-22 11:33:40.307+05	2026-07-22 11:33:40.307+05	\N
16	Allen-Bradley ControlLogix	52	2026-07-22 11:33:40.308+05	2026-07-22 11:33:40.308+05	\N
17	FactoryTalk View	52	2026-07-22 11:33:40.309+05	2026-07-22 11:33:40.309+05	\N
18	Milesight IoT Camera/Gateway	53	2026-07-22 11:33:40.311+05	2026-07-22 11:33:40.311+05	\N
19	IP Camera/DVR Firmware	54	2026-07-22 11:33:40.312+05	2026-07-22 11:33:40.312+05	\N
20	Cisco IOS XE Switches	55	2026-07-22 11:33:40.316+05	2026-07-22 11:33:40.316+05	\N
21	Cisco ASA Firewall	55	2026-07-22 11:33:40.318+05	2026-07-22 11:33:40.318+05	\N
22	FortiGate Firewall	56	2026-07-22 11:33:40.319+05	2026-07-22 11:33:40.319+05	\N
23	FortiManager	56	2026-07-22 11:33:40.32+05	2026-07-22 11:33:40.32+05	\N
24	Windows Server	57	2026-07-22 11:33:40.321+05	2026-07-22 11:33:40.321+05	\N
25	Microsoft Exchange Server	57	2026-07-22 11:33:40.321+05	2026-07-22 11:33:40.321+05	\N
26	Active Directory	57	2026-07-22 11:33:40.322+05	2026-07-22 11:33:40.322+05	\N
27	vCenter Server	58	2026-07-22 11:33:40.323+05	2026-07-22 11:33:40.323+05	\N
28	ESXi Hypervisor	58	2026-07-22 11:33:40.324+05	2026-07-22 11:33:40.324+05	\N
29	PAN-OS Firewall	59	2026-07-22 11:33:40.326+05	2026-07-22 11:33:40.326+05	\N
30	Junos OS Router/Switch	60	2026-07-22 11:33:40.327+05	2026-07-22 11:33:40.327+05	\N
31	Experion PKS	61	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
32	ControlEdge PLC	61	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
33	CENTUM VP	62	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
34	ProSafe-RS	62	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
35	MELSEC iQ-R PLC	63	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
36	GOT2000 HMI	63	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
37	DVP-ES2 PLC	64	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
38	DIAEnergie	64	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
39	CIMPLICITY SCADA	65	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
40	Mark VIe Controller	65	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
41	EDS Industrial Switch	66	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
42	NPort Serial Device Server	66	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
43	NSa Firewall	67	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
44	Global VPN Client	67	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
45	Quantum Security Gateway	68	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
46	CloudGuard	68	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05	\N
54	Disc Insulator	73	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05	\N
55	Power Transformer	74	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05	\N
56	Circuit Breaker	75	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05	\N
57	Current Transformer	74	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05	\N
14	EcoStruxure Power SCADA	51	2026-07-22 11:33:40.306+05	2026-07-22 11:33:40.306+05	\N
58	Voltage Transformers	76	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05	\N
64	lib60870	83	2026-08-03 16:46:58.534997+05	2026-08-03 16:46:58.534997+05	\N
12	SICAM PAS/PQS	50	2026-07-22 11:33:40.304+05	2026-07-22 11:33:40.304+05	\N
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
446	36	249	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
447	36	257	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
448	36	262	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
449	36	266	2026-07-20 00:19:06.671845+05	2026-07-20 00:19:06.671845+05
450	34	270	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
452	36	270	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
453	34	271	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
454	34	272	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
455	34	273	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
456	34	274	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
457	34	275	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
458	34	276	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
459	34	277	2026-08-04 17:06:12.007591+05	2026-08-04 17:06:12.007591+05
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id, name, description, is_active, created_at, updated_at) FROM stdin;
34	admin	System administrator with full access	t	2026-07-20 00:19:06.657173+05	2026-07-20 00:19:06.657173+05
36	team_member	Regular team member with basic permissions	t	2026-07-20 00:19:06.657173+05	2026-07-20 00:19:06.657173+05
\.


--
-- Data for Name: sheet_entries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sheet_entries (id, sheet_id, product_name, status, deployed_in_ke, team, date, created_at, updated_at, product_id, vendor_id, oem_vendor, source, risk_level, cve, distribution_site, vendor_contacted, vendor_contact_date, patching_est_release_date, implementation_date, compensatory_controls_provided, compensatory_controls_details, estimated_time, comments, current_status, patching, site, estimated_completion_date, assigned_team, assigned_to, selected_at, is_completed, completed_at, product_price, technical_specs, advisory_id, advisory_title, advisory_link, advisory_date, advisory_type, sites, assigned_at, progress_status, progress_notes, patching_status, patched_date, patch_version, patch_notes, last_updated) FROM stdin;
13828	194	lib60870	\N	N	\N	\N	2026-08-04 17:21:29.283+05	2026-08-04 17:21:29.283+05	64	83	MZ Automation GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-11	Medium	CVE-2026-61893, CVE-2026-63033	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13829	194	libiec61850	\N	N	\N	\N	2026-08-04 17:21:29.292+05	2026-08-04 17:21:29.292+05	\N	\N	MZ Automation GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-10	High	CVE-2026-66720, CVE-2026-66369, CVE-2026-63550, CVE-2026-65421, CVE-2026-66364, CVE-2026-66349, CVE-2026-56758, CVE-2026-66360	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13327	177	OC Messaging	\N	N	\N	\N	2026-08-03 11:25:26.039+05	2026-08-03 11:25:26.039+05	\N	\N	OpenCode Systems	https://www.cisa.gov/news-events/ics-advisories/icsa-26-085-02	High	CVE-2025-70614	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13328	177	Hardware	\N	N	\N	\N	2026-08-03 11:25:26.044+05	2026-08-03 11:25:26.044+05	\N	\N	WAGO	https://www.cisa.gov/news-events/ics-advisories/icsa-26-085-01	Critical	CVE-2026-3587	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13329	177	ProLeiT	\N	N	\N	\N	2026-08-03 11:25:26.049+05	2026-08-03 11:25:26.049+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-083-03	Critical	CVE-2025-49844, CVE-2025-46817, CVE-2025-46818, CVE-2025-46819	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13330	177	EcoStruxure Foxboro DCS	\N	N	\N	\N	2026-08-03 11:25:26.055+05	2026-08-03 11:25:26.055+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-083-02	Medium	CVE-2026-1286	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13331	177	Mosaic Show Controller Firmware	\N	N	\N	\N	2026-08-03 11:25:26.061+05	2026-08-03 11:25:26.061+05	\N	\N	Pharos Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-26-083-01	Critical	CVE-2026-2417	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13332	177	Grassroots DICOM (GDCM)	\N	N	\N	\N	2026-08-03 11:25:26.066+05	2026-08-03 11:25:26.066+05	\N	\N	Grassroots	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-26-083-01	High	CVE-2026-3650	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13333	177	WebCTRL Premium Server	\N	N	\N	\N	2026-08-03 11:25:26.072+05	2026-08-03 11:25:26.072+05	\N	\N	Automated Logic	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-08	Critical	CVE-2026-25086, CVE-2026-32666, CVE-2026-24060	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13334	177	eParking.fi	\N	N	\N	\N	2026-08-03 11:25:26.077+05	2026-08-03 11:25:26.077+05	\N	\N	IGL-Technologies	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-07	Critical	CVE-2026-29796, CVE-2026-31903, CVE-2026-32663, CVE-2026-31926	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13335	177	Chargeportal	\N	N	\N	\N	2026-08-03 11:25:26.082+05	2026-08-03 11:25:26.082+05	\N	\N	CTEK	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-06	Critical	CVE-2026-25192, CVE-2026-31904, CVE-2026-27649, CVE-2026-28204	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13336	177	M800VW (BND-2051W000)	\N	N	\N	\N	2026-08-03 11:25:26.087+05	2026-08-03 11:25:26.087+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-05	Medium	CVE-2025-2399	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13337	177	EcoStruxure Power Monitoring Expert (PME) 2022	\N	N	\N	\N	2026-08-03 11:25:26.093+05	2026-08-03 11:25:26.093+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-04	High	CVE-2025-11739	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13338	177	EcoStruxure™ Automation Expert	\N	N	\N	\N	2026-08-03 11:25:26.099+05	2026-08-03 11:25:26.099+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-03	High	CVE-2026-2273	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13339	177	Modicon Controllers M241	\N	N	\N	\N	2026-08-03 11:25:26.106+05	2026-08-03 11:25:26.106+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-02	Medium	CVE-2025-13902	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13340	177	Modicon M241	\N	N	\N	\N	2026-08-03 11:25:26.112+05	2026-08-03 11:25:26.112+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-01	Medium	CVE-2025-13901	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13341	177	SICAM SIAPP SDK	\N	N	\N	\N	2026-08-03 11:25:26.118+05	2026-08-03 11:25:26.118+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-076-04	High	CVE-2026-25569, CVE-2026-25570, CVE-2026-25571, CVE-2026-25572, CVE-2026-25573, CVE-2026-25605	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13342	177	EcoStruxure IT Data Center Expert	\N	N	\N	\N	2026-08-03 11:25:26.124+05	2026-08-03 11:25:26.124+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-076-03	High	CVE-2025-13957	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13343	177	SCADAPack™	\N	N	\N	\N	2026-08-03 11:25:26.131+05	2026-08-03 11:25:26.131+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-076-02	Critical	CVE-2026-0667	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13344	177	Software	\N	N	\N	\N	2026-08-03 11:25:26.137+05	2026-08-03 11:25:26.137+05	\N	\N	FESTO	https://www.cisa.gov/news-events/ics-advisories/icsa-26-076-01	Critical	CVE-2025-2595, CVE-2010-5250, CVE-2017-3735, CVE-2018-0739, CVE-2018-10612, CVE-2018-20025, CVE-2018-20026, CVE-2019-13532, CVE-2019-13538, CVE-2019-13542, CVE-2019-13548, CVE-2019-18858, CVE-2019-19789, CVE-2019-5105, CVE-2019-9008, CVE-2019-9009, CVE-2019-9010, CVE-2019-9011, CVE-2019-9012, CVE-2019-9013, CVE-2020-10245, CVE-2020-12067, CVE-2020-12068, CVE-2020-12069, CVE-2020-14509, CVE-2020-14513, CVE-2020-14515, CVE-2020-14517, CVE-2020-14519, CVE-2020-15806, CVE-2020-16233, CVE-2020-7052, CVE-2021-21863, CVE-2021-21864, CVE-2021-21865, CVE-2021-21866, CVE-2021-21867, CVE-2021-21868, CVE-2021-21869, CVE-2021-29239, CVE-2021-29240, CVE-2021-29241, CVE-2021-29242, CVE-2021-30186, CVE-2021-30187, CVE-2021-30188, CVE-2021-30190, CVE-2021-30195, CVE-2021-33485, CVE-2021-33486, CVE-2021-34593, CVE-2021-34595, CVE-2021-34596, CVE-2021-36763, CVE-2021-36764, CVE-2021-36765, CVE-2022-1965, CVE-2022-1989, CVE-2022-22508, CVE-2022-22513, CVE-2022-22514, CVE-2022-22515, CVE-2022-22516, CVE-2022-22517, CVE-2022-22519, CVE-2022-30791, CVE-2022-30792, CVE-2022-31805, CVE-2022-31806, CVE-2022-32136, CVE-2022-32137, CVE-2022-32138, CVE-2022-32139, CVE-2022-32140, CVE-2022-32141, CVE-2022-32142, CVE-2022-32143, CVE-2022-4046, CVE-2022-4048, CVE-2022-4224, CVE-2022-47378, CVE-2022-47379, CVE-2022-47380, CVE-2022-47381, CVE-2022-47383, CVE-2022-47384, CVE-2022-47385, CVE-2022-47386, CVE-2022-47387, CVE-2022-47388, CVE-2022-47389, CVE-2022-47390, CVE-2022-47391, CVE-2022-47392, CVE-2022-47393, CVE-2023-3662, CVE-2023-3663, CVE-2023-3669, CVE-2023-3670, CVE-2023-37545, CVE-2023-37546, CVE-2023-37547, CVE-2023-37548, CVE-2023-37549, CVE-2023-37550, CVE-2023-37551, CVE-2023-37552, CVE-2023-37553, CVE-2023-37554, CVE-2023-37555, CVE-2023-37556, CVE-2023-37557, CVE-2023-37558, CVE-2023-37559, CVE-2023-3935, CVE-2023-49675, CVE-2023-49676, CVE-2023-6357, CVE-2024-5000, CVE-2024-8175, CVE-2025-0694, CVE-2025-1468, CVE-2025-41658, CVE-2025-41659, CVE-2020-11023, CVE-2022-47382	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13345	177	Ignition Software	\N	N	\N	\N	2026-08-03 11:25:26.141+05	2026-08-03 11:25:26.141+05	\N	\N	Inductive Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-06	Medium	CVE-2025-13913	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13346	177	Heliox Flex 180 kW EV Charging Station	\N	N	\N	\N	2026-08-03 11:25:26.146+05	2026-08-03 11:25:26.146+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-05	Low	CVE-2025-27769	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13347	177	SIMATIC Drive Controller CPU 1504D TF (6ES7615-4DF10-0AB0)	\N	N	\N	\N	2026-08-03 11:25:26.153+05	2026-08-03 11:25:26.153+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-04	Critical	CVE-2025-40943	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13348	177	SIDIS Prime	\N	N	\N	\N	2026-08-03 11:25:26.159+05	2026-08-03 11:25:26.159+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-03	High	CVE-2024-29857, CVE-2024-30171, CVE-2024-30172, CVE-2024-41996, CVE-2025-6965, CVE-2025-7783, CVE-2025-9230, CVE-2025-9232, CVE-2025-9670, CVE-2025-12816, CVE-2025-15284, CVE-2025-58751, CVE-2025-58752, CVE-2025-58754, CVE-2025-62522, CVE-2025-64718, CVE-2025-64756, CVE-2025-66030, CVE-2025-66031, CVE-2025-66035, CVE-2025-66412, CVE-2025-69277, CVE-2026-22610	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13349	177	RUGGEDCOM APE1808	\N	N	\N	\N	2026-08-03 11:25:26.166+05	2026-08-03 11:25:26.166+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-02	Critical	CVE-2025-53847, CVE-2025-55018, CVE-2025-61624, CVE-2025-62439, CVE-2025-64157, CVE-2026-24858	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13830	194	BC550	\N	N	\N	\N	2026-08-04 17:21:29.296+05	2026-08-04 17:21:29.296+05	\N	\N	Watchfire	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-09	Medium	CVE-2026-5846	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13831	194	open62541 on Windows and Linux	\N	N	\N	\N	2026-08-04 17:21:29.301+05	2026-08-04 17:21:29.301+05	\N	\N	o6 Automation GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-08	High	CVE-2026-63362, CVE-2026-65423, CVE-2026-63035, CVE-2026-63559	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13832	194	Mitsubishi Electric MELSEC MX Controller MX-R model MXR300-16	\N	N	\N	\N	2026-08-04 17:21:29.305+05	2026-08-04 17:21:29.305+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-07	High	CVE-2026-13584	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13448	182	Sarix Professional IMP 3 Series	\N	N	\N	\N	2026-08-03 11:42:12.847+05	2026-08-03 11:42:12.847+05	\N	\N	Pelco, Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-02	High	CVE-2026-1241	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13325	177	Remote Spectrum Monitor MS27100A	\N	N	\N	\N	2026-08-03 11:25:26.028+05	2026-08-03 11:25:26.028+05	\N	\N	Anritsu	https://www.cisa.gov/news-events/ics-advisories/icsa-26-090-01	Critical	CVE-2026-3356	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	2026-08-04 17:07:05.03+05
13324	177	Autopilot	\N	N	\N	\N	2026-08-03 11:25:26.022+05	2026-08-04 16:21:14.482+05	\N	\N	PX4	https://www.cisa.gov/news-events/ics-advisories/icsa-26-090-02	Critical	CVE-2026-1579	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13326	177	Windchill PDMLink	\N	N	\N	\N	2026-08-03 11:25:26.033+05	2026-08-03 11:25:26.033+05	\N	\N	PTC	https://www.cisa.gov/news-events/ics-advisories/icsa-26-085-03	Critical	CVE-2026-4681	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	2026-08-04 17:08:12.154+05
13350	177	Tracer SC	\N	N	\N	\N	2026-08-03 11:25:26.172+05	2026-08-03 11:25:26.172+05	\N	\N	Trane	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-01	High	CVE-2026-28252, CVE-2026-28253, CVE-2026-28254, CVE-2026-28255, CVE-2026-28256	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13351	177	MultiHaul MH-B100-CCS	\N	N	\N	\N	2026-08-03 11:25:26.178+05	2026-08-03 11:25:26.178+05	\N	\N	Ceragon	https://www.cisa.gov/news-events/ics-advisories/icsa-26-069-04	Medium	CVE-2025-57176	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13352	177	IQ4E Firmware	\N	N	\N	\N	2026-08-03 11:25:26.183+05	2026-08-03 11:25:26.183+05	\N	\N	Honeywell	https://www.cisa.gov/news-events/ics-advisories/icsa-26-069-03	Critical	CVE-2026-3611	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13353	177	EDS3000PS	\N	N	\N	\N	2026-08-03 11:25:26.189+05	2026-08-03 11:25:26.189+05	\N	\N	Lantronix	https://www.cisa.gov/news-events/ics-advisories/icsa-26-069-02	Critical	CVE-2025-67034, CVE-2025-67035, CVE-2025-67036, CVE-2025-67037, CVE-2025-67038, CVE-2025-67039, CVE-2025-70082, CVE-2025-67041	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13354	177	ID71	\N	N	\N	\N	2026-08-03 11:25:26.194+05	2026-08-03 11:25:26.194+05	\N	\N	Apeman	https://www.cisa.gov/news-events/ics-advisories/icsa-26-069-01	Critical	CVE-2025-11126, CVE-2025-11851, CVE-2025-11852	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13355	177	CNCSoft-G2	\N	N	\N	\N	2026-08-03 11:25:26.199+05	2026-08-03 11:25:26.199+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-064-01	High	CVE-2026-3094	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13356	177	api.everon.io	\N	N	\N	\N	2026-08-03 11:25:26.205+05	2026-08-03 11:25:26.205+05	\N	\N	Everon	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-08	Critical	CVE-2026-26288, CVE-2026-24696, CVE-2026-20748, CVE-2026-27027	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13357	177	epower.ie	\N	N	\N	\N	2026-08-03 11:25:26.21+05	2026-08-03 11:25:26.21+05	\N	\N	ePower	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-07	Critical	CVE-2026-22552, CVE-2026-27778, CVE-2026-24912, CVE-2026-27770	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13358	177	e-mobi.hu	\N	N	\N	\N	2026-08-03 11:25:26.216+05	2026-08-03 11:25:26.216+05	\N	\N	Mobiliti	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-06	Critical	CVE-2026-26051, CVE-2026-20882, CVE-2026-27764, CVE-2026-27777	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13359	177	LID-3300IP	\N	N	\N	\N	2026-08-03 11:25:26.221+05	2026-08-03 11:25:26.221+05	\N	\N	Labkotec	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-05	Critical	CVE-2026-1775	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13360	177	Portwell Engineering Toolkits	\N	N	\N	\N	2026-08-03 11:25:26.226+05	2026-08-03 11:25:26.226+05	\N	\N	Portwell	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-04	High	CVE-2026-3437	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13361	177	RTU500 series CMU Firmware	\N	N	\N	\N	2026-08-03 11:25:26.231+05	2026-08-03 11:25:26.231+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-03	High	CVE-2026-1772, CVE-2026-1773, CVE-2024-8176, CVE-2025-59375	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13362	177	Relion REB500	\N	N	\N	\N	2026-08-03 11:25:26.237+05	2026-08-03 11:25:26.237+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-02	Medium	CVE-2026-2459, CVE-2026-2460	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13363	177	MELSEC iQ-F Series FX5-ENET/IP Ethernet Module FX5-ENET/IP	\N	N	\N	\N	2026-08-03 11:25:26.242+05	2026-08-03 11:25:26.242+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-62-01	High	CVE-2026-1874, CVE-2026-1875, CVE-2026-1876	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13833	194	Core Flight System (cFS) Health & Safety (HS) Application	\N	N	\N	\N	2026-08-04 17:21:29.31+05	2026-08-04 17:21:29.31+05	\N	\N	NASA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-06	High	CVE-2026-18064	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13834	194	ControlLogix 5580	\N	N	\N	\N	2026-08-04 17:21:29.314+05	2026-08-04 17:21:29.314+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-05	Medium	CVE-2026-9636	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13835	194	IGSS	\N	N	\N	\N	2026-08-04 17:21:29.319+05	2026-08-04 17:21:29.319+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-04	High	CVE-2026-12927	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13836	194	RCU II+	\N	N	\N	\N	2026-08-04 17:21:29.323+05	2026-08-04 17:21:29.323+05	\N	\N	Toptech Systems	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-03	High	CVE-2026-12562	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13837	194	OpenBlue Employee (FMS Employee)	\N	N	\N	\N	2026-08-04 17:21:29.327+05	2026-08-04 17:21:29.327+05	\N	\N	Johnson Controls Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-02	Low	CVE-2026-21662, CVE-2026-34495, CVE-2026-34497	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13838	194	RouterOS	\N	N	\N	\N	2026-08-04 17:21:29.332+05	2026-08-04 17:21:29.332+05	\N	\N	MikroTik	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-01	Medium	CVE-2026-14227	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13839	194	KNX Update Tool (ABB)	\N	N	\N	\N	2026-08-04 17:21:29.335+05	2026-08-04 17:21:29.335+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-07	Medium	CVE-2026-12705	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13840	194	Smart Lock Mobile Application (Android)	\N	N	\N	\N	2026-08-04 17:21:29.34+05	2026-08-04 17:21:29.34+05	\N	\N	igloohome	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-06	Medium	CVE-2026-16581	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13841	194	RouterOS	\N	N	\N	\N	2026-08-04 17:21:29.344+05	2026-08-04 17:21:29.344+05	\N	\N	MikroTik	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-05	High	CVE-2026-16347	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13842	194	SIMATIC S7-1500 CPU 1518-4 PN/DP MFP (6ES7518-4AX00-1AB0)	\N	N	\N	\N	2026-08-04 17:21:29.348+05	2026-08-04 17:21:29.348+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-04	Critical	CVE-2021-41617, CVE-2023-28531, CVE-2023-51384, CVE-2023-52927, CVE-2024-26783, CVE-2024-27056, CVE-2024-28956, CVE-2024-36903, CVE-2024-36927, CVE-2024-42079, CVE-2024-46786, CVE-2024-47736, CVE-2024-47809, CVE-2024-49968, CVE-2024-49994, CVE-2024-49998, CVE-2024-50014, CVE-2024-50063, CVE-2024-50164, CVE-2024-50298, CVE-2024-53124, CVE-2024-53170, CVE-2024-54458, CVE-2024-56631, CVE-2024-56703, CVE-2024-56719, CVE-2024-57917, CVE-2024-57924, CVE-2024-57973, CVE-2024-57977, CVE-2024-57979, CVE-2024-58011, CVE-2024-58016, CVE-2024-58020, CVE-2024-58056, CVE-2024-58058, CVE-2024-58061, CVE-2024-58086, CVE-2025-21645, CVE-2025-21648, CVE-2025-21655, CVE-2025-21676, CVE-2025-21682, CVE-2025-21702, CVE-2025-21705, CVE-2025-21706, CVE-2025-21707, CVE-2025-21718, CVE-2025-21731, CVE-2025-21745, CVE-2025-21758, CVE-2025-21760, CVE-2025-21764, CVE-2025-21765, CVE-2025-21780, CVE-2025-21795, CVE-2025-21796, CVE-2025-21802, CVE-2025-21814, CVE-2025-21846, CVE-2025-21853, CVE-2025-21861, CVE-2025-21864, CVE-2025-21867, CVE-2025-21875, CVE-2025-21887, CVE-2025-21913, CVE-2025-21919, CVE-2025-21925, CVE-2025-21926, CVE-2025-21938, CVE-2025-21959, CVE-2025-21999, CVE-2025-22005, CVE-2025-22015, CVE-2025-22055, CVE-2025-22056, CVE-2025-22060, CVE-2025-22083, CVE-2025-22090, CVE-2025-22095, CVE-2025-22107, CVE-2025-22111, CVE-2025-22121, CVE-2025-23136, CVE-2025-23143, CVE-2025-37785, CVE-2025-37909, CVE-2025-37917, CVE-2025-37945, CVE-2025-37959, CVE-2025-37964, CVE-2025-37972, CVE-2025-37980, CVE-2025-38125, CVE-2025-38162, CVE-2025-38192, CVE-2025-38201, CVE-2025-38232, CVE-2025-38322, CVE-2025-38591, CVE-2025-38614, CVE-2025-38681, CVE-2025-38704, CVE-2025-38721, CVE-2025-38725, CVE-2025-38727, CVE-2025-38732, CVE-2025-38736, CVE-2025-39681, CVE-2025-39691, CVE-2025-39721, CVE-2025-39748, CVE-2025-39756, CVE-2025-39764, CVE-2025-39770, CVE-2025-39773, CVE-2025-39782, CVE-2025-39795, CVE-2025-39826, CVE-2025-39827, CVE-2025-39845, CVE-2025-39866, CVE-2025-39871, CVE-2025-39931, CVE-2025-39953, CVE-2025-39955, CVE-2025-39964, CVE-2025-39977, CVE-2025-39978, CVE-2025-39980, CVE-2025-40022, CVE-2025-40070, CVE-2025-40078, CVE-2025-40080, CVE-2025-40105, CVE-2025-40135, CVE-2025-40149, CVE-2025-40219, CVE-2025-40261, CVE-2025-40300, CVE-2025-61984, CVE-2025-61985, CVE-2025-68206, CVE-2025-68261, CVE-2025-68264, CVE-2025-68265, CVE-2025-68266, CVE-2025-68291, CVE-2025-68337, CVE-2025-68349, CVE-2025-68363, CVE-2025-68371, CVE-2025-68724, CVE-2025-68725, CVE-2025-68742, CVE-2025-68764, CVE-2025-68773, CVE-2025-68776, CVE-2025-68782, CVE-2025-68787, CVE-2025-68788, CVE-2025-68798, CVE-2025-68803, CVE-2025-68814, CVE-2025-68816, CVE-2025-68818, CVE-2025-68820, CVE-2025-71064, CVE-2025-71075, CVE-2025-71079, CVE-2025-71085, CVE-2025-71086, CVE-2025-71088, CVE-2025-71095, CVE-2025-71097, CVE-2025-71098, CVE-2025-71104, CVE-2025-71112, CVE-2025-71113, CVE-2025-71114, CVE-2025-71120, CVE-2025-71123, CVE-2025-71131, CVE-2025-71161, CVE-2025-71162, CVE-2025-71163, CVE-2025-71185, CVE-2025-71186, CVE-2025-71189, CVE-2025-71190, CVE-2025-71191, CVE-2025-71197, CVE-2025-71221, CVE-2025-71265, CVE-2025-71266, CVE-2025-71267, CVE-2026-3497, CVE-2026-22977, CVE-2026-22979, CVE-2026-22980, CVE-2026-22982, CVE-2026-22992, CVE-2026-22994, CVE-2026-23003, CVE-2026-23005, CVE-2026-23010, CVE-2026-23011, CVE-2026-23019, CVE-2026-23026, CVE-2026-23038, CVE-2026-23054, CVE-2026-23060, CVE-2026-23083, CVE-2026-23084, CVE-2026-23086, CVE-2026-23087, CVE-2026-23095, CVE-2026-23100, CVE-2026-23103, CVE-2026-23110, CVE-2026-23111, CVE-2026-23113, CVE-2026-23154, CVE-2026-23204, CVE-2026-23231, CVE-2026-23242, CVE-2026-23243, CVE-2026-23245, CVE-2026-23270, CVE-2026-23271, CVE-2026-23273, CVE-2026-23274, CVE-2026-23277, CVE-2026-23284, CVE-2026-23287, CVE-2026-23290, CVE-2026-23293, CVE-2026-23300, CVE-2026-23304, CVE-2026-23319, CVE-2026-23321, CVE-2026-23335, CVE-2026-23340, CVE-2026-23343, CVE-2026-23351, CVE-2026-23359, CVE-2026-23365, CVE-2026-23368, CVE-2026-23370, CVE-2026-23378, CVE-2026-23379, CVE-2026-23381, CVE-2026-23391, CVE-2026-23392, CVE-2026-23397, CVE-2026-23398, CVE-2026-23414, CVE-2026-23422, CVE-2026-23434, CVE-2026-23438, CVE-2026-23439, CVE-2026-23446, CVE-2026-23449, CVE-2026-23450, CVE-2026-23452, CVE-2026-23454, CVE-2026-23455, CVE-2026-23456, CVE-2026-23457, CVE-2026-23458, CVE-2026-23463, CVE-2026-23474, CVE-2026-23475, CVE-2026-27135, CVE-2026-31389, CVE-2026-31391, CVE-2026-31396, CVE-2026-31402, CVE-2026-31403, CVE-2026-31411, CVE-2026-31414, CVE-2026-31415, CVE-2026-31416, CVE-2026-31417, CVE-2026-31418, CVE-2026-31421, CVE-2026-31422, CVE-2026-31423, CVE-2026-31424, CVE-2026-31427, CVE-2026-31428, CVE-2026-31431, CVE-2026-31441, CVE-2026-31446, CVE-2026-31447, CVE-2026-31448, CVE-2026-31450, CVE-2026-31452, CVE-2026-31466, CVE-2026-31469, CVE-2026-31485, CVE-2026-31494, CVE-2026-31495, CVE-2026-31496, CVE-2026-31503, CVE-2026-31504, CVE-2026-31507, CVE-2026-31508, CVE-2026-31515, CVE-2026-31518, CVE-2026-31521, CVE-2026-31533, CVE-2026-31546, CVE-2026-31555, CVE-2026-31563, CVE-2026-31565, CVE-2026-31628, CVE-2026-31634, CVE-2026-31649, CVE-2026-31651, CVE-2026-31658, CVE-2026-31664, CVE-2026-31665, CVE-2026-31669, CVE-2026-31670, CVE-2026-31671, CVE-2026-31674, CVE-2026-31680, CVE-2026-31682, CVE-2026-31737, CVE-2026-31752, CVE-2026-31761, CVE-2026-31768, CVE-2026-40355, CVE-2026-41989, CVE-2026-43011, CVE-2026-43024, CVE-2026-43025, CVE-2026-43026, CVE-2026-43027, CVE-2026-43028, CVE-2026-43030, CVE-2026-43033, CVE-2026-43035, CVE-2026-43038, CVE-2026-43040, CVE-2026-43057, CVE-2026-43284, CVE-2026-46174, CVE-2026-46300, CVE-2026-46333	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13843	194	SIMATIC S7-PLCSIM Advanced	\N	N	\N	\N	2026-08-04 17:21:29.355+05	2026-08-04 17:21:29.355+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-03	High	CVE-2026-54429	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13844	194	Mendix Runtime	\N	N	\N	\N	2026-08-04 17:21:29.36+05	2026-08-04 17:21:29.36+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-02	Critical	CVE-2026-7891	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13845	194	Desigo CC family V7	\N	N	\N	\N	2026-08-04 17:21:29.366+05	2026-08-04 17:21:29.366+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-01	Critical	CVE-2025-15467	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13846	194	lib60870	\N	N	\N	\N	2026-08-04 17:21:29.371+05	2026-08-04 17:21:29.371+05	64	83	MZ Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-07	High	CVE-2026-16002	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13847	194	libIEC61850	\N	N	\N	\N	2026-08-04 17:21:29.375+05	2026-08-04 17:21:29.375+05	\N	\N	MZ Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-06	High	CVE-2026-50039, CVE-2026-49035, CVE-2026-50103, CVE-2026-50032	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13848	194	ThinManager	\N	N	\N	\N	2026-08-04 17:21:29.382+05	2026-08-04 17:21:29.382+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-05	High	CVE-2026-11917	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13849	194	IntraVUE	\N	N	\N	\N	2026-08-04 17:21:29.387+05	2026-08-04 17:21:29.387+05	\N	\N	Pronetiqs	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-04	Critical	CVE-2026-40430, CVE-2026-42933, CVE-2026-44955, CVE-2026-50044, CVE-2026-28698	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13850	194	cMT3092X firmware	\N	N	\N	\N	2026-08-04 17:21:29.391+05	2026-08-04 17:21:29.391+05	\N	\N	Weintek	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-03	High	CVE-2026-60134, CVE-2026-61892, CVE-2026-61886, CVE-2026-60135	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13851	194	XAAP Android	\N	N	\N	\N	2026-08-04 17:21:29.396+05	2026-08-04 17:21:29.396+05	\N	\N	Johnson Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-02	Low	CVE-2026-34490	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13852	194	C-CURE 9000 and victor	\N	N	\N	\N	2026-08-04 17:21:29.401+05	2026-08-04 17:21:29.401+05	\N	\N	Johnson Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-01	Critical	CVE-2026-21655, CVE-2026-21653, CVE-2026-34496	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13853	194	Studio 5000 Logix Designer	\N	N	\N	\N	2026-08-04 17:21:29.405+05	2026-08-04 17:21:29.405+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-10	High	CVE-2026-9108, CVE-2026-9127, CVE-2026-9128	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13854	194	1734 POINT I/O	\N	N	\N	\N	2026-08-04 17:21:29.411+05	2026-08-04 17:21:29.411+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-09	High	CVE-2026-10573	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13855	194	1718/ 1719 Ex I/O	\N	N	\N	\N	2026-08-04 17:21:29.416+05	2026-08-04 17:21:29.416+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-08	High	CVE-2026-9140	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13856	194	FactoryTalk Directory (FTSP)	\N	N	\N	\N	2026-08-04 17:21:29.42+05	2026-08-04 17:21:29.42+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-07	High	CVE-2026-10714	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13857	194	CADRA	\N	N	\N	\N	2026-08-04 17:21:29.426+05	2026-08-04 17:21:29.426+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-06	Critical	CVE-2005-2096, CVE-2016-9840, CVE-2016-9841, CVE-2016-9842, CVE-2017-14919, CVE-2018-25032, CVE-2022-37434, CVE-2023-45853, CVE-2025-10585, CVE-2025-13223, CVE-2026-22184	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13858	194	COMOS V10.4.5	\N	N	\N	\N	2026-08-04 17:21:29.431+05	2026-08-04 17:21:29.431+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-05	Medium	CVE-2025-40945	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13859	194	SIDIS Secured SmartPlug	\N	N	\N	\N	2026-08-04 17:21:29.437+05	2026-08-04 17:21:29.437+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-04	Critical	CVE-2022-23303, CVE-2022-23304, CVE-2022-37660, CVE-2022-48174, CVE-2025-5222, CVE-2025-5914, CVE-2025-9230, CVE-2025-9231, CVE-2025-9232, CVE-2025-26465, CVE-2025-32462, CVE-2026-5121	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13860	194	Opcenter X	\N	N	\N	\N	2026-08-04 17:21:29.441+05	2026-08-04 17:21:29.441+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-03	Critical	CVE-2026-56451	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13138	168	Ability Symphony Plus	\N	N	\N	\N	2026-07-27 00:21:49.886+05	2026-07-27 00:21:49.886+05	9	49	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-06	High	CVE-2023-5869, CVE-2023-39417, CVE-2024-7348, CVE-2024-0985	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13139	168	Ability Symphony Plus	\N	N	\N	\N	2026-07-27 00:21:49.893+05	2026-07-27 00:21:49.893+05	9	49	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-05	High	\N	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13140	168	Ability OPTIMAX	\N	N	\N	\N	2026-07-27 00:21:49.894+05	2026-07-27 00:21:49.894+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-04	High	CVE-2025-14510	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13141	168	Ability Edgenius	\N	N	\N	\N	2026-07-27 00:21:49.897+05	2026-07-27 00:21:49.897+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-03	Critical	CVE-2025-10571	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13142	168	Protection and Control IED manager	\N	N	\N	\N	2026-07-27 00:21:49.899+05	2026-07-27 00:21:49.899+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-02	Medium	CVE-2018-1002208	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13143	168	AC800M Product line (System 800xA)	\N	N	\N	\N	2026-07-27 00:21:49.902+05	2026-07-27 00:21:49.902+05	10	49	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-120-01	Medium	CVE-2025-3756	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13144	168	GRASSMARLIN	\N	N	\N	\N	2026-07-27 00:21:49.903+05	2026-07-27 00:21:49.903+05	\N	\N	NSA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-118-01	Medium	CVE-2026-6807	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13145	168	Emergency Gateway	\N	N	\N	\N	2026-07-27 00:21:49.907+05	2026-07-27 00:21:49.907+05	\N	\N	Intrado	https://www.cisa.gov/news-events/ics-advisories/icsa-26-113-06	Critical	CVE-2026-6074	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13146	168	IP Camera XM530V200_X6-WEQ_8M firmware	\N	N	\N	\N	2026-07-27 00:21:49.91+05	2026-07-27 00:21:49.91+05	\N	\N	Hangzhou Xiongmai Technology Co., Ltd	https://www.cisa.gov/news-events/ics-advisories/icsa-26-113-05	Critical	CVE-2025-65856	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13147	168	Online Booking System	\N	N	\N	\N	2026-07-27 00:21:49.912+05	2026-07-27 00:21:49.912+05	\N	\N	SpiceJet	https://www.cisa.gov/news-events/ics-advisories/icsa-26-113-04	High	CVE-2026-6375, CVE-2026-6376	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13148	168	MS-Cxx63-PD	\N	N	\N	\N	2026-07-27 00:21:49.914+05	2026-07-27 00:21:49.914+05	\N	\N	Milesight	https://www.cisa.gov/news-events/ics-advisories/icsa-26-113-03	Critical	CVE-2026-28747, CVE-2026-27785, CVE-2026-32644, CVE-2026-32649, CVE-2026-20766	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13149	168	VASCO-B GNSS Receiver	\N	N	\N	\N	2026-07-27 00:21:49.916+05	2026-07-27 00:21:49.916+05	\N	\N	Carlson Software	https://www.cisa.gov/news-events/ics-advisories/icsa-26-113-02	Critical	CVE-2026-3893	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13150	168	T5 Electric Bicycle	\N	N	\N	\N	2026-07-27 00:21:49.918+05	2026-07-27 00:21:49.918+05	\N	\N	Yadea	https://www.cisa.gov/news-events/ics-advisories/icsa-26-113-01	High	CVE-2025-70994	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13151	168	X3050	\N	N	\N	\N	2026-07-27 00:21:49.921+05	2026-07-27 00:21:49.921+05	\N	\N	SenseLive	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-12	Critical	CVE-2026-40630, CVE-2026-25720, CVE-2026-35503, CVE-2026-39462, CVE-2026-27843, CVE-2026-40431, CVE-2026-40623, CVE-2026-27841, CVE-2026-40620, CVE-2026-35064, CVE-2026-25775	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13152	168	Industrial Edge Management Pro V1	\N	N	\N	\N	2026-07-27 00:21:49.925+05	2026-07-27 00:21:49.925+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-11	High	CVE-2026-33892	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13153	168	SD-330AC	\N	N	\N	\N	2026-07-27 00:21:49.927+05	2026-07-27 00:21:49.927+05	\N	\N	Silex Technology	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-10	Critical	CVE-2026-32955, CVE-2026-32956, CVE-2026-32957, CVE-2026-32958, CVE-2015-5621, CVE-2026-32959, CVE-2026-32960, CVE-2026-32961, CVE-2026-32962, CVE-2024-24487, CVE-2026-32963, CVE-2026-32964, CVE-2026-32965	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13154	168	SINEC NMS	\N	N	\N	\N	2026-07-27 00:21:49.929+05	2026-07-27 00:21:49.929+05	13	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-09	High	CVE-2026-25654	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13155	168	RUGGEDCOM CROSSBOW Station Access Controller (SAC)	\N	N	\N	\N	2026-07-27 00:21:49.931+05	2026-07-27 00:21:49.931+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-08	High	CVE-2025-6965	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13156	168	SCALANCE W721-1 RJ45 (6GK5721-1FC00-0AA0)	\N	N	\N	\N	2026-07-27 00:21:49.933+05	2026-07-27 00:21:49.933+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-07	Critical	CVE-2020-24588, CVE-2020-26139, CVE-2020-26140, CVE-2020-26141, CVE-2020-26143, CVE-2020-26144, CVE-2020-26146, CVE-2020-26147, CVE-2021-3712, CVE-2022-0778, CVE-2022-31765, CVE-2022-36323, CVE-2022-36324, CVE-2022-36325, CVE-2023-44373	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13157	168	Zero Motorcycles firmware	\N	N	\N	\N	2026-07-27 00:21:49.939+05	2026-07-27 00:21:49.939+05	\N	\N	Zero Motorcycles	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-06	Medium	CVE-2026-1354	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13158	168	Salia Board Firmware	\N	N	\N	\N	2026-07-27 00:21:49.941+05	2026-07-27 00:21:49.941+05	\N	\N	Hardy Barth	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-05	High	CVE-2025-5873, CVE-2025-10371	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13159	168	Siemens Software Center	\N	N	\N	\N	2026-07-27 00:21:49.943+05	2026-07-27 00:21:49.943+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-04	Low	CVE-2025-40745	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13160	168	SINEC NMS	\N	N	\N	\N	2026-07-27 00:21:49.946+05	2026-07-27 00:21:49.946+05	13	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-03	High	CVE-2026-24032	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13207	169	ZLAN5143D	\N	N	\N	\N	2026-07-27 00:22:02.88+05	2026-07-27 00:22:02.88+05	\N	\N	ZLAN Information Technology Co.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-02	Critical	CVE-2026-25084, CVE-2026-24789	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13161	168	RUGGEDCOM CROSSBOW Secure Access Manager Primary (SAM-P)	\N	N	\N	\N	2026-07-27 00:21:49.947+05	2026-07-27 00:21:49.947+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-02	High	CVE-2026-27668	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13162	168	SIMATIC CN 4100	\N	N	\N	\N	2026-07-27 00:21:49.95+05	2026-07-27 00:21:49.95+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-111-01	Medium	CVE-2025-2884	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13163	168	Pipeline Simulation	\N	N	\N	\N	2026-07-27 00:21:49.954+05	2026-07-27 00:21:49.954+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-106-04	Critical	CVE-2026-5387	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13164	168	CX2 Lite Firmware	\N	N	\N	\N	2026-07-27 00:21:49.958+05	2026-07-27 00:21:49.958+05	\N	\N	Anviz	https://www.cisa.gov/news-events/ics-advisories/icsa-26-106-03	Critical	CVE-2026-33093, CVE-2026-35061, CVE-2026-32648, CVE-2026-40461, CVE-2026-35682, CVE-2026-35546, CVE-2026-40066, CVE-2026-32324, CVE-2026-31927, CVE-2026-33569, CVE-2026-40434, CVE-2026-32650	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13165	168	Cscape	\N	N	\N	\N	2026-07-27 00:21:49.961+05	2026-07-27 00:21:49.961+05	\N	\N	Horner Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-106-02	Critical	CVE-2026-6284	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13166	168	ASDA-Soft	\N	N	\N	\N	2026-07-27 00:21:49.963+05	2026-07-27 00:21:49.963+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-106-01	High	CVE-2026-5726	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13167	168	GPL750 (XL4)	\N	N	\N	\N	2026-07-27 00:21:49.967+05	2026-07-27 00:21:49.967+05	\N	\N	GPL Odorizers	https://www.cisa.gov/news-events/ics-advisories/icsa-26-099-02	High	CVE-2026-4436	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13168	168	BASControl20	\N	N	\N	\N	2026-07-27 00:21:49.969+05	2026-07-27 00:21:49.969+05	\N	\N	Contemporary Controls Sedona Alliance	https://www.cisa.gov/news-events/ics-advisories/icsa-26-099-01	Critical	CVE-2025-13926	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13169	168	GENESIS64	\N	N	\N	\N	2026-07-27 00:21:49.971+05	2026-07-27 00:21:49.971+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-097-01	High	CVE-2025-14815, CVE-2025-14816	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13170	168	Ellipse	\N	N	\N	\N	2026-07-27 00:21:49.975+05	2026-07-27 00:21:49.975+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-092-03	Critical	CVE-2025-10492	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13171	168	CENTUM VP	\N	N	\N	\N	2026-07-27 00:21:49.977+05	2026-07-27 00:21:49.977+05	33	62	Yokogawa	https://www.cisa.gov/news-events/ics-advisories/icsa-26-092-02	Medium	CVE-2025-7741	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13172	168	CPCI85 Central Processing/Communication	\N	N	\N	\N	2026-07-27 00:21:49.979+05	2026-07-27 00:21:49.979+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-092-01	High	CVE-2026-27663, CVE-2026-27664	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13173	169	chargemap.com	\N	N	\N	\N	2026-07-27 00:22:02.802+05	2026-07-27 00:22:02.802+05	\N	\N	Chargemap	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-05	Critical	CVE-2026-25851, CVE-2026-20792, CVE-2026-25711, CVE-2026-20791	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13206	169	PI Data Archive PI Server	\N	N	\N	\N	2026-07-27 00:22:02.876+05	2026-07-27 00:22:02.876+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-03	High	CVE-2026-1507	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13174	169	XWEB 300D PRO	\N	N	\N	\N	2026-07-27 00:22:02.806+05	2026-07-27 00:22:02.806+05	\N	\N	Copeland	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-10	Critical	CVE-2026-25085, CVE-2026-21718, CVE-2026-24663, CVE-2026-21389, CVE-2026-25111, CVE-2026-20742, CVE-2026-24517, CVE-2026-25195, CVE-2026-20910, CVE-2026-24689, CVE-2026-25109, CVE-2026-20902, CVE-2026-24695, CVE-2026-25105, CVE-2026-24452, CVE-2026-23702, CVE-2026-25721, CVE-2026-20764, CVE-2026-25196, CVE-2026-25037, CVE-2026-22877, CVE-2026-20797, CVE-2026-3037	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13175	169	Vnet/IP Interface Package for CENTUM VP R6 (VP6C3300)	\N	N	\N	\N	2026-07-27 00:22:02.808+05	2026-07-27 00:22:02.808+05	\N	\N	Yokogawa	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-09	Medium	CVE-2025-1924, CVE-2025-48019, CVE-2025-48020, CVE-2025-48021, CVE-2025-48022, CVE-2025-48023	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13176	169	mobility46.se	\N	N	\N	\N	2026-07-27 00:22:02.813+05	2026-07-27 00:22:02.813+05	\N	\N	Mobility46	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-08	Critical	CVE-2026-27028, CVE-2026-26305, CVE-2026-27647, CVE-2026-22878	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13177	169	ev.energy	\N	N	\N	\N	2026-07-27 00:22:02.815+05	2026-07-27 00:22:02.815+05	\N	\N	EV Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-07	Critical	CVE-2026-27772, CVE-2026-24445, CVE-2026-26290, CVE-2026-25774	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13178	169	swtchenergy.com	\N	N	\N	\N	2026-07-27 00:22:02.817+05	2026-07-27 00:22:02.817+05	\N	\N	SWTCH EV	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-06	Critical	CVE-2026-27767, CVE-2026-25113, CVE-2026-25778, CVE-2026-27773	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13179	169	ev2go.io	\N	N	\N	\N	2026-07-27 00:22:02.819+05	2026-07-27 00:22:02.819+05	\N	\N	EV2GO	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-04	Critical	CVE-2026-24731, CVE-2026-25945, CVE-2026-20895, CVE-2026-22890	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13180	169	cloudcharge.se	\N	N	\N	\N	2026-07-27 00:22:02.821+05	2026-07-27 00:22:02.821+05	\N	\N	CloudCharge	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-03	Critical	CVE-2026-20781, CVE-2026-25114, CVE-2026-27652, CVE-2026-20733	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13181	169	Sarix Professional IMP 3 Series	\N	N	\N	\N	2026-07-27 00:22:02.823+05	2026-07-27 00:22:02.823+05	\N	\N	Pelco, Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-02	High	CVE-2026-1241	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13182	169	Frick Controls Quantum HD	\N	N	\N	\N	2026-07-27 00:22:02.825+05	2026-07-27 00:22:02.825+05	\N	\N	Johnson Controls, Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-01	Critical	CVE-2026-21654, CVE-2026-21656, CVE-2026-21657, CVE-2026-21658, CVE-2026-21659, CVE-2026-21660	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13183	169	Gardyn Home Firmware	\N	N	\N	\N	2026-07-27 00:22:02.827+05	2026-07-27 00:22:02.827+05	\N	\N	Gardyn	https://www.cisa.gov/news-events/ics-advisories/icsa-26-055-03	Critical	CVE-2025-29628, CVE-2025-29629, CVE-2025-29631, CVE-2025-1242, CVE-2025-10681, CVE-2026-28766, CVE-2026-25197, CVE-2026-32646, CVE-2026-28767, CVE-2026-32662	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13184	169	EcoStruxure Building Operation Workstation	\N	N	\N	\N	2026-07-27 00:22:02.829+05	2026-07-27 00:22:02.829+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-055-02	High	CVE-2026-1227, CVE-2026-1226	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13185	169	MasterSCADA BUK-TS	\N	N	\N	\N	2026-07-27 00:22:02.831+05	2026-07-27 00:22:02.831+05	\N	\N	InSAT	https://www.cisa.gov/news-events/ics-advisories/icsa-26-055-01	Critical	CVE-2026-21410, CVE-2026-22553	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13186	169	OdorEyes EcoSystem Pulse Bypass System with XL4 Controller	\N	N	\N	\N	2026-07-27 00:22:02.833+05	2026-07-27 00:22:02.833+05	\N	\N	Welker	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-04	High	CVE-2026-24790	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13187	169	USR-W610	\N	N	\N	\N	2026-07-27 00:22:02.835+05	2026-07-27 00:22:02.835+05	\N	\N	Jinan USR IOT Technology Limited (PUSR)	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-03	Critical	CVE-2026-25715, CVE-2026-24455, CVE-2026-26049, CVE-2026-26048	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13188	169	Valmet DNA Engineering Web Tools	\N	N	\N	\N	2026-07-27 00:22:02.836+05	2026-07-27 00:22:02.836+05	\N	\N	Valmet	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-02	High	CVE-2025-15577	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13189	169	SmartServer IoT	\N	N	\N	\N	2026-07-27 00:22:02.838+05	2026-07-27 00:22:02.838+05	\N	\N	EnOcean Edge Inc	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-01	High	CVE-2026-20761, CVE-2026-22885	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13190	169	I-HIB2PI-UL	\N	N	\N	\N	2026-07-27 00:22:02.841+05	2026-07-27 00:22:02.841+05	\N	\N	Honeywell	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-04	Critical	CVE-2026-1670	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13191	169	Enervista UR Setup	\N	N	\N	\N	2026-07-27 00:22:02.843+05	2026-07-27 00:22:02.843+05	\N	\N	GE Vernova	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-03	High	CVE-2026-1762, CVE-2026-1763	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13192	169	ASDA-Soft	\N	N	\N	\N	2026-07-27 00:22:02.845+05	2026-07-27 00:22:02.845+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-02	High	CVE-2026-1361	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13193	169	Simcenter Femap	\N	N	\N	\N	2026-07-27 00:22:02.847+05	2026-07-27 00:22:02.847+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-01	High	CVE-2026-23715, CVE-2026-23716, CVE-2026-23717, CVE-2026-23718, CVE-2026-23719, CVE-2026-23720	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13194	169	Airleader Master	\N	N	\N	\N	2026-07-27 00:22:02.85+05	2026-07-27 00:22:02.85+05	\N	\N	Airleader GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-10	Critical	CVE-2026-1358	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13195	169	SuprOS	\N	N	\N	\N	2026-07-27 00:22:02.852+05	2026-07-27 00:22:02.852+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-09	High	CVE-2025-7740	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13196	169	NX	\N	N	\N	\N	2026-07-27 00:22:02.853+05	2026-07-27 00:22:02.853+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-08	High	CVE-2026-22923	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13197	169	Siveillance Video V2022 R3	\N	N	\N	\N	2026-07-27 00:22:02.855+05	2026-07-27 00:22:02.855+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-07	Medium	CVE-2025-0836	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13198	169	RUGGEDCOM RST2428P (6GK6242-6PA00)	\N	N	\N	\N	2026-07-27 00:22:02.859+05	2026-07-27 00:22:02.859+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-06	Critical	CVE-2022-48174, CVE-2023-7256, CVE-2023-39810, CVE-2023-42363, CVE-2023-42364, CVE-2023-42365, CVE-2023-42366, CVE-2024-6197, CVE-2024-6874, CVE-2024-7264, CVE-2024-8006, CVE-2024-8096, CVE-2024-9681, CVE-2024-11053, CVE-2024-12718, CVE-2024-41996, CVE-2024-47619, CVE-2024-52533, CVE-2025-0167, CVE-2025-0665, CVE-2025-0725, CVE-2025-1390, CVE-2025-3360, CVE-2025-4138, CVE-2025-4330, CVE-2025-4373, CVE-2025-4435, CVE-2025-4516, CVE-2025-4517, CVE-2025-6141, CVE-2025-9086, CVE-2025-9230, CVE-2025-9231, CVE-2025-9232, CVE-2025-10148, CVE-2025-27587, CVE-2025-32433, CVE-2025-38084, CVE-2025-38085, CVE-2025-38086, CVE-2025-38345, CVE-2025-38350, CVE-2025-38498, CVE-2025-39839, CVE-2025-39841, CVE-2025-39846, CVE-2025-39853, CVE-2025-39860, CVE-2025-39864, CVE-2025-39865, CVE-2025-59375	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13199	169	Solid Edge	\N	N	\N	\N	2026-07-27 00:22:02.861+05	2026-07-27 00:22:02.861+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-05	High	CVE-2025-40936	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13200	169	Desigo CC family V6	\N	N	\N	\N	2026-07-27 00:22:02.864+05	2026-07-27 00:22:02.864+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-04	High	CVE-2023-38545	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13201	169	COMOS V10.4	\N	N	\N	\N	2026-07-27 00:22:02.866+05	2026-07-27 00:22:02.866+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-03	Critical	CVE-2024-11053, CVE-2024-47875, CVE-2025-2783, CVE-2025-10148, CVE-2025-40800, CVE-2025-40801	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13202	169	Polarion V2404	\N	N	\N	\N	2026-07-27 00:22:02.868+05	2026-07-27 00:22:02.868+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-02	High	CVE-2025-40587	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13203	169	SINEC NMS	\N	N	\N	\N	2026-07-27 00:22:02.87+05	2026-07-27 00:22:02.87+05	13	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-01	High	CVE-2026-25655, CVE-2026-25656	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13204	169	ePCR IOS Mobile Application	\N	N	\N	\N	2026-07-27 00:22:02.871+05	2026-07-27 00:22:02.871+05	\N	\N	ZOLL	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-26-041-01	Medium	CVE-2025-12699	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13205	169	PI to CONNECT Agent	\N	N	\N	\N	2026-07-27 00:22:02.874+05	2026-07-27 00:22:02.874+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-04	Medium	CVE-2026-1495	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13208	169	FAST/TOOLS	\N	N	\N	\N	2026-07-27 00:22:02.882+05	2026-07-27 00:22:02.882+05	\N	\N	Yokogawa	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-01	High	CVE-2025-66594, CVE-2025-66595, CVE-2025-66597, CVE-2025-66598, CVE-2025-66599, CVE-2025-66600, CVE-2025-66601, CVE-2025-66602, CVE-2025-66603, CVE-2025-66604, CVE-2025-66605, CVE-2025-66606, CVE-2025-66607, CVE-2025-66608	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13209	169	FOX61x	\N	N	\N	\N	2026-07-27 00:22:02.884+05	2026-07-27 00:22:02.884+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-06	Critical	CVE-2024-3596	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13210	169	XMC20	\N	N	\N	\N	2026-07-27 00:22:02.887+05	2026-07-27 00:22:02.887+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-05	Critical	CVE-2024-3596	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13211	169	EVE X1	\N	N	\N	\N	2026-07-27 00:22:02.889+05	2026-07-27 00:22:02.889+05	\N	\N	Ilevia	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-04	Critical	CVE-2025-34185, CVE-2025-34184, CVE-2025-34183, CVE-2025-34186, CVE-2025-34187, CVE-2025-34517, CVE-2025-34518, CVE-2025-34512, CVE-2025-34513	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13212	169	Open62541	\N	N	\N	\N	2026-07-27 00:22:02.892+05	2026-07-27 00:22:02.892+05	\N	\N	o6 Automation GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-03	Medium	CVE-2026-1301	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13213	169	MELSEC iQ-R Series R08/16/32/120PCPU firmware	\N	N	\N	\N	2026-07-27 00:22:02.898+05	2026-07-27 00:22:02.898+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-02	Critical	CVE-2025-15080	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13214	169	VIGI Cx45 Series Models C345, C445	\N	N	\N	\N	2026-07-27 00:22:02.901+05	2026-07-27 00:22:02.901+05	\N	\N	TP-Link Systems Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-01	High	CVE-2026-0629	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13215	169	LAN 232 TRIO	\N	N	\N	\N	2026-07-27 00:22:02.904+05	2026-07-27 00:22:02.904+05	\N	\N	Synectix	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-04	Critical	CVE-2026-1633	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13216	169	MOMA Seismic Station	\N	N	\N	\N	2026-07-27 00:22:02.906+05	2026-07-27 00:22:02.906+05	\N	\N	RISS SRL	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-03	Critical	CVE-2026-1632	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13217	169	Light Engine Pro	\N	N	\N	\N	2026-07-27 00:22:02.91+05	2026-07-27 00:22:02.91+05	\N	\N	Avation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-02	Critical	CVE-2026-1341	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13218	169	FREQSHIP-mini for Windows	\N	N	\N	\N	2026-07-27 00:22:02.913+05	2026-07-27 00:22:02.913+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-01	High	CVE-2025-10314	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13861	194	RUGGEDCOM APE1808	\N	N	\N	\N	2026-08-04 17:21:29.446+05	2026-08-04 17:21:29.446+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-02	High	CVE-2026-0266, CVE-2026-0272, CVE-2026-0273	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13440	182	chargemap.com	\N	N	\N	\N	2026-08-03 11:42:12.806+05	2026-08-03 11:42:12.806+05	\N	\N	Chargemap	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-05	Critical	CVE-2026-25851, CVE-2026-20792, CVE-2026-25711, CVE-2026-20791	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13441	182	XWEB 300D PRO	\N	N	\N	\N	2026-08-03 11:42:12.814+05	2026-08-03 11:42:12.814+05	\N	\N	Copeland	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-10	Critical	CVE-2026-25085, CVE-2026-21718, CVE-2026-24663, CVE-2026-21389, CVE-2026-25111, CVE-2026-20742, CVE-2026-24517, CVE-2026-25195, CVE-2026-20910, CVE-2026-24689, CVE-2026-25109, CVE-2026-20902, CVE-2026-24695, CVE-2026-25105, CVE-2026-24452, CVE-2026-23702, CVE-2026-25721, CVE-2026-20764, CVE-2026-25196, CVE-2026-25037, CVE-2026-22877, CVE-2026-20797, CVE-2026-3037	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13442	182	Vnet/IP Interface Package for CENTUM VP R6 (VP6C3300)	\N	N	\N	\N	2026-08-03 11:42:12.818+05	2026-08-03 11:42:12.818+05	\N	\N	Yokogawa	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-09	Medium	CVE-2025-1924, CVE-2025-48019, CVE-2025-48020, CVE-2025-48021, CVE-2025-48022, CVE-2025-48023	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13443	182	mobility46.se	\N	N	\N	\N	2026-08-03 11:42:12.825+05	2026-08-03 11:42:12.825+05	\N	\N	Mobility46	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-08	Critical	CVE-2026-27028, CVE-2026-26305, CVE-2026-27647, CVE-2026-22878	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13444	182	ev.energy	\N	N	\N	\N	2026-08-03 11:42:12.829+05	2026-08-03 11:42:12.829+05	\N	\N	EV Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-07	Critical	CVE-2026-27772, CVE-2026-24445, CVE-2026-26290, CVE-2026-25774	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13445	182	swtchenergy.com	\N	N	\N	\N	2026-08-03 11:42:12.834+05	2026-08-03 11:42:12.834+05	\N	\N	SWTCH EV	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-06	Critical	CVE-2026-27767, CVE-2026-25113, CVE-2026-25778, CVE-2026-27773	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13446	182	ev2go.io	\N	N	\N	\N	2026-08-03 11:42:12.839+05	2026-08-03 11:42:12.839+05	\N	\N	EV2GO	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-04	Critical	CVE-2026-24731, CVE-2026-25945, CVE-2026-20895, CVE-2026-22890	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13447	182	cloudcharge.se	\N	N	\N	\N	2026-08-03 11:42:12.843+05	2026-08-03 11:42:12.843+05	\N	\N	CloudCharge	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-03	Critical	CVE-2026-20781, CVE-2026-25114, CVE-2026-27652, CVE-2026-20733	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13449	182	Frick Controls Quantum HD	\N	N	\N	\N	2026-08-03 11:42:12.852+05	2026-08-03 11:42:12.852+05	\N	\N	Johnson Controls, Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-01	Critical	CVE-2026-21654, CVE-2026-21656, CVE-2026-21657, CVE-2026-21658, CVE-2026-21659, CVE-2026-21660	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13450	182	Gardyn Home Firmware	\N	N	\N	\N	2026-08-03 11:42:12.857+05	2026-08-03 11:42:12.857+05	\N	\N	Gardyn	https://www.cisa.gov/news-events/ics-advisories/icsa-26-055-03	Critical	CVE-2025-29628, CVE-2025-29629, CVE-2025-29631, CVE-2025-1242, CVE-2025-10681, CVE-2026-28766, CVE-2026-25197, CVE-2026-32646, CVE-2026-28767, CVE-2026-32662	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13451	182	EcoStruxure Building Operation Workstation	\N	N	\N	\N	2026-08-03 11:42:12.861+05	2026-08-03 11:42:12.861+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-055-02	High	CVE-2026-1227, CVE-2026-1226	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13452	182	MasterSCADA BUK-TS	\N	N	\N	\N	2026-08-03 11:42:12.866+05	2026-08-03 11:42:12.866+05	\N	\N	InSAT	https://www.cisa.gov/news-events/ics-advisories/icsa-26-055-01	Critical	CVE-2026-21410, CVE-2026-22553	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13453	182	OdorEyes EcoSystem Pulse Bypass System with XL4 Controller	\N	N	\N	\N	2026-08-03 11:42:12.871+05	2026-08-03 11:42:12.871+05	\N	\N	Welker	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-04	High	CVE-2026-24790	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13454	182	USR-W610	\N	N	\N	\N	2026-08-03 11:42:12.876+05	2026-08-03 11:42:12.876+05	\N	\N	Jinan USR IOT Technology Limited (PUSR)	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-03	Critical	CVE-2026-25715, CVE-2026-24455, CVE-2026-26049, CVE-2026-26048	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13455	182	Valmet DNA Engineering Web Tools	\N	N	\N	\N	2026-08-03 11:42:12.88+05	2026-08-03 11:42:12.88+05	\N	\N	Valmet	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-02	High	CVE-2025-15577	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13456	182	SmartServer IoT	\N	N	\N	\N	2026-08-03 11:42:12.885+05	2026-08-03 11:42:12.885+05	\N	\N	EnOcean Edge Inc	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-01	High	CVE-2026-20761, CVE-2026-22885	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13457	182	I-HIB2PI-UL	\N	N	\N	\N	2026-08-03 11:42:12.89+05	2026-08-03 11:42:12.89+05	\N	\N	Honeywell	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-04	Critical	CVE-2026-1670	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13458	182	Enervista UR Setup	\N	N	\N	\N	2026-08-03 11:42:12.895+05	2026-08-03 11:42:12.895+05	\N	\N	GE Vernova	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-03	High	CVE-2026-1762, CVE-2026-1763	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13459	182	ASDA-Soft	\N	N	\N	\N	2026-08-03 11:42:12.901+05	2026-08-03 11:42:12.901+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-02	High	CVE-2026-1361	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13460	182	Simcenter Femap	\N	N	\N	\N	2026-08-03 11:42:12.907+05	2026-08-03 11:42:12.907+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-01	High	CVE-2026-23715, CVE-2026-23716, CVE-2026-23717, CVE-2026-23718, CVE-2026-23719, CVE-2026-23720	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13461	182	Airleader Master	\N	N	\N	\N	2026-08-03 11:42:12.912+05	2026-08-03 11:42:12.912+05	\N	\N	Airleader GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-10	Critical	CVE-2026-1358	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13462	182	SuprOS	\N	N	\N	\N	2026-08-03 11:42:12.917+05	2026-08-03 11:42:12.917+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-09	High	CVE-2025-7740	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13463	182	NX	\N	N	\N	\N	2026-08-03 11:42:12.921+05	2026-08-03 11:42:12.921+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-08	High	CVE-2026-22923	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13464	182	Siveillance Video V2022 R3	\N	N	\N	\N	2026-08-03 11:42:12.925+05	2026-08-03 11:42:12.925+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-07	Medium	CVE-2025-0836	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13465	182	RUGGEDCOM RST2428P (6GK6242-6PA00)	\N	N	\N	\N	2026-08-03 11:42:12.93+05	2026-08-03 11:42:12.93+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-06	Critical	CVE-2022-48174, CVE-2023-7256, CVE-2023-39810, CVE-2023-42363, CVE-2023-42364, CVE-2023-42365, CVE-2023-42366, CVE-2024-6197, CVE-2024-6874, CVE-2024-7264, CVE-2024-8006, CVE-2024-8096, CVE-2024-9681, CVE-2024-11053, CVE-2024-12718, CVE-2024-41996, CVE-2024-47619, CVE-2024-52533, CVE-2025-0167, CVE-2025-0665, CVE-2025-0725, CVE-2025-1390, CVE-2025-3360, CVE-2025-4138, CVE-2025-4330, CVE-2025-4373, CVE-2025-4435, CVE-2025-4516, CVE-2025-4517, CVE-2025-6141, CVE-2025-9086, CVE-2025-9230, CVE-2025-9231, CVE-2025-9232, CVE-2025-10148, CVE-2025-27587, CVE-2025-32433, CVE-2025-38084, CVE-2025-38085, CVE-2025-38086, CVE-2025-38345, CVE-2025-38350, CVE-2025-38498, CVE-2025-39839, CVE-2025-39841, CVE-2025-39846, CVE-2025-39853, CVE-2025-39860, CVE-2025-39864, CVE-2025-39865, CVE-2025-59375	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13466	182	Solid Edge	\N	N	\N	\N	2026-08-03 11:42:12.936+05	2026-08-03 11:42:12.936+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-05	High	CVE-2025-40936	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13467	182	Desigo CC family V6	\N	N	\N	\N	2026-08-03 11:42:12.942+05	2026-08-03 11:42:12.942+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-04	High	CVE-2023-38545	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13468	182	COMOS V10.4	\N	N	\N	\N	2026-08-03 11:42:12.948+05	2026-08-03 11:42:12.948+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-03	Critical	CVE-2024-11053, CVE-2024-47875, CVE-2025-2783, CVE-2025-10148, CVE-2025-40800, CVE-2025-40801	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13469	182	Polarion V2404	\N	N	\N	\N	2026-08-03 11:42:12.953+05	2026-08-03 11:42:12.953+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-02	High	CVE-2025-40587	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13470	182	SINEC NMS	\N	N	\N	\N	2026-08-03 11:42:12.959+05	2026-08-03 11:42:12.959+05	13	50	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-01	High	CVE-2026-25655, CVE-2026-25656	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13471	182	ePCR IOS Mobile Application	\N	N	\N	\N	2026-08-03 11:42:12.961+05	2026-08-03 11:42:12.961+05	\N	\N	ZOLL	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-26-041-01	Medium	CVE-2025-12699	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13472	182	PI to CONNECT Agent	\N	N	\N	\N	2026-08-03 11:42:12.966+05	2026-08-03 11:42:12.966+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-04	Medium	CVE-2026-1495	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13473	182	PI Data Archive PI Server	\N	N	\N	\N	2026-08-03 11:42:12.97+05	2026-08-03 11:42:12.97+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-03	High	CVE-2026-1507	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13474	182	ZLAN5143D	\N	N	\N	\N	2026-08-03 11:42:12.974+05	2026-08-03 11:42:12.974+05	\N	\N	ZLAN Information Technology Co.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-02	Critical	CVE-2026-25084, CVE-2026-24789	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13475	182	FAST/TOOLS	\N	N	\N	\N	2026-08-03 11:42:12.979+05	2026-08-03 11:42:12.979+05	\N	\N	Yokogawa	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-01	High	CVE-2025-66594, CVE-2025-66595, CVE-2025-66597, CVE-2025-66598, CVE-2025-66599, CVE-2025-66600, CVE-2025-66601, CVE-2025-66602, CVE-2025-66603, CVE-2025-66604, CVE-2025-66605, CVE-2025-66606, CVE-2025-66607, CVE-2025-66608	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13476	182	FOX61x	\N	N	\N	\N	2026-08-03 11:42:12.986+05	2026-08-03 11:42:12.986+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-06	Critical	CVE-2024-3596	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13477	182	XMC20	\N	N	\N	\N	2026-08-03 11:42:12.991+05	2026-08-03 11:42:12.991+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-05	Critical	CVE-2024-3596	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13478	182	EVE X1	\N	N	\N	\N	2026-08-03 11:42:12.995+05	2026-08-03 11:42:12.995+05	\N	\N	Ilevia	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-04	Critical	CVE-2025-34185, CVE-2025-34184, CVE-2025-34183, CVE-2025-34186, CVE-2025-34187, CVE-2025-34517, CVE-2025-34518, CVE-2025-34512, CVE-2025-34513	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13479	182	Open62541	\N	N	\N	\N	2026-08-03 11:42:13.001+05	2026-08-03 11:42:13.001+05	\N	\N	o6 Automation GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-03	Medium	CVE-2026-1301	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13480	182	MELSEC iQ-R Series R08/16/32/120PCPU firmware	\N	N	\N	\N	2026-08-03 11:42:13.005+05	2026-08-03 11:42:13.005+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-02	Critical	CVE-2025-15080	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13481	182	VIGI Cx45 Series Models C345, C445	\N	N	\N	\N	2026-08-03 11:42:13.011+05	2026-08-03 11:42:13.011+05	\N	\N	TP-Link Systems Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-01	High	CVE-2026-0629	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13482	182	LAN 232 TRIO	\N	N	\N	\N	2026-08-03 11:42:13.015+05	2026-08-03 11:42:13.015+05	\N	\N	Synectix	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-04	Critical	CVE-2026-1633	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13483	182	MOMA Seismic Station	\N	N	\N	\N	2026-08-03 11:42:13.019+05	2026-08-03 11:42:13.019+05	\N	\N	RISS SRL	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-03	Critical	CVE-2026-1632	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13484	182	Light Engine Pro	\N	N	\N	\N	2026-08-03 11:42:13.025+05	2026-08-03 11:42:13.025+05	\N	\N	Avation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-02	Critical	CVE-2026-1341	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13485	182	FREQSHIP-mini for Windows	\N	N	\N	\N	2026-08-03 11:42:13.029+05	2026-08-03 11:42:13.029+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-01	High	CVE-2025-10314	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13862	194	TPDIN-Monitor-WEB2	\N	N	\N	\N	2026-08-04 17:21:29.451+05	2026-08-04 17:21:29.451+05	\N	\N	Tycon Systems	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-01	Critical	CVE-2026-61884, CVE-2026-55985	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13863	194	DataMosaix Private Cloud	\N	N	\N	\N	2026-08-04 17:21:29.455+05	2026-08-04 17:21:29.455+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-09	Medium	CVE-2026-9292	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13864	194	Flex 5000 Adapter	\N	N	\N	\N	2026-08-04 17:21:29.459+05	2026-08-04 17:21:29.459+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-08	High	CVE-2026-12659	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13865	194	ProAccess Space	\N	N	\N	\N	2026-08-04 17:21:29.464+05	2026-08-04 17:21:29.464+05	\N	\N	SALTO	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-07	Medium	CVE-2026-11889	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13866	194	CompactLogix 5370	\N	N	\N	\N	2026-08-04 17:21:29.468+05	2026-08-04 17:21:29.468+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-06	High	CVE-2025-12011, CVE-2025-12012, CVE-2025-11698	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13867	194	CPCI85 Central Processing/Communication	\N	N	\N	\N	2026-08-04 17:21:29.472+05	2026-08-04 17:21:29.472+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-05	High	CVE-2026-54798, CVE-2026-54799, CVE-2026-54800, CVE-2026-54801	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13868	194	Productivity Suite	\N	N	\N	\N	2026-08-04 17:21:29.477+05	2026-08-04 17:21:29.477+05	\N	\N	AutomationDirect	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-04	High	CVE-2026-60063, CVE-2026-61389, CVE-2026-60140, CVE-2026-57896, CVE-2026-60073, CVE-2026-61378	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13869	194	Core Flight System (cFS) Health & Safety (HS) Application	\N	N	\N	\N	2026-08-04 17:21:29.481+05	2026-08-04 17:21:29.481+05	\N	\N	NASA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-03	High	CVE-2026-15352	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13870	194	1756-EN3	\N	N	\N	\N	2026-08-04 17:21:29.484+05	2026-08-04 17:21:29.484+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-02	High	CVE-2026-9653	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13871	194	Arena	\N	N	\N	\N	2026-08-04 17:21:29.489+05	2026-08-04 17:21:29.489+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-01	High	CVE-2026-8085, CVE-2026-8312, CVE-2026-8313, CVE-2026-8314	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13872	194	1715-AENTR EtherNet/IP Adapter	\N	N	\N	\N	2026-08-04 17:21:29.493+05	2026-08-04 17:21:29.493+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-195-04	Critical	CVE-2026-10577	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13873	194	T-MAC Plus	\N	N	\N	\N	2026-08-04 17:21:29.498+05	2026-08-04 17:21:29.498+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-195-03	Critical	CVE-2025-14771, CVE-2025-14772, CVE-2025-14773, CVE-2025-14774	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13874	194	Ability Edgenius	\N	N	\N	\N	2026-08-04 17:21:29.502+05	2026-08-04 17:21:29.502+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-195-02	High	CVE-2026-31431	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13875	194	Control Builder A	\N	N	\N	\N	2026-08-04 17:21:29.506+05	2026-08-04 17:21:29.506+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-195-01	Medium	CVE-2025-13162	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13876	194	Easergy MiCOM P14x	\N	N	\N	\N	2026-08-04 17:21:29.51+05	2026-08-04 17:21:29.51+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-03	Medium	CVE-2026-4832	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13877	194	PowerChute™ Serial Shutdown	\N	N	\N	\N	2026-08-04 17:21:29.515+05	2026-08-04 17:21:29.515+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-02	Medium	CVE-2026-2399, CVE-2026-2404, CVE-2026-2402, CVE-2026-2405, CVE-2026-2403, CVE-2026-2400, CVE-2026-2401	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13878	194	OpenPLC	\N	N	\N	\N	2026-08-04 17:21:29.52+05	2026-08-04 17:21:29.52+05	\N	\N	OpenPLC	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-01	Critical	CVE-2026-14480	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13879	194	PortServer TS	\N	N	\N	\N	2026-08-04 17:21:29.524+05	2026-08-04 17:21:29.524+05	\N	\N	Digi International	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-07	Medium	CVE-2026-12352, CVE-2026-12948	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13880	194	Proteus	\N	N	\N	\N	2026-08-04 17:21:29.527+05	2026-08-04 17:21:29.527+05	\N	\N	Labcenter Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-06	High	CVE-2026-42953, CVE-2026-49033, CVE-2026-42958	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13881	194	RUGGEDCOM RST2428P (6GK6242-6PA00)	\N	N	\N	\N	2026-08-04 17:21:29.531+05	2026-08-04 17:21:29.531+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-05	Critical	CVE-2025-1352, CVE-2025-1376, CVE-2025-6052, CVE-2025-6141, CVE-2025-6170, CVE-2025-7039, CVE-2025-8732, CVE-2025-9086, CVE-2025-9230, CVE-2025-9231, CVE-2025-9232, CVE-2025-10966, CVE-2025-13465, CVE-2025-13601, CVE-2025-39913, CVE-2025-40214, CVE-2025-40248, CVE-2025-40250, CVE-2025-40251, CVE-2025-40252, CVE-2025-40254, CVE-2025-40257, CVE-2025-40258, CVE-2025-40261, CVE-2025-40262, CVE-2025-40263, CVE-2025-40264, CVE-2025-40271, CVE-2025-40278, CVE-2025-40280, CVE-2025-40281, CVE-2025-40345, CVE-2025-46394, CVE-2025-49794, CVE-2025-49795, CVE-2025-49796, CVE-2025-60876, CVE-2025-66035, CVE-2025-66382, CVE-2025-66412, CVE-2025-69720, CVE-2025-71185, CVE-2025-71186, CVE-2025-71188, CVE-2025-71189, CVE-2025-71190, CVE-2025-71191, CVE-2026-1484, CVE-2026-1489, CVE-2026-3784, CVE-2026-22610, CVE-2026-22976, CVE-2026-22977, CVE-2026-23025, CVE-2026-23026, CVE-2026-23030, CVE-2026-23031, CVE-2026-23032, CVE-2026-23033, CVE-2026-23037, CVE-2026-23038, CVE-2026-23111, CVE-2026-23112, CVE-2026-23220, CVE-2026-23222, CVE-2026-23228, CVE-2026-23229, CVE-2026-23230, CVE-2026-23231, CVE-2026-23236, CVE-2026-23238, CVE-2026-24515, CVE-2026-25210, CVE-2026-26157, CVE-2026-26158, CVE-2026-35535, CVE-2026-41918	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13882	194	Mendix Studio Pro 10.11	\N	N	\N	\N	2026-08-04 17:21:29.536+05	2026-08-04 17:21:29.536+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-04	Medium	CVE-2026-48192	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13883	194	Hitachi Energy e-mesh EMS	\N	N	\N	\N	2026-08-04 17:21:29.54+05	2026-08-04 17:21:29.54+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-03	High	CVE-2026-42945	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13884	194	PROMOD V	\N	N	\N	\N	2026-08-04 17:21:29.544+05	2026-08-04 17:21:29.544+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-02	High	CVE-2026-10763	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13885	194	Le Circuit Electrique charging station backend	\N	N	\N	\N	2026-08-04 17:21:29.547+05	2026-08-04 17:21:29.547+05	\N	\N	Hydro-Québec	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-01	Critical	CVE-2026-20744, CVE-2026-42952, CVE-2026-44383	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13886	194	Home Firmware	\N	N	\N	\N	2026-08-04 17:21:29.551+05	2026-08-04 17:21:29.551+05	\N	\N	Gardyn	https://www.cisa.gov/news-events/ics-advisories/icsa-26-183-03	Critical	CVE-2026-13768, CVE-2026-55726, CVE-2026-54477	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13887	194	CW0057 Reaction Wheel	\N	N	\N	\N	2026-08-04 17:21:29.555+05	2026-08-04 17:21:29.555+05	\N	\N	CubeSpace	https://www.cisa.gov/news-events/ics-advisories/icsa-26-183-02	Medium	CVE-2026-13743	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13888	194	Evolution iQ‑Series terminals	\N	N	\N	\N	2026-08-04 17:21:29.558+05	2026-08-04 17:21:29.558+05	\N	\N	ST Engineering iDirect	https://www.cisa.gov/news-events/ics-advisories/icsa-26-183-01	High	CVE-2026-38059, CVE-2026-38057	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
14060	200	ATN-B1 CPDLC	\N	N	\N	\N	2026-08-09 01:02:43.368+05	2026-08-09 01:02:43.368+05	\N	\N	Advisory Circular 90-117 Data Link Communications	https://www.cisa.gov/news-events/ics-advisories/icsa-26-219-01	High	CVE-2025-71409, CVE-2025-71410, CVE-2025-71411, CVE-2025-71412, CVE-2025-71413	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
14061	200	TL280	\N	N	\N	\N	2026-08-09 01:02:43.376+05	2026-08-09 01:02:43.376+05	\N	\N	Johnson Controls Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-218-02	Medium	CVE-2026-27871	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
14062	200	Ability Zenon	\N	N	\N	\N	2026-08-09 01:02:43.38+05	2026-08-09 01:02:43.38+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-218-01	High	CVE-2025-14847, CVE-2020-7928, CVE-2020-7921, CVE-2020-7925, CVE-2020-7929, CVE-2020-7923, CVE-2021-20330, CVE-2021-32036, CVE-2021-32040, CVE-2021-20333, CVE-2020-7924, CVE-2021-20328, CVE-2021-20334	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
14063	200	RadiAnt DICOM	\N	N	\N	\N	2026-08-09 01:02:43.382+05	2026-08-09 01:02:43.382+05	\N	\N	Medixant	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-26-218-01	Medium	CVE-2026-17264	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
14064	200	RadiAnt DICOM	\N	N	\N	\N	2026-08-09 01:02:43.385+05	2026-08-09 01:02:43.385+05	\N	\N	Medixant	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-26-216-01	Medium	\N	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
14065	200	KARR BT	\N	N	\N	\N	2026-08-09 01:02:43.39+05	2026-08-09 01:02:43.39+05	\N	\N	Acrisure	https://www.cisa.gov/news-events/ics-advisories/icsa-26-216-01	High	CVE-2026-18411	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13580	186	lib60870	\N	N	\N	\N	2026-08-03 15:40:37.799+05	2026-08-03 15:40:37.799+05	\N	\N	MZ Automation GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-11	Medium	CVE-2026-61893, CVE-2026-63033	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13581	186	libiec61850	\N	N	\N	\N	2026-08-03 15:40:37.804+05	2026-08-03 15:40:37.804+05	\N	\N	MZ Automation GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-10	High	CVE-2026-66720, CVE-2026-66369, CVE-2026-63550, CVE-2026-65421, CVE-2026-66364, CVE-2026-66349, CVE-2026-56758, CVE-2026-66360	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13582	186	BC550	\N	N	\N	\N	2026-08-03 15:40:37.808+05	2026-08-03 15:40:37.808+05	\N	\N	Watchfire	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-09	Medium	CVE-2026-5846	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13583	186	open62541 on Windows and Linux	\N	N	\N	\N	2026-08-03 15:40:37.813+05	2026-08-03 15:40:37.813+05	\N	\N	o6 Automation GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-08	High	CVE-2026-63362, CVE-2026-65423, CVE-2026-63035, CVE-2026-63559	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13584	186	Mitsubishi Electric MELSEC MX Controller MX-R model MXR300-16	\N	N	\N	\N	2026-08-03 15:40:37.817+05	2026-08-03 15:40:37.817+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-07	High	CVE-2026-13584	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13585	186	Core Flight System (cFS) Health & Safety (HS) Application	\N	N	\N	\N	2026-08-03 15:40:37.823+05	2026-08-03 15:40:37.823+05	\N	\N	NASA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-06	High	CVE-2026-18064	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13586	186	ControlLogix 5580	\N	N	\N	\N	2026-08-03 15:40:37.827+05	2026-08-03 15:40:37.827+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-05	Medium	CVE-2026-9636	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13587	186	IGSS	\N	N	\N	\N	2026-08-03 15:40:37.833+05	2026-08-03 15:40:37.833+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-04	High	CVE-2026-12927	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13588	186	RCU II+	\N	N	\N	\N	2026-08-03 15:40:37.838+05	2026-08-03 15:40:37.838+05	\N	\N	Toptech Systems	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-03	High	CVE-2026-12562	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13589	186	OpenBlue Employee (FMS Employee)	\N	N	\N	\N	2026-08-03 15:40:37.843+05	2026-08-03 15:40:37.843+05	\N	\N	Johnson Controls Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-02	Low	CVE-2026-21662, CVE-2026-34495, CVE-2026-34497	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13590	186	RouterOS	\N	N	\N	\N	2026-08-03 15:40:37.849+05	2026-08-03 15:40:37.849+05	\N	\N	MikroTik	https://www.cisa.gov/news-events/ics-advisories/icsa-26-211-01	Medium	CVE-2026-14227	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13591	186	KNX Update Tool (ABB)	\N	N	\N	\N	2026-08-03 15:40:37.855+05	2026-08-03 15:40:37.855+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-07	Medium	CVE-2026-12705	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13592	186	Smart Lock Mobile Application (Android)	\N	N	\N	\N	2026-08-03 15:40:37.86+05	2026-08-03 15:40:37.86+05	\N	\N	igloohome	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-06	Medium	CVE-2026-16581	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13593	186	RouterOS	\N	N	\N	\N	2026-08-03 15:40:37.865+05	2026-08-03 15:40:37.865+05	\N	\N	MikroTik	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-05	High	CVE-2026-16347	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13594	186	SIMATIC S7-1500 CPU 1518-4 PN/DP MFP (6ES7518-4AX00-1AB0)	\N	N	\N	\N	2026-08-03 15:40:37.871+05	2026-08-03 15:40:37.871+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-04	Critical	CVE-2021-41617, CVE-2023-28531, CVE-2023-51384, CVE-2023-52927, CVE-2024-26783, CVE-2024-27056, CVE-2024-28956, CVE-2024-36903, CVE-2024-36927, CVE-2024-42079, CVE-2024-46786, CVE-2024-47736, CVE-2024-47809, CVE-2024-49968, CVE-2024-49994, CVE-2024-49998, CVE-2024-50014, CVE-2024-50063, CVE-2024-50164, CVE-2024-50298, CVE-2024-53124, CVE-2024-53170, CVE-2024-54458, CVE-2024-56631, CVE-2024-56703, CVE-2024-56719, CVE-2024-57917, CVE-2024-57924, CVE-2024-57973, CVE-2024-57977, CVE-2024-57979, CVE-2024-58011, CVE-2024-58016, CVE-2024-58020, CVE-2024-58056, CVE-2024-58058, CVE-2024-58061, CVE-2024-58086, CVE-2025-21645, CVE-2025-21648, CVE-2025-21655, CVE-2025-21676, CVE-2025-21682, CVE-2025-21702, CVE-2025-21705, CVE-2025-21706, CVE-2025-21707, CVE-2025-21718, CVE-2025-21731, CVE-2025-21745, CVE-2025-21758, CVE-2025-21760, CVE-2025-21764, CVE-2025-21765, CVE-2025-21780, CVE-2025-21795, CVE-2025-21796, CVE-2025-21802, CVE-2025-21814, CVE-2025-21846, CVE-2025-21853, CVE-2025-21861, CVE-2025-21864, CVE-2025-21867, CVE-2025-21875, CVE-2025-21887, CVE-2025-21913, CVE-2025-21919, CVE-2025-21925, CVE-2025-21926, CVE-2025-21938, CVE-2025-21959, CVE-2025-21999, CVE-2025-22005, CVE-2025-22015, CVE-2025-22055, CVE-2025-22056, CVE-2025-22060, CVE-2025-22083, CVE-2025-22090, CVE-2025-22095, CVE-2025-22107, CVE-2025-22111, CVE-2025-22121, CVE-2025-23136, CVE-2025-23143, CVE-2025-37785, CVE-2025-37909, CVE-2025-37917, CVE-2025-37945, CVE-2025-37959, CVE-2025-37964, CVE-2025-37972, CVE-2025-37980, CVE-2025-38125, CVE-2025-38162, CVE-2025-38192, CVE-2025-38201, CVE-2025-38232, CVE-2025-38322, CVE-2025-38591, CVE-2025-38614, CVE-2025-38681, CVE-2025-38704, CVE-2025-38721, CVE-2025-38725, CVE-2025-38727, CVE-2025-38732, CVE-2025-38736, CVE-2025-39681, CVE-2025-39691, CVE-2025-39721, CVE-2025-39748, CVE-2025-39756, CVE-2025-39764, CVE-2025-39770, CVE-2025-39773, CVE-2025-39782, CVE-2025-39795, CVE-2025-39826, CVE-2025-39827, CVE-2025-39845, CVE-2025-39866, CVE-2025-39871, CVE-2025-39931, CVE-2025-39953, CVE-2025-39955, CVE-2025-39964, CVE-2025-39977, CVE-2025-39978, CVE-2025-39980, CVE-2025-40022, CVE-2025-40070, CVE-2025-40078, CVE-2025-40080, CVE-2025-40105, CVE-2025-40135, CVE-2025-40149, CVE-2025-40219, CVE-2025-40261, CVE-2025-40300, CVE-2025-61984, CVE-2025-61985, CVE-2025-68206, CVE-2025-68261, CVE-2025-68264, CVE-2025-68265, CVE-2025-68266, CVE-2025-68291, CVE-2025-68337, CVE-2025-68349, CVE-2025-68363, CVE-2025-68371, CVE-2025-68724, CVE-2025-68725, CVE-2025-68742, CVE-2025-68764, CVE-2025-68773, CVE-2025-68776, CVE-2025-68782, CVE-2025-68787, CVE-2025-68788, CVE-2025-68798, CVE-2025-68803, CVE-2025-68814, CVE-2025-68816, CVE-2025-68818, CVE-2025-68820, CVE-2025-71064, CVE-2025-71075, CVE-2025-71079, CVE-2025-71085, CVE-2025-71086, CVE-2025-71088, CVE-2025-71095, CVE-2025-71097, CVE-2025-71098, CVE-2025-71104, CVE-2025-71112, CVE-2025-71113, CVE-2025-71114, CVE-2025-71120, CVE-2025-71123, CVE-2025-71131, CVE-2025-71161, CVE-2025-71162, CVE-2025-71163, CVE-2025-71185, CVE-2025-71186, CVE-2025-71189, CVE-2025-71190, CVE-2025-71191, CVE-2025-71197, CVE-2025-71221, CVE-2025-71265, CVE-2025-71266, CVE-2025-71267, CVE-2026-3497, CVE-2026-22977, CVE-2026-22979, CVE-2026-22980, CVE-2026-22982, CVE-2026-22992, CVE-2026-22994, CVE-2026-23003, CVE-2026-23005, CVE-2026-23010, CVE-2026-23011, CVE-2026-23019, CVE-2026-23026, CVE-2026-23038, CVE-2026-23054, CVE-2026-23060, CVE-2026-23083, CVE-2026-23084, CVE-2026-23086, CVE-2026-23087, CVE-2026-23095, CVE-2026-23100, CVE-2026-23103, CVE-2026-23110, CVE-2026-23111, CVE-2026-23113, CVE-2026-23154, CVE-2026-23204, CVE-2026-23231, CVE-2026-23242, CVE-2026-23243, CVE-2026-23245, CVE-2026-23270, CVE-2026-23271, CVE-2026-23273, CVE-2026-23274, CVE-2026-23277, CVE-2026-23284, CVE-2026-23287, CVE-2026-23290, CVE-2026-23293, CVE-2026-23300, CVE-2026-23304, CVE-2026-23319, CVE-2026-23321, CVE-2026-23335, CVE-2026-23340, CVE-2026-23343, CVE-2026-23351, CVE-2026-23359, CVE-2026-23365, CVE-2026-23368, CVE-2026-23370, CVE-2026-23378, CVE-2026-23379, CVE-2026-23381, CVE-2026-23391, CVE-2026-23392, CVE-2026-23397, CVE-2026-23398, CVE-2026-23414, CVE-2026-23422, CVE-2026-23434, CVE-2026-23438, CVE-2026-23439, CVE-2026-23446, CVE-2026-23449, CVE-2026-23450, CVE-2026-23452, CVE-2026-23454, CVE-2026-23455, CVE-2026-23456, CVE-2026-23457, CVE-2026-23458, CVE-2026-23463, CVE-2026-23474, CVE-2026-23475, CVE-2026-27135, CVE-2026-31389, CVE-2026-31391, CVE-2026-31396, CVE-2026-31402, CVE-2026-31403, CVE-2026-31411, CVE-2026-31414, CVE-2026-31415, CVE-2026-31416, CVE-2026-31417, CVE-2026-31418, CVE-2026-31421, CVE-2026-31422, CVE-2026-31423, CVE-2026-31424, CVE-2026-31427, CVE-2026-31428, CVE-2026-31431, CVE-2026-31441, CVE-2026-31446, CVE-2026-31447, CVE-2026-31448, CVE-2026-31450, CVE-2026-31452, CVE-2026-31466, CVE-2026-31469, CVE-2026-31485, CVE-2026-31494, CVE-2026-31495, CVE-2026-31496, CVE-2026-31503, CVE-2026-31504, CVE-2026-31507, CVE-2026-31508, CVE-2026-31515, CVE-2026-31518, CVE-2026-31521, CVE-2026-31533, CVE-2026-31546, CVE-2026-31555, CVE-2026-31563, CVE-2026-31565, CVE-2026-31628, CVE-2026-31634, CVE-2026-31649, CVE-2026-31651, CVE-2026-31658, CVE-2026-31664, CVE-2026-31665, CVE-2026-31669, CVE-2026-31670, CVE-2026-31671, CVE-2026-31674, CVE-2026-31680, CVE-2026-31682, CVE-2026-31737, CVE-2026-31752, CVE-2026-31761, CVE-2026-31768, CVE-2026-40355, CVE-2026-41989, CVE-2026-43011, CVE-2026-43024, CVE-2026-43025, CVE-2026-43026, CVE-2026-43027, CVE-2026-43028, CVE-2026-43030, CVE-2026-43033, CVE-2026-43035, CVE-2026-43038, CVE-2026-43040, CVE-2026-43057, CVE-2026-43284, CVE-2026-46174, CVE-2026-46300, CVE-2026-46333	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13595	186	SIMATIC S7-PLCSIM Advanced	\N	N	\N	\N	2026-08-03 15:40:37.879+05	2026-08-03 15:40:37.879+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-03	High	CVE-2026-54429	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13596	186	Mendix Runtime	\N	N	\N	\N	2026-08-03 15:40:37.884+05	2026-08-03 15:40:37.884+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-02	Critical	CVE-2026-7891	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13597	186	Desigo CC family V7	\N	N	\N	\N	2026-08-03 15:40:37.892+05	2026-08-03 15:40:37.892+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-209-01	Critical	CVE-2025-15467	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13598	186	lib60870	\N	N	\N	\N	2026-08-03 15:40:37.899+05	2026-08-03 15:40:37.899+05	\N	\N	MZ Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-07	High	CVE-2026-16002	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13599	186	libIEC61850	\N	N	\N	\N	2026-08-03 15:40:37.906+05	2026-08-03 15:40:37.906+05	\N	\N	MZ Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-06	High	CVE-2026-50039, CVE-2026-49035, CVE-2026-50103, CVE-2026-50032	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13600	186	ThinManager	\N	N	\N	\N	2026-08-03 15:40:37.911+05	2026-08-03 15:40:37.911+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-05	High	CVE-2026-11917	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13601	186	IntraVUE	\N	N	\N	\N	2026-08-03 15:40:37.917+05	2026-08-03 15:40:37.917+05	\N	\N	Pronetiqs	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-04	Critical	CVE-2026-40430, CVE-2026-42933, CVE-2026-44955, CVE-2026-50044, CVE-2026-28698	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13602	186	cMT3092X firmware	\N	N	\N	\N	2026-08-03 15:40:37.921+05	2026-08-03 15:40:37.921+05	\N	\N	Weintek	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-03	High	CVE-2026-60134, CVE-2026-61892, CVE-2026-61886, CVE-2026-60135	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13603	186	XAAP Android	\N	N	\N	\N	2026-08-03 15:40:37.925+05	2026-08-03 15:40:37.925+05	\N	\N	Johnson Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-02	Low	CVE-2026-34490	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13604	186	C-CURE 9000 and victor	\N	N	\N	\N	2026-08-03 15:40:37.933+05	2026-08-03 15:40:37.933+05	\N	\N	Johnson Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-26-204-01	Critical	CVE-2026-21655, CVE-2026-21653, CVE-2026-34496	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13605	186	Studio 5000 Logix Designer	\N	N	\N	\N	2026-08-03 15:40:37.938+05	2026-08-03 15:40:37.938+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-10	High	CVE-2026-9108, CVE-2026-9127, CVE-2026-9128	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13606	186	1734 POINT I/O	\N	N	\N	\N	2026-08-03 15:40:37.944+05	2026-08-03 15:40:37.944+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-09	High	CVE-2026-10573	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13607	186	1718/ 1719 Ex I/O	\N	N	\N	\N	2026-08-03 15:40:37.949+05	2026-08-03 15:40:37.949+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-08	High	CVE-2026-9140	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13608	186	FactoryTalk Directory (FTSP)	\N	N	\N	\N	2026-08-03 15:40:37.955+05	2026-08-03 15:40:37.955+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-07	High	CVE-2026-10714	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13609	186	CADRA	\N	N	\N	\N	2026-08-03 15:40:37.96+05	2026-08-03 15:40:37.96+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-06	Critical	CVE-2005-2096, CVE-2016-9840, CVE-2016-9841, CVE-2016-9842, CVE-2017-14919, CVE-2018-25032, CVE-2022-37434, CVE-2023-45853, CVE-2025-10585, CVE-2025-13223, CVE-2026-22184	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13610	186	COMOS V10.4.5	\N	N	\N	\N	2026-08-03 15:40:37.965+05	2026-08-03 15:40:37.965+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-05	Medium	CVE-2025-40945	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13611	186	SIDIS Secured SmartPlug	\N	N	\N	\N	2026-08-03 15:40:37.97+05	2026-08-03 15:40:37.97+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-04	Critical	CVE-2022-23303, CVE-2022-23304, CVE-2022-37660, CVE-2022-48174, CVE-2025-5222, CVE-2025-5914, CVE-2025-9230, CVE-2025-9231, CVE-2025-9232, CVE-2025-26465, CVE-2025-32462, CVE-2026-5121	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13612	186	Opcenter X	\N	N	\N	\N	2026-08-03 15:40:37.975+05	2026-08-03 15:40:37.975+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-03	Critical	CVE-2026-56451	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13613	186	RUGGEDCOM APE1808	\N	N	\N	\N	2026-08-03 15:40:37.979+05	2026-08-03 15:40:37.979+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-02	High	CVE-2026-0266, CVE-2026-0272, CVE-2026-0273	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13614	186	TPDIN-Monitor-WEB2	\N	N	\N	\N	2026-08-03 15:40:37.985+05	2026-08-03 15:40:37.985+05	\N	\N	Tycon Systems	https://www.cisa.gov/news-events/ics-advisories/icsa-26-202-01	Critical	CVE-2026-61884, CVE-2026-55985	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13615	186	DataMosaix Private Cloud	\N	N	\N	\N	2026-08-03 15:40:37.989+05	2026-08-03 15:40:37.989+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-09	Medium	CVE-2026-9292	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13616	186	Flex 5000 Adapter	\N	N	\N	\N	2026-08-03 15:40:37.994+05	2026-08-03 15:40:37.994+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-08	High	CVE-2026-12659	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13617	186	ProAccess Space	\N	N	\N	\N	2026-08-03 15:40:37.999+05	2026-08-03 15:40:37.999+05	\N	\N	SALTO	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-07	Medium	CVE-2026-11889	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13618	186	CompactLogix 5370	\N	N	\N	\N	2026-08-03 15:40:38.003+05	2026-08-03 15:40:38.003+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-06	High	CVE-2025-12011, CVE-2025-12012, CVE-2025-11698	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13619	186	CPCI85 Central Processing/Communication	\N	N	\N	\N	2026-08-03 15:40:38.008+05	2026-08-03 15:40:38.008+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-05	High	CVE-2026-54798, CVE-2026-54799, CVE-2026-54800, CVE-2026-54801	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13620	186	Productivity Suite	\N	N	\N	\N	2026-08-03 15:40:38.013+05	2026-08-03 15:40:38.013+05	\N	\N	AutomationDirect	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-04	High	CVE-2026-60063, CVE-2026-61389, CVE-2026-60140, CVE-2026-57896, CVE-2026-60073, CVE-2026-61378	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13621	186	Core Flight System (cFS) Health & Safety (HS) Application	\N	N	\N	\N	2026-08-03 15:40:38.017+05	2026-08-03 15:40:38.017+05	\N	\N	NASA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-03	High	CVE-2026-15352	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13622	186	1756-EN3	\N	N	\N	\N	2026-08-03 15:40:38.021+05	2026-08-03 15:40:38.021+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-02	High	CVE-2026-9653	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13623	186	Arena	\N	N	\N	\N	2026-08-03 15:40:38.027+05	2026-08-03 15:40:38.027+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-197-01	High	CVE-2026-8085, CVE-2026-8312, CVE-2026-8313, CVE-2026-8314	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13624	186	1715-AENTR EtherNet/IP Adapter	\N	N	\N	\N	2026-08-03 15:40:38.032+05	2026-08-03 15:40:38.032+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-195-04	Critical	CVE-2026-10577	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13625	186	T-MAC Plus	\N	N	\N	\N	2026-08-03 15:40:38.038+05	2026-08-03 15:40:38.038+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-195-03	Critical	CVE-2025-14771, CVE-2025-14772, CVE-2025-14773, CVE-2025-14774	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13626	186	Ability Edgenius	\N	N	\N	\N	2026-08-03 15:40:38.043+05	2026-08-03 15:40:38.043+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-195-02	High	CVE-2026-31431	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13627	186	Control Builder A	\N	N	\N	\N	2026-08-03 15:40:38.049+05	2026-08-03 15:40:38.049+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-26-195-01	Medium	CVE-2025-13162	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13628	186	Easergy MiCOM P14x	\N	N	\N	\N	2026-08-03 15:40:38.055+05	2026-08-03 15:40:38.055+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-03	Medium	CVE-2026-4832	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13629	186	PowerChute™ Serial Shutdown	\N	N	\N	\N	2026-08-03 15:40:38.061+05	2026-08-03 15:40:38.061+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-02	Medium	CVE-2026-2399, CVE-2026-2404, CVE-2026-2402, CVE-2026-2405, CVE-2026-2403, CVE-2026-2400, CVE-2026-2401	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13630	186	OpenPLC	\N	N	\N	\N	2026-08-03 15:40:38.067+05	2026-08-03 15:40:38.067+05	\N	\N	OpenPLC	https://www.cisa.gov/news-events/ics-advisories/icsa-26-190-01	Critical	CVE-2026-14480	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13631	186	PortServer TS	\N	N	\N	\N	2026-08-03 15:40:38.072+05	2026-08-03 15:40:38.072+05	\N	\N	Digi International	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-07	Medium	CVE-2026-12352, CVE-2026-12948	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13632	186	Proteus	\N	N	\N	\N	2026-08-03 15:40:38.077+05	2026-08-03 15:40:38.077+05	\N	\N	Labcenter Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-06	High	CVE-2026-42953, CVE-2026-49033, CVE-2026-42958	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13633	186	RUGGEDCOM RST2428P (6GK6242-6PA00)	\N	N	\N	\N	2026-08-03 15:40:38.081+05	2026-08-03 15:40:38.081+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-05	Critical	CVE-2025-1352, CVE-2025-1376, CVE-2025-6052, CVE-2025-6141, CVE-2025-6170, CVE-2025-7039, CVE-2025-8732, CVE-2025-9086, CVE-2025-9230, CVE-2025-9231, CVE-2025-9232, CVE-2025-10966, CVE-2025-13465, CVE-2025-13601, CVE-2025-39913, CVE-2025-40214, CVE-2025-40248, CVE-2025-40250, CVE-2025-40251, CVE-2025-40252, CVE-2025-40254, CVE-2025-40257, CVE-2025-40258, CVE-2025-40261, CVE-2025-40262, CVE-2025-40263, CVE-2025-40264, CVE-2025-40271, CVE-2025-40278, CVE-2025-40280, CVE-2025-40281, CVE-2025-40345, CVE-2025-46394, CVE-2025-49794, CVE-2025-49795, CVE-2025-49796, CVE-2025-60876, CVE-2025-66035, CVE-2025-66382, CVE-2025-66412, CVE-2025-69720, CVE-2025-71185, CVE-2025-71186, CVE-2025-71188, CVE-2025-71189, CVE-2025-71190, CVE-2025-71191, CVE-2026-1484, CVE-2026-1489, CVE-2026-3784, CVE-2026-22610, CVE-2026-22976, CVE-2026-22977, CVE-2026-23025, CVE-2026-23026, CVE-2026-23030, CVE-2026-23031, CVE-2026-23032, CVE-2026-23033, CVE-2026-23037, CVE-2026-23038, CVE-2026-23111, CVE-2026-23112, CVE-2026-23220, CVE-2026-23222, CVE-2026-23228, CVE-2026-23229, CVE-2026-23230, CVE-2026-23231, CVE-2026-23236, CVE-2026-23238, CVE-2026-24515, CVE-2026-25210, CVE-2026-26157, CVE-2026-26158, CVE-2026-35535, CVE-2026-41918	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13634	186	Mendix Studio Pro 10.11	\N	N	\N	\N	2026-08-03 15:40:38.087+05	2026-08-03 15:40:38.087+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-04	Medium	CVE-2026-48192	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13635	186	Hitachi Energy e-mesh EMS	\N	N	\N	\N	2026-08-03 15:40:38.093+05	2026-08-03 15:40:38.093+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-03	High	CVE-2026-42945	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13636	186	PROMOD V	\N	N	\N	\N	2026-08-03 15:40:38.098+05	2026-08-03 15:40:38.098+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-02	High	CVE-2026-10763	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13637	186	Le Circuit Electrique charging station backend	\N	N	\N	\N	2026-08-03 15:40:38.104+05	2026-08-03 15:40:38.104+05	\N	\N	Hydro-Québec	https://www.cisa.gov/news-events/ics-advisories/icsa-26-188-01	Critical	CVE-2026-20744, CVE-2026-42952, CVE-2026-44383	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13638	186	Home Firmware	\N	N	\N	\N	2026-08-03 15:40:38.109+05	2026-08-03 15:40:38.109+05	\N	\N	Gardyn	https://www.cisa.gov/news-events/ics-advisories/icsa-26-183-03	Critical	CVE-2026-13768, CVE-2026-55726, CVE-2026-54477	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13639	186	CW0057 Reaction Wheel	\N	N	\N	\N	2026-08-03 15:40:38.114+05	2026-08-03 15:40:38.114+05	\N	\N	CubeSpace	https://www.cisa.gov/news-events/ics-advisories/icsa-26-183-02	Medium	CVE-2026-13743	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
13640	186	Evolution iQ‑Series terminals	\N	N	\N	\N	2026-08-03 15:40:38.12+05	2026-08-03 15:40:38.12+05	\N	\N	ST Engineering iDirect	https://www.cisa.gov/news-events/ics-advisories/icsa-26-183-01	High	CVE-2026-38059, CVE-2026-38057	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	[]	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: sheet_responses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sheet_responses (id, team_sheet_id, original_entry_id, status, current_status, deployed_in_ke, vendor_contact_date, patching_est_release_date, implementation_date, estimated_completion_date, vendor_contacted, compensatory_controls_provided, compensatory_controls_details, estimated_time, comments, updated_by, created_at, updated_at, site, sites, completion_notes, patch_applied_date) FROM stdin;
10171	975	13324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10172	975	13325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10173	975	13326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
8876	912	13138	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	76	2026-07-27 00:21:50.012+05	2026-07-29 11:43:05.784147+05	\N	[]	\N	\N
10174	975	13327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10175	975	13328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10176	975	13329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10177	975	13330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10178	975	13331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10179	975	13332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10180	975	13333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10181	975	13334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10182	975	13335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10183	975	13336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10184	975	13337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10185	975	13338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10186	975	13339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10187	975	13340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10188	975	13341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10189	975	13342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10190	975	13343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10191	975	13344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10192	975	13345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10193	975	13346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10194	975	13347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10195	975	13348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10196	975	13349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10197	975	13350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10198	975	13351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10199	975	13352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10200	975	13353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10201	975	13354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10202	975	13355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10203	975	13356	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10204	975	13357	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10205	975	13358	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10206	975	13359	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10207	975	13360	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10208	975	13361	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10209	975	13362	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10210	975	13363	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.279+05	2026-08-03 11:25:26.279+05	\N	[]	\N	\N
10211	976	13324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10212	976	13325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10213	976	13326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10214	976	13327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10215	976	13328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10216	976	13329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10217	976	13330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10218	976	13331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10219	976	13332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10220	976	13333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10221	976	13334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10222	976	13335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10223	976	13336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10224	976	13337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10225	976	13338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10226	976	13339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10227	976	13340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10228	976	13341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10229	976	13342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10230	976	13343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10231	976	13344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10232	976	13345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10233	976	13346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10234	976	13347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10235	976	13348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10236	976	13349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10237	976	13350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10238	976	13351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10239	976	13352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10240	976	13353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10241	976	13354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10242	976	13355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10243	976	13356	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10244	976	13357	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10245	976	13358	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10246	976	13359	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10247	976	13360	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10248	976	13361	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10249	976	13362	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10250	976	13363	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.307+05	2026-08-03 11:25:26.307+05	\N	[]	\N	\N
10251	977	13324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10252	977	13325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10253	977	13326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10254	977	13327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10255	977	13328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10256	977	13329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10257	977	13330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10258	977	13331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10259	977	13332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10260	977	13333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10261	977	13334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10262	977	13335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10263	977	13336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10264	977	13337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10265	977	13338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10266	977	13339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10267	977	13340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10268	977	13341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10269	977	13342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10270	977	13343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10271	977	13344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10272	977	13345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10273	977	13346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10274	977	13347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10275	977	13348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10276	977	13349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10277	977	13350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10278	977	13351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10279	977	13352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10280	977	13353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10281	977	13354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10282	977	13355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10283	977	13356	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10284	977	13357	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10285	977	13358	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10286	977	13359	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10287	977	13360	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10288	977	13361	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10289	977	13362	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10290	977	13363	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.324+05	2026-08-03 11:25:26.324+05	\N	[]	\N	\N
10331	979	13324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10332	979	13325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10333	979	13326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10334	979	13327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10335	979	13328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10336	979	13329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10337	979	13330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10338	979	13331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10339	979	13332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10340	979	13333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10341	979	13334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10342	979	13335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10343	979	13336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10344	979	13337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10292	978	13325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.569088+05	\N	{}	\N	\N
10293	978	13326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.571778+05	\N	{}	\N	\N
10294	978	13327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.573827+05	\N	{}	\N	\N
10295	978	13328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.576336+05	\N	{}	\N	\N
10296	978	13329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.579041+05	\N	{}	\N	\N
10297	978	13330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.581352+05	\N	{}	\N	\N
10298	978	13331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.583463+05	\N	{}	\N	\N
10299	978	13332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.58643+05	\N	{}	\N	\N
10300	978	13333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.589189+05	\N	{}	\N	\N
10301	978	13334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.591291+05	\N	{}	\N	\N
10302	978	13335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.593797+05	\N	{}	\N	\N
10303	978	13336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.596218+05	\N	{}	\N	\N
10304	978	13337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.598228+05	\N	{}	\N	\N
10305	978	13338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.600482+05	\N	{}	\N	\N
10306	978	13339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.602699+05	\N	{}	\N	\N
10307	978	13340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.605586+05	\N	{}	\N	\N
10308	978	13341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.60754+05	\N	{}	\N	\N
10309	978	13342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.609528+05	\N	{}	\N	\N
10311	978	13344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.614732+05	\N	{}	\N	\N
10312	978	13345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.616751+05	\N	{}	\N	\N
10313	978	13346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.618736+05	\N	{}	\N	\N
10314	978	13347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.621232+05	\N	{}	\N	\N
10315	978	13348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.623133+05	\N	{}	\N	\N
10316	978	13349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.625674+05	\N	{}	\N	\N
10317	978	13350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.628443+05	\N	{}	\N	\N
10318	978	13351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.630818+05	\N	{}	\N	\N
10319	978	13352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.63298+05	\N	{}	\N	\N
10320	978	13353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.634995+05	\N	{}	\N	\N
10321	978	13354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.637075+05	\N	{}	\N	\N
10322	978	13355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.639103+05	\N	{}	\N	\N
10323	978	13356	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.640918+05	\N	{}	\N	\N
10324	978	13357	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.643872+05	\N	{}	\N	\N
10325	978	13358	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.64614+05	\N	{}	\N	\N
10326	978	13359	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.648127+05	\N	{}	\N	\N
10327	978	13360	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.650078+05	\N	{}	\N	\N
10328	978	13361	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.652118+05	\N	{}	\N	\N
10329	978	13362	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.654183+05	\N	{}	\N	\N
10330	978	13363	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.65607+05	\N	{}	\N	\N
10345	979	13338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10346	979	13339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10347	979	13340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10348	979	13341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10349	979	13342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10350	979	13343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10351	979	13344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10352	979	13345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10353	979	13346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10354	979	13347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10355	979	13348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10356	979	13349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10357	979	13350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10358	979	13351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10359	979	13352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10360	979	13353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10361	979	13354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10362	979	13355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10363	979	13356	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10364	979	13357	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10365	979	13358	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10366	979	13359	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10367	979	13360	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10368	979	13361	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10369	979	13362	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10370	979	13363	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.356+05	2026-08-03 11:25:26.356+05	\N	[]	\N	\N
10371	980	13324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10372	980	13325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10373	980	13326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10374	980	13327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10375	980	13328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10376	980	13329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10377	980	13330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10378	980	13331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10379	980	13332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10380	980	13333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10381	980	13334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10382	980	13335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10383	980	13336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10384	980	13337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10385	980	13338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10386	980	13339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10387	980	13340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10388	980	13341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10389	980	13342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10390	980	13343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10391	980	13344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10392	980	13345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10393	980	13346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10394	980	13347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10395	980	13348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10396	980	13349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10397	980	13350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10398	980	13351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10399	980	13352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10400	980	13353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10401	980	13354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10402	980	13355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10403	980	13356	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10404	980	13357	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10405	980	13358	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10406	980	13359	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10407	980	13360	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10408	980	13361	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10409	980	13362	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10410	980	13363	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.371+05	2026-08-03 11:25:26.371+05	\N	[]	\N	\N
10411	981	13324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10412	981	13325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10413	981	13326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10414	981	13327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10415	981	13328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10416	981	13329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10417	981	13330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10418	981	13331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10419	981	13332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10420	981	13333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10421	981	13334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10422	981	13335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10423	981	13336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10424	981	13337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10425	981	13338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10426	981	13339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10427	981	13340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10428	981	13341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10429	981	13342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10430	981	13343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10431	981	13344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
9070	917	13157	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
13700	1087	13829	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13701	1087	13830	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13702	1087	13831	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13703	1087	13832	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13704	1087	13833	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13705	1087	13834	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13706	1087	13835	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13707	1087	13836	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13708	1087	13837	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13709	1087	13838	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13710	1087	13839	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13711	1087	13840	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13712	1087	13841	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13713	1087	13842	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13714	1087	13843	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13715	1087	13844	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13716	1087	13845	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13717	1087	13846	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13718	1087	13847	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13719	1087	13848	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13720	1087	13849	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13721	1087	13850	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13722	1087	13851	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13723	1087	13852	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13724	1087	13853	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13725	1087	13854	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13726	1087	13855	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13727	1087	13856	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13728	1087	13857	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13729	1087	13858	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13730	1087	13859	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13731	1087	13860	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13732	1087	13861	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13733	1087	13862	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13734	1087	13863	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13735	1087	13864	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13736	1087	13865	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13737	1087	13866	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13738	1087	13867	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13739	1087	13868	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13740	1087	13869	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13741	1087	13870	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13742	1087	13871	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13743	1087	13872	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13744	1087	13873	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13745	1087	13874	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13746	1087	13875	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13747	1087	13876	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13748	1087	13877	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13749	1087	13878	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13750	1087	13879	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13751	1087	13880	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13752	1087	13881	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13753	1087	13882	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13754	1087	13883	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13755	1087	13884	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13756	1087	13885	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13757	1087	13886	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13758	1087	13887	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13759	1087	13888	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.597+05	2026-08-04 17:21:29.597+05	\N	[]	\N	\N
13760	1088	13828	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13761	1088	13829	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13762	1088	13830	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13763	1088	13831	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13764	1088	13832	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13765	1088	13833	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13766	1088	13834	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13767	1088	13835	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13768	1088	13836	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13769	1088	13837	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13770	1088	13838	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13771	1088	13839	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13772	1088	13840	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13773	1088	13841	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13774	1088	13842	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13775	1088	13843	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13776	1088	13844	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13777	1088	13845	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13778	1088	13846	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13779	1088	13847	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13780	1088	13848	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13781	1088	13849	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13782	1088	13850	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13783	1088	13851	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13784	1088	13852	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13785	1088	13853	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13786	1088	13854	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
9167	920	13173	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
13787	1088	13855	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13788	1088	13856	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13789	1088	13857	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13790	1088	13858	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13791	1088	13859	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13792	1088	13860	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13793	1088	13861	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13794	1088	13862	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13795	1088	13863	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13796	1088	13864	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13797	1088	13865	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13798	1088	13866	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13799	1088	13867	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13800	1088	13868	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13801	1088	13869	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13802	1088	13870	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13803	1088	13871	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13804	1088	13872	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13805	1088	13873	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13806	1088	13874	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13807	1088	13875	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13808	1088	13876	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13809	1088	13877	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13810	1088	13878	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13811	1088	13879	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13812	1088	13880	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13813	1088	13881	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13814	1088	13882	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13815	1088	13883	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13816	1088	13884	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13817	1088	13885	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13818	1088	13886	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13819	1088	13887	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13820	1088	13888	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.617+05	2026-08-04 17:21:29.617+05	\N	[]	\N	\N
13821	1089	13828	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13822	1089	13829	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13823	1089	13830	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13824	1089	13831	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13825	1089	13832	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13826	1089	13833	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13827	1089	13834	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13828	1089	13835	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13829	1089	13836	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13830	1089	13837	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13831	1089	13838	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13832	1089	13839	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13833	1089	13840	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13834	1089	13841	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13835	1089	13842	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13836	1089	13843	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13837	1089	13844	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13838	1089	13845	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13839	1089	13846	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13840	1089	13847	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13841	1089	13848	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13842	1089	13849	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13843	1089	13850	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13844	1089	13851	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13845	1089	13852	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13846	1089	13853	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13847	1089	13854	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13848	1089	13855	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13849	1089	13856	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13850	1089	13857	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13851	1089	13858	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13852	1089	13859	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13853	1089	13860	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13854	1089	13861	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13855	1089	13862	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13856	1089	13863	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13857	1089	13864	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13858	1089	13865	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13859	1089	13866	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13860	1089	13867	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13861	1089	13868	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13862	1089	13869	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13863	1089	13870	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13864	1089	13871	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13865	1089	13872	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13866	1089	13873	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13867	1089	13874	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13868	1089	13875	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13869	1089	13876	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13870	1089	13877	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13871	1089	13878	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13872	1089	13879	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13873	1089	13880	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
9264	922	13178	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
13874	1089	13881	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13875	1089	13882	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13876	1089	13883	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13877	1089	13884	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13878	1089	13885	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13879	1089	13886	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13880	1089	13887	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13881	1089	13888	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.659+05	2026-08-04 17:21:29.659+05	\N	[]	\N	\N
13901	1090	13847	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13902	1090	13848	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13903	1090	13849	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13904	1090	13850	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13905	1090	13851	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13906	1090	13852	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13907	1090	13853	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13908	1090	13854	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13909	1090	13855	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13910	1090	13856	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13911	1090	13857	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13912	1090	13858	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13913	1090	13859	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13914	1090	13860	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13915	1090	13861	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13916	1090	13862	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13917	1090	13863	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13918	1090	13864	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13919	1090	13865	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13920	1090	13866	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13921	1090	13867	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13922	1090	13868	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13923	1090	13869	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13924	1090	13870	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13925	1090	13871	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13926	1090	13872	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13927	1090	13873	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13928	1090	13874	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13929	1090	13875	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13930	1090	13876	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13931	1090	13877	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13932	1090	13878	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13933	1090	13879	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13934	1090	13880	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13935	1090	13881	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13936	1090	13882	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13937	1090	13883	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13938	1090	13884	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13939	1090	13885	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13940	1090	13886	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13941	1090	13887	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13942	1090	13888	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.69+05	2026-08-04 17:21:29.69+05	\N	[]	\N	\N
13943	1091	13828	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13944	1091	13829	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
10432	981	13345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10433	981	13346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10434	981	13347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10435	981	13348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10436	981	13349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10437	981	13350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10438	981	13351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10439	981	13352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
13900	1090	13846	New	New	Y	\N	\N	\N	\N	N	Y	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 12:11:12.932105+05	\N	[]	\N	\N
13884	1090	13830	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	71	2026-08-04 17:21:29.69+05	2026-08-06 10:05:19.0509+05	\N	[]	\N	\N
13883	1090	13829	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.21136+05	\N	[]	\N	\N
13885	1090	13831	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	71	2026-08-04 17:21:29.69+05	2026-08-06 10:03:24.711554+05	\N	[]	\N	\N
13886	1090	13832	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.318154+05	\N	[]	\N	\N
13887	1090	13833	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.348564+05	\N	[]	\N	\N
13888	1090	13834	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.378601+05	\N	[]	\N	\N
13889	1090	13835	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.410218+05	\N	[]	\N	\N
13890	1090	13836	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.443385+05	\N	[]	\N	\N
8877	912	13139	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
13891	1090	13837	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.476105+05	\N	[]	\N	\N
13892	1090	13838	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.50882+05	\N	[]	\N	\N
8878	912	13140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8879	912	13141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8880	912	13142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8881	912	13143	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8882	912	13144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8883	912	13145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8884	912	13146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8885	912	13147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
13893	1090	13839	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.543067+05	\N	[]	\N	\N
13894	1090	13840	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.576818+05	\N	[]	\N	\N
13895	1090	13841	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.608655+05	\N	[]	\N	\N
13897	1090	13843	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.672913+05	\N	[]	\N	\N
13898	1090	13844	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.701911+05	\N	[]	\N	\N
13899	1090	13845	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.731881+05	\N	[]	\N	\N
8886	912	13148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8887	912	13149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8888	912	13150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8889	912	13151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8890	912	13152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8891	912	13153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8892	912	13154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8893	912	13155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8894	912	13156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8895	912	13157	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8896	912	13158	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8897	912	13159	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8898	912	13160	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8899	912	13161	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8900	912	13162	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8901	912	13163	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8902	912	13164	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8903	912	13165	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8904	912	13166	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8905	912	13167	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8906	912	13168	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8907	912	13169	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8908	912	13170	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8909	912	13171	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8910	912	13172	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.012+05	2026-07-27 00:21:50.012+05	\N	[]	\N	\N
8911	913	13138	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8912	913	13139	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8913	913	13140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8914	913	13141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8915	913	13142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8916	913	13143	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8917	913	13144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8918	913	13145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8919	913	13146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8920	913	13147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8921	913	13148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8922	913	13149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8923	913	13150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8924	913	13151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8925	913	13152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8926	913	13153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8927	913	13154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8928	913	13155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8929	913	13156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8930	913	13157	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8931	913	13158	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8932	913	13159	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8933	913	13160	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8934	913	13161	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8935	913	13162	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8936	913	13163	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8937	913	13164	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8938	913	13165	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8939	913	13166	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8940	913	13167	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8941	913	13168	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8942	913	13169	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8943	913	13170	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8944	913	13171	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8945	913	13172	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.027+05	2026-07-27 00:21:50.027+05	\N	[]	\N	\N
8947	914	13139	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8948	914	13140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8949	914	13141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8950	914	13142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8951	914	13143	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8952	914	13144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8953	914	13145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8954	914	13146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8955	914	13147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8956	914	13148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8957	914	13149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8958	914	13150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8959	914	13151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8960	914	13152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8961	914	13153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8962	914	13154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8963	914	13155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8964	914	13156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8965	914	13157	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8966	914	13158	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8967	914	13159	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8968	914	13160	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8969	914	13161	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8970	914	13162	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8971	914	13163	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8972	914	13164	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8973	914	13165	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8974	914	13166	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8975	914	13167	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8976	914	13168	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8977	914	13169	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8978	914	13170	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8979	914	13171	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
8980	914	13172	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.034+05	2026-07-27 00:21:50.034+05	\N	[]	\N	\N
13945	1091	13830	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13946	1091	13831	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13947	1091	13832	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13948	1091	13833	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13949	1091	13834	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13950	1091	13835	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13951	1091	13836	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13952	1091	13837	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13953	1091	13838	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13954	1091	13839	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13955	1091	13840	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13956	1091	13841	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13957	1091	13842	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13958	1091	13843	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13959	1091	13844	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13960	1091	13845	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13961	1091	13846	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13962	1091	13847	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13963	1091	13848	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13964	1091	13849	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13965	1091	13850	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13966	1091	13851	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13967	1091	13852	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13968	1091	13853	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13969	1091	13854	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13970	1091	13855	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13971	1091	13856	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13972	1091	13857	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13973	1091	13858	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13974	1091	13859	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13975	1091	13860	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13976	1091	13861	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13977	1091	13862	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13978	1091	13863	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
9016	916	13138	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9017	916	13139	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9018	916	13140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9019	916	13141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9020	916	13142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9021	916	13143	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9022	916	13144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9023	916	13145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9024	916	13146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9025	916	13147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9026	916	13148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9027	916	13149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9028	916	13150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9029	916	13151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9030	916	13152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9031	916	13153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9032	916	13154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9033	916	13155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9034	916	13156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9035	916	13157	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9036	916	13158	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9037	916	13159	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9038	916	13160	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9039	916	13161	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9040	916	13162	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9041	916	13163	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9042	916	13164	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9043	916	13165	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9044	916	13166	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9045	916	13167	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9046	916	13168	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9047	916	13169	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9048	916	13170	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9049	916	13171	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9050	916	13172	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.046+05	2026-07-27 00:21:50.046+05	\N	[]	\N	\N
9051	917	13138	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9052	917	13139	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9053	917	13140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9054	917	13141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9055	917	13142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9056	917	13143	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9057	917	13144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9058	917	13145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9059	917	13146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9060	917	13147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9061	917	13148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9062	917	13149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
8983	915	13140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9063	917	13150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9064	917	13151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9065	917	13152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9066	917	13153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9067	917	13154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9068	917	13155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9069	917	13156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9071	917	13158	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9072	917	13159	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9073	917	13160	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9074	917	13161	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9075	917	13162	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9076	917	13163	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9077	917	13164	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9078	917	13165	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9079	917	13166	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9080	917	13167	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9081	917	13168	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9082	917	13169	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9083	917	13170	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9084	917	13171	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9085	917	13172	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.052+05	2026-07-27 00:21:50.052+05	\N	[]	\N	\N
9086	918	13138	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9087	918	13139	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9088	918	13140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9089	918	13141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9090	918	13142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9091	918	13143	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9092	918	13144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9093	918	13145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9094	918	13146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9095	918	13147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9096	918	13148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9097	918	13149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9098	918	13150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9099	918	13151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9100	918	13152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9101	918	13153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9102	918	13154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9103	918	13155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9104	918	13156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9105	918	13157	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9106	918	13158	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9107	918	13159	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9108	918	13160	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9109	918	13161	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9110	918	13162	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9111	918	13163	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9112	918	13164	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9113	918	13165	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9114	918	13166	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9115	918	13167	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9116	918	13168	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9117	918	13169	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9118	918	13170	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9119	918	13171	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9120	918	13172	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.058+05	2026-07-27 00:21:50.058+05	\N	[]	\N	\N
9122	919	13174	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9123	919	13175	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9124	919	13176	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9125	919	13177	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9126	919	13178	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9127	919	13179	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9128	919	13180	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9129	919	13181	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9130	919	13182	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9131	919	13183	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9132	919	13184	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9133	919	13185	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9134	919	13186	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9135	919	13187	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9136	919	13188	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9137	919	13189	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9138	919	13190	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9139	919	13191	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9140	919	13192	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9141	919	13193	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9142	919	13194	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9143	919	13195	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9144	919	13196	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9145	919	13197	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9146	919	13198	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9147	919	13199	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9148	919	13200	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9149	919	13201	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9150	919	13202	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9151	919	13203	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9152	919	13204	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9153	919	13205	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9154	919	13206	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9155	919	13207	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9156	919	13208	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9157	919	13209	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9158	919	13210	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9159	919	13211	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9160	919	13212	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9161	919	13213	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9162	919	13214	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9163	919	13215	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9164	919	13216	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9165	919	13217	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9166	919	13218	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9168	920	13174	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9169	920	13175	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9170	920	13176	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9171	920	13177	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9172	920	13178	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9173	920	13179	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9174	920	13180	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9175	920	13181	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9176	920	13182	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9177	920	13183	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9178	920	13184	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9179	920	13185	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9180	920	13186	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9181	920	13187	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9182	920	13188	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9183	920	13189	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9184	920	13190	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9185	920	13191	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9186	920	13192	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9187	920	13193	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9188	920	13194	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9189	920	13195	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9190	920	13196	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9191	920	13197	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9192	920	13198	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9193	920	13199	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9194	920	13200	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9195	920	13201	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9196	920	13202	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9197	920	13203	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9198	920	13204	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9199	920	13205	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9200	920	13206	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9201	920	13207	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9202	920	13208	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9203	920	13209	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9204	920	13210	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9205	920	13211	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9206	920	13212	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9207	920	13213	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9208	920	13214	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9209	920	13215	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9210	920	13216	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9211	920	13217	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9212	920	13218	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.958+05	2026-07-27 00:22:02.958+05	\N	[]	\N	\N
9213	921	13173	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9214	921	13174	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9215	921	13175	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9216	921	13176	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9217	921	13177	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9218	921	13178	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9219	921	13179	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9220	921	13180	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9221	921	13181	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9222	921	13182	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9223	921	13183	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9224	921	13184	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9225	921	13185	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9226	921	13186	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9227	921	13187	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9228	921	13188	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9229	921	13189	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9230	921	13190	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9231	921	13191	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9232	921	13192	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9233	921	13193	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9234	921	13194	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9235	921	13195	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9236	921	13196	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9237	921	13197	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9238	921	13198	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9239	921	13199	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9240	921	13200	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9241	921	13201	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9242	921	13202	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9243	921	13203	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9244	921	13204	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9245	921	13205	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9246	921	13206	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9247	921	13207	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9248	921	13208	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9249	921	13209	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9250	921	13210	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9251	921	13211	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9252	921	13212	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9253	921	13213	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9254	921	13214	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9255	921	13215	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9256	921	13216	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9257	921	13217	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
9258	921	13218	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.966+05	2026-07-27 00:22:02.966+05	\N	[]	\N	\N
10440	981	13353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
9261	922	13175	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9262	922	13176	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9263	922	13177	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9265	922	13179	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9266	922	13180	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9267	922	13181	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9268	922	13182	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9269	922	13183	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9270	922	13184	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9271	922	13185	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9272	922	13186	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9273	922	13187	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9274	922	13188	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9275	922	13189	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9276	922	13190	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9277	922	13191	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9278	922	13192	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9279	922	13193	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9280	922	13194	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9281	922	13195	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9282	922	13196	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9283	922	13197	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9284	922	13198	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9285	922	13199	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9286	922	13200	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9287	922	13201	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9288	922	13202	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9290	922	13204	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9291	922	13205	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9292	922	13206	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9293	922	13207	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9294	922	13208	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9295	922	13209	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9296	922	13210	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9297	922	13211	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9298	922	13212	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9299	922	13213	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9300	922	13214	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9301	922	13215	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9302	922	13216	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9303	922	13217	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9304	922	13218	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.972+05	2026-07-27 00:22:02.972+05	\N	[]	\N	\N
9305	923	13173	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9306	923	13174	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9307	923	13175	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9308	923	13176	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9309	923	13177	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9310	923	13178	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9311	923	13179	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9312	923	13180	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9313	923	13181	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9314	923	13182	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9315	923	13183	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9316	923	13184	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9317	923	13185	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9318	923	13186	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9319	923	13187	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9320	923	13188	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9321	923	13189	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9322	923	13190	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9323	923	13191	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9324	923	13192	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9325	923	13193	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9326	923	13194	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9327	923	13195	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9328	923	13196	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9329	923	13197	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9330	923	13198	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9331	923	13199	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9332	923	13200	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9333	923	13201	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9334	923	13202	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9335	923	13203	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9336	923	13204	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9337	923	13205	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9338	923	13206	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9339	923	13207	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9340	923	13208	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9341	923	13209	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9342	923	13210	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9343	923	13211	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9344	923	13212	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9345	923	13213	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9346	923	13214	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9347	923	13215	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9348	923	13216	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9349	923	13217	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9350	923	13218	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.982+05	2026-07-27 00:22:02.982+05	\N	[]	\N	\N
9351	924	13173	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9352	924	13174	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9353	924	13175	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9354	924	13176	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9355	924	13177	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9356	924	13178	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9357	924	13179	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9358	924	13180	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9359	924	13181	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9360	924	13182	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9361	924	13183	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9362	924	13184	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9363	924	13185	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9364	924	13186	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9365	924	13187	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9366	924	13188	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9367	924	13189	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9368	924	13190	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9369	924	13191	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9370	924	13192	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9371	924	13193	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9372	924	13194	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9373	924	13195	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9374	924	13196	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9375	924	13197	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9376	924	13198	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9377	924	13199	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9378	924	13200	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9379	924	13201	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9380	924	13202	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9381	924	13203	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9382	924	13204	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9383	924	13205	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9384	924	13206	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9385	924	13207	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9386	924	13208	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9387	924	13209	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9388	924	13210	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9389	924	13211	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9390	924	13212	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9391	924	13213	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9392	924	13214	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9393	924	13215	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9394	924	13216	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9395	924	13217	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9396	924	13218	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.993+05	2026-07-27 00:22:02.993+05	\N	[]	\N	\N
9397	925	13173	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9398	925	13174	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9399	925	13175	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9400	925	13176	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9401	925	13177	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9402	925	13178	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9403	925	13179	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9404	925	13180	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9405	925	13181	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9406	925	13182	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9407	925	13183	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9408	925	13184	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9409	925	13185	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9410	925	13186	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9411	925	13187	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9412	925	13188	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9413	925	13189	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9414	925	13190	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9415	925	13191	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9416	925	13192	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9417	925	13193	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9418	925	13194	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9419	925	13195	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9420	925	13196	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9421	925	13197	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9422	925	13198	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9423	925	13199	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9424	925	13200	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9425	925	13201	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9426	925	13202	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9427	925	13203	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9428	925	13204	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9429	925	13205	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9430	925	13206	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9431	925	13207	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9432	925	13208	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9433	925	13209	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9434	925	13210	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9435	925	13211	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9436	925	13212	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9437	925	13213	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9438	925	13214	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9439	925	13215	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9440	925	13216	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9441	925	13217	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
9442	925	13218	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:03.003+05	2026-07-27 00:22:03.003+05	\N	[]	\N	\N
8946	914	13138	New	In Progress	Y	\N	\N	\N	\N	N	N	\N	\N	\N	85	2026-07-27 00:21:50.034+05	2026-07-27 00:32:12.023617+05	\N	[]	\N	\N
9121	919	13173	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:22:02.943+05	2026-07-27 00:22:02.943+05	\N	[]	\N	\N
9289	922	13203	New	Completed	Y	\N	2026-07-30	2026-07-29	\N	Y	Y	\N	\N	\N	71	2026-07-27 00:22:02.972+05	2026-07-28 11:29:47.661597+05	\N	[]	\N	\N
9259	922	13173	New	N/A	Y	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	71	2026-07-27 00:22:02.972+05	2026-07-29 10:27:59.663749+05	N/A	[]	\N	\N
10441	981	13354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10442	981	13355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10443	981	13356	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10444	981	13357	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10445	981	13358	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10446	981	13359	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10447	981	13360	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10448	981	13361	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10449	981	13362	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
10450	981	13363	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:25:26.385+05	2026-08-03 11:25:26.385+05	\N	[]	\N	\N
13979	1091	13864	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13980	1091	13865	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13981	1091	13866	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13982	1091	13867	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13983	1091	13868	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13984	1091	13869	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13985	1091	13870	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
10983	1010	13440	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10984	1010	13441	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10985	1010	13442	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10986	1010	13443	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10987	1010	13444	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10988	1010	13445	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10989	1010	13446	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10990	1010	13447	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10991	1010	13448	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10992	1010	13449	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10993	1010	13450	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10994	1010	13451	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10995	1010	13452	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10996	1010	13453	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10997	1010	13454	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10998	1010	13455	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
10999	1010	13456	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11000	1010	13457	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11001	1010	13458	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11002	1010	13459	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11003	1010	13460	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11004	1010	13461	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11005	1010	13462	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11006	1010	13463	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11007	1010	13464	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11008	1010	13465	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11009	1010	13466	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11010	1010	13467	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11011	1010	13468	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11012	1010	13469	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11013	1010	13470	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11014	1010	13471	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11015	1010	13472	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11016	1010	13473	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11017	1010	13474	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11018	1010	13475	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11019	1010	13476	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11020	1010	13477	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11021	1010	13478	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11022	1010	13479	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11023	1010	13480	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11024	1010	13481	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11025	1010	13482	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11026	1010	13483	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11027	1010	13484	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11028	1010	13485	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.065+05	2026-08-03 11:42:13.065+05	\N	[]	\N	\N
11029	1011	13440	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11030	1011	13441	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11031	1011	13442	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11032	1011	13443	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11033	1011	13444	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11034	1011	13445	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11035	1011	13446	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11036	1011	13447	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11037	1011	13448	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11038	1011	13449	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11039	1011	13450	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11040	1011	13451	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11041	1011	13452	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11042	1011	13453	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11043	1011	13454	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11044	1011	13455	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11045	1011	13456	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11046	1011	13457	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11047	1011	13458	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11048	1011	13459	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11049	1011	13460	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11050	1011	13461	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11051	1011	13462	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11052	1011	13463	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11053	1011	13464	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11054	1011	13465	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11055	1011	13466	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11056	1011	13467	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11057	1011	13468	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11058	1011	13469	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11059	1011	13470	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11060	1011	13471	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11061	1011	13472	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11062	1011	13473	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11063	1011	13474	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11064	1011	13475	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11065	1011	13476	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11066	1011	13477	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11067	1011	13478	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11068	1011	13479	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11069	1011	13480	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11070	1011	13481	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11071	1011	13482	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11072	1011	13483	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11073	1011	13484	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11074	1011	13485	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.107+05	2026-08-03 11:42:13.107+05	\N	[]	\N	\N
11075	1012	13440	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11076	1012	13441	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11077	1012	13442	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11078	1012	13443	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11079	1012	13444	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11080	1012	13445	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11081	1012	13446	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11082	1012	13447	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11083	1012	13448	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11084	1012	13449	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11085	1012	13450	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11086	1012	13451	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11087	1012	13452	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11088	1012	13453	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11089	1012	13454	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11090	1012	13455	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11091	1012	13456	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11092	1012	13457	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11093	1012	13458	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11094	1012	13459	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11095	1012	13460	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11096	1012	13461	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11097	1012	13462	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11098	1012	13463	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11099	1012	13464	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11100	1012	13465	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11101	1012	13466	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11102	1012	13467	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11103	1012	13468	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11104	1012	13469	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11105	1012	13470	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11106	1012	13471	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11107	1012	13472	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11108	1012	13473	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11109	1012	13474	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11110	1012	13475	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11111	1012	13476	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11112	1012	13477	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11113	1012	13478	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11114	1012	13479	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11115	1012	13480	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11116	1012	13481	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11117	1012	13482	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11118	1012	13483	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11119	1012	13484	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11120	1012	13485	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.122+05	2026-08-03 11:42:13.122+05	\N	[]	\N	\N
11121	1013	13440	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11122	1013	13441	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11123	1013	13442	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11124	1013	13443	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11125	1013	13444	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11126	1013	13445	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11127	1013	13446	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11128	1013	13447	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11129	1013	13448	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11130	1013	13449	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11131	1013	13450	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11132	1013	13451	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11133	1013	13452	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11134	1013	13453	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11135	1013	13454	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11136	1013	13455	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11137	1013	13456	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11138	1013	13457	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11139	1013	13458	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11140	1013	13459	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11141	1013	13460	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11142	1013	13461	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11143	1013	13462	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11144	1013	13463	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11145	1013	13464	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11146	1013	13465	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11147	1013	13466	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11148	1013	13467	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11149	1013	13468	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11150	1013	13469	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11151	1013	13470	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11152	1013	13471	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11153	1013	13472	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11154	1013	13473	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11155	1013	13474	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11156	1013	13475	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11157	1013	13476	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11158	1013	13477	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11159	1013	13478	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11160	1013	13479	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11161	1013	13480	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11162	1013	13481	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11163	1013	13482	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11164	1013	13483	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11165	1013	13484	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11166	1013	13485	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.141+05	2026-08-03 11:42:13.141+05	\N	[]	\N	\N
11167	1014	13440	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11168	1014	13441	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11169	1014	13442	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11170	1014	13443	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11171	1014	13444	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11172	1014	13445	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11173	1014	13446	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11174	1014	13447	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11175	1014	13448	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11176	1014	13449	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11177	1014	13450	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11178	1014	13451	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11179	1014	13452	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11180	1014	13453	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11181	1014	13454	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11182	1014	13455	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11183	1014	13456	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11184	1014	13457	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11185	1014	13458	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11186	1014	13459	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11187	1014	13460	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11188	1014	13461	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11189	1014	13462	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11190	1014	13463	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11191	1014	13464	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11192	1014	13465	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11193	1014	13466	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11194	1014	13467	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11195	1014	13468	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11196	1014	13469	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11197	1014	13470	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11198	1014	13471	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11199	1014	13472	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11200	1014	13473	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11201	1014	13474	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11202	1014	13475	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11203	1014	13476	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11204	1014	13477	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11205	1014	13478	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11206	1014	13479	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11207	1014	13480	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11208	1014	13481	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11209	1014	13482	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11210	1014	13483	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11211	1014	13484	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11212	1014	13485	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.159+05	2026-08-03 11:42:13.159+05	\N	[]	\N	\N
11213	1015	13440	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11214	1015	13441	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11215	1015	13442	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11216	1015	13443	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11217	1015	13444	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11218	1015	13445	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11219	1015	13446	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11220	1015	13447	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11221	1015	13448	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11222	1015	13449	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11223	1015	13450	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11224	1015	13451	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11225	1015	13452	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11226	1015	13453	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11227	1015	13454	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11228	1015	13455	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11229	1015	13456	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11230	1015	13457	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11231	1015	13458	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11232	1015	13459	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11233	1015	13460	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11234	1015	13461	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11235	1015	13462	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11236	1015	13463	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11237	1015	13464	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11238	1015	13465	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11239	1015	13466	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11240	1015	13467	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11241	1015	13468	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11242	1015	13469	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11243	1015	13470	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11244	1015	13471	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11245	1015	13472	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11246	1015	13473	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11247	1015	13474	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11248	1015	13475	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11249	1015	13476	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11250	1015	13477	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11251	1015	13478	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11252	1015	13479	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11253	1015	13480	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11254	1015	13481	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11255	1015	13482	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11256	1015	13483	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11257	1015	13484	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11258	1015	13485	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.176+05	2026-08-03 11:42:13.176+05	\N	[]	\N	\N
11259	1016	13440	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11260	1016	13441	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11261	1016	13442	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11262	1016	13443	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11263	1016	13444	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11264	1016	13445	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11265	1016	13446	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11266	1016	13447	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11267	1016	13448	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11268	1016	13449	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11269	1016	13450	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11270	1016	13451	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11271	1016	13452	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11272	1016	13453	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11273	1016	13454	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11274	1016	13455	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11275	1016	13456	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11276	1016	13457	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11277	1016	13458	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11278	1016	13459	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11279	1016	13460	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11280	1016	13461	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11281	1016	13462	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11282	1016	13463	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11283	1016	13464	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11284	1016	13465	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11285	1016	13466	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11286	1016	13467	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11287	1016	13468	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11288	1016	13469	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11289	1016	13470	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11290	1016	13471	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11291	1016	13472	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11292	1016	13473	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11293	1016	13474	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11294	1016	13475	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11295	1016	13476	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11296	1016	13477	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11297	1016	13478	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11298	1016	13479	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11299	1016	13480	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11300	1016	13481	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11301	1016	13482	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11302	1016	13483	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11303	1016	13484	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
11304	1016	13485	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 11:42:13.192+05	2026-08-03 11:42:13.192+05	\N	[]	\N	\N
13986	1091	13871	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13987	1091	13872	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13988	1091	13873	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13989	1091	13874	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13990	1091	13875	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13991	1091	13876	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13992	1091	13877	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13993	1091	13878	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13994	1091	13879	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13995	1091	13880	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13996	1091	13881	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13997	1091	13882	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13998	1091	13883	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
13999	1091	13884	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
14000	1091	13885	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
14001	1091	13886	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
14002	1091	13887	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
14003	1091	13888	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.705+05	2026-08-04 17:21:29.705+05	\N	[]	\N	\N
14004	1092	13828	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14005	1092	13829	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14006	1092	13830	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14007	1092	13831	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14008	1092	13832	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14009	1092	13833	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14010	1092	13834	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14011	1092	13835	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14012	1092	13836	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14013	1092	13837	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14014	1092	13838	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14015	1092	13839	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14016	1092	13840	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14017	1092	13841	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14018	1092	13842	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14019	1092	13843	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14020	1092	13844	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14021	1092	13845	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14022	1092	13846	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14023	1092	13847	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14024	1092	13848	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14025	1092	13849	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14026	1092	13850	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14027	1092	13851	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14028	1092	13852	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14029	1092	13853	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14030	1092	13854	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14031	1092	13855	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14032	1092	13856	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14033	1092	13857	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14034	1092	13858	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14035	1092	13859	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14036	1092	13860	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14037	1092	13861	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14038	1092	13862	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14039	1092	13863	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14040	1092	13864	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14041	1092	13865	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14042	1092	13866	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14043	1092	13867	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14044	1092	13868	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14045	1092	13869	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14046	1092	13870	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14047	1092	13871	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14048	1092	13872	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14049	1092	13873	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14050	1092	13874	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14051	1092	13875	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14052	1092	13876	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14053	1092	13877	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14054	1092	13878	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14055	1092	13879	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14056	1092	13880	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14057	1092	13881	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14058	1092	13882	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14059	1092	13883	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14060	1092	13884	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14061	1092	13885	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14062	1092	13886	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14063	1092	13887	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14064	1092	13888	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.723+05	2026-08-04 17:21:29.723+05	\N	[]	\N	\N
14065	1093	13828	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14066	1093	13829	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14067	1093	13830	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14068	1093	13831	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14069	1093	13832	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14070	1093	13833	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14071	1093	13834	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14072	1093	13835	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14073	1093	13836	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14074	1093	13837	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14075	1093	13838	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14076	1093	13839	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14077	1093	13840	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14078	1093	13841	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14079	1093	13842	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14080	1093	13843	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14081	1093	13844	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14082	1093	13845	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14083	1093	13846	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14084	1093	13847	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14085	1093	13848	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14086	1093	13849	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14087	1093	13850	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14088	1093	13851	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14089	1093	13852	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14090	1093	13853	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14091	1093	13854	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14092	1093	13855	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14093	1093	13856	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14094	1093	13857	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14095	1093	13858	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14096	1093	13859	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14097	1093	13860	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14098	1093	13861	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14099	1093	13862	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14100	1093	13863	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14101	1093	13864	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14102	1093	13865	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14103	1093	13866	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14104	1093	13867	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14105	1093	13868	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14106	1093	13869	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14107	1093	13870	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14108	1093	13871	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14109	1093	13872	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14110	1093	13873	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14111	1093	13874	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14112	1093	13875	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14113	1093	13876	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14114	1093	13877	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14115	1093	13878	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14116	1093	13879	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14117	1093	13880	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14118	1093	13881	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14119	1093	13882	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14120	1093	13883	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14121	1093	13884	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14122	1093	13885	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14123	1093	13886	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14124	1093	13887	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
14125	1093	13888	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-04 17:21:29.739+05	2026-08-04 17:21:29.739+05	\N	[]	\N	\N
12146	1041	13580	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:18.652989+05	\N	{}	\N	\N
12165	1041	13599	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.087388+05	\N	{}	\N	\N
12172	1041	13606	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.11402+05	\N	{}	\N	\N
12191	1041	13625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.326601+05	\N	{}	\N	\N
13882	1090	13828	New	\N	Y	\N	2026-08-06	\N	\N	Y	Y	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-06 09:42:25.718022+05	\N	[]	\N	\N
13699	1087	13828	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	76	2026-08-04 17:21:29.597+05	2026-08-06 09:57:24.425515+05	\N	[]	\N	\N
15323	1129	14060	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.411+05	2026-08-09 01:02:43.411+05	\N	[]	\N	\N
15324	1129	14061	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.411+05	2026-08-09 01:02:43.411+05	\N	[]	\N	\N
15325	1129	14062	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.411+05	2026-08-09 01:02:43.411+05	\N	[]	\N	\N
15326	1129	14063	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.411+05	2026-08-09 01:02:43.411+05	\N	[]	\N	\N
15327	1129	14064	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.411+05	2026-08-09 01:02:43.411+05	\N	[]	\N	\N
15328	1129	14065	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.411+05	2026-08-09 01:02:43.411+05	\N	[]	\N	\N
15329	1130	14060	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.418+05	2026-08-09 01:02:43.418+05	\N	[]	\N	\N
15330	1130	14061	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.418+05	2026-08-09 01:02:43.418+05	\N	[]	\N	\N
13896	1090	13842	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-04 17:21:29.69+05	2026-08-05 17:51:33.64275+05	\N	[]	\N	\N
10291	978	13324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.558406+05	\N	{}	\N	\N
10310	978	13343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 11:25:26.339+05	2026-08-06 10:34:51.612504+05	\N	{}	\N	\N
15331	1130	14062	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.418+05	2026-08-09 01:02:43.418+05	\N	[]	\N	\N
15332	1130	14063	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.418+05	2026-08-09 01:02:43.418+05	\N	[]	\N	\N
15333	1130	14064	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.418+05	2026-08-09 01:02:43.418+05	\N	[]	\N	\N
15334	1130	14065	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.418+05	2026-08-09 01:02:43.418+05	\N	[]	\N	\N
15335	1131	14060	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.422+05	2026-08-09 01:02:43.422+05	\N	[]	\N	\N
15336	1131	14061	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.422+05	2026-08-09 01:02:43.422+05	\N	[]	\N	\N
15337	1131	14062	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.422+05	2026-08-09 01:02:43.422+05	\N	[]	\N	\N
15338	1131	14063	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.422+05	2026-08-09 01:02:43.422+05	\N	[]	\N	\N
15339	1131	14064	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.422+05	2026-08-09 01:02:43.422+05	\N	[]	\N	\N
15340	1131	14065	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.422+05	2026-08-09 01:02:43.422+05	\N	[]	\N	\N
15341	1132	14060	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.427+05	2026-08-09 01:02:43.427+05	\N	[]	\N	\N
15342	1132	14061	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.427+05	2026-08-09 01:02:43.427+05	\N	[]	\N	\N
15343	1132	14062	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.427+05	2026-08-09 01:02:43.427+05	\N	[]	\N	\N
15344	1132	14063	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.427+05	2026-08-09 01:02:43.427+05	\N	[]	\N	\N
15345	1132	14064	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.427+05	2026-08-09 01:02:43.427+05	\N	[]	\N	\N
15346	1132	14065	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.427+05	2026-08-09 01:02:43.427+05	\N	[]	\N	\N
15347	1133	14060	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.431+05	2026-08-09 01:02:43.431+05	\N	[]	\N	\N
15348	1133	14061	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.431+05	2026-08-09 01:02:43.431+05	\N	[]	\N	\N
15349	1133	14062	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.431+05	2026-08-09 01:02:43.431+05	\N	[]	\N	\N
15350	1133	14063	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.431+05	2026-08-09 01:02:43.431+05	\N	[]	\N	\N
15351	1133	14064	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.431+05	2026-08-09 01:02:43.431+05	\N	[]	\N	\N
15352	1133	14065	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.431+05	2026-08-09 01:02:43.431+05	\N	[]	\N	\N
15353	1134	14060	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.435+05	2026-08-09 01:02:43.435+05	\N	[]	\N	\N
15354	1134	14061	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.435+05	2026-08-09 01:02:43.435+05	\N	[]	\N	\N
15355	1134	14062	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.435+05	2026-08-09 01:02:43.435+05	\N	[]	\N	\N
15356	1134	14063	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.435+05	2026-08-09 01:02:43.435+05	\N	[]	\N	\N
15357	1134	14064	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.435+05	2026-08-09 01:02:43.435+05	\N	[]	\N	\N
15358	1134	14065	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.435+05	2026-08-09 01:02:43.435+05	\N	[]	\N	\N
15359	1135	14060	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.439+05	2026-08-09 01:02:43.439+05	\N	[]	\N	\N
15360	1135	14061	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.439+05	2026-08-09 01:02:43.439+05	\N	[]	\N	\N
15361	1135	14062	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.439+05	2026-08-09 01:02:43.439+05	\N	[]	\N	\N
15362	1135	14063	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.439+05	2026-08-09 01:02:43.439+05	\N	[]	\N	\N
15363	1135	14064	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.439+05	2026-08-09 01:02:43.439+05	\N	[]	\N	\N
15364	1135	14065	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-09 01:02:43.439+05	2026-08-09 01:02:43.439+05	\N	[]	\N	\N
11963	1038	13580	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11964	1038	13581	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11965	1038	13582	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11966	1038	13583	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11967	1038	13584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11968	1038	13585	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11969	1038	13586	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11970	1038	13587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11971	1038	13588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11972	1038	13589	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11973	1038	13590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11974	1038	13591	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11975	1038	13592	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11976	1038	13593	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11977	1038	13594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11978	1038	13595	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11979	1038	13596	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11980	1038	13597	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11981	1038	13598	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11982	1038	13599	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11983	1038	13600	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11984	1038	13601	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11985	1038	13602	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11986	1038	13603	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11987	1038	13604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11988	1038	13605	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11989	1038	13606	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11990	1038	13607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11991	1038	13608	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11992	1038	13609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11993	1038	13610	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11994	1038	13611	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11995	1038	13612	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11996	1038	13613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11997	1038	13614	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11998	1038	13615	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
11999	1038	13616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12000	1038	13617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12001	1038	13618	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12002	1038	13619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12003	1038	13620	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12004	1038	13621	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12005	1038	13622	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12006	1038	13623	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12007	1038	13624	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12008	1038	13625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12009	1038	13626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12010	1038	13627	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12011	1038	13628	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12012	1038	13629	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12013	1038	13630	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12014	1038	13631	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12015	1038	13632	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12016	1038	13633	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12017	1038	13634	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12018	1038	13635	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12019	1038	13636	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12020	1038	13637	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12021	1038	13638	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12022	1038	13639	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12023	1038	13640	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.153+05	2026-08-03 15:40:38.153+05	\N	[]	\N	\N
12024	1039	13580	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12025	1039	13581	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12026	1039	13582	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12027	1039	13583	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12028	1039	13584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12029	1039	13585	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12030	1039	13586	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12031	1039	13587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12032	1039	13588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12033	1039	13589	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12034	1039	13590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12035	1039	13591	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12036	1039	13592	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12037	1039	13593	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12038	1039	13594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12039	1039	13595	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12040	1039	13596	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12041	1039	13597	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12042	1039	13598	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12043	1039	13599	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12044	1039	13600	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12045	1039	13601	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12046	1039	13602	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12047	1039	13603	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12048	1039	13604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12049	1039	13605	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12050	1039	13606	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12051	1039	13607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12052	1039	13608	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12053	1039	13609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12054	1039	13610	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12055	1039	13611	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12056	1039	13612	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12057	1039	13613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12058	1039	13614	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12059	1039	13615	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12060	1039	13616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12061	1039	13617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12062	1039	13618	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12063	1039	13619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12064	1039	13620	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12065	1039	13621	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12066	1039	13622	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12067	1039	13623	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12068	1039	13624	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12069	1039	13625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12070	1039	13626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12071	1039	13627	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12072	1039	13628	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12073	1039	13629	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12074	1039	13630	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12075	1039	13631	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12076	1039	13632	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12077	1039	13633	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12078	1039	13634	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12079	1039	13635	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12080	1039	13636	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12081	1039	13637	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12082	1039	13638	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12083	1039	13639	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12084	1039	13640	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.171+05	2026-08-03 15:40:38.171+05	\N	[]	\N	\N
12085	1040	13580	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12086	1040	13581	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12087	1040	13582	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12088	1040	13583	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12089	1040	13584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12090	1040	13585	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12091	1040	13586	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12092	1040	13587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12093	1040	13588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12094	1040	13589	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12095	1040	13590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12096	1040	13591	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12097	1040	13592	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12098	1040	13593	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12099	1040	13594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12100	1040	13595	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12101	1040	13596	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12102	1040	13597	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12103	1040	13598	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12104	1040	13599	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12105	1040	13600	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12106	1040	13601	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12107	1040	13602	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12108	1040	13603	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12109	1040	13604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12110	1040	13605	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12111	1040	13606	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12112	1040	13607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12113	1040	13608	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12114	1040	13609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12115	1040	13610	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12116	1040	13611	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12117	1040	13612	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12118	1040	13613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12119	1040	13614	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12120	1040	13615	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12121	1040	13616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12122	1040	13617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12123	1040	13618	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12124	1040	13619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12125	1040	13620	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12126	1040	13621	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12127	1040	13622	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12128	1040	13623	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12129	1040	13624	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12130	1040	13625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12131	1040	13626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12132	1040	13627	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12133	1040	13628	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12134	1040	13629	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12135	1040	13630	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12136	1040	13631	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12137	1040	13632	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12138	1040	13633	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12139	1040	13634	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12140	1040	13635	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12141	1040	13636	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12142	1040	13637	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12143	1040	13638	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12144	1040	13639	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12145	1040	13640	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.194+05	2026-08-03 15:40:38.194+05	\N	[]	\N	\N
12147	1041	13581	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:18.781677+05	\N	{}	\N	\N
12148	1041	13582	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:18.785876+05	\N	{}	\N	\N
12149	1041	13583	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:18.89924+05	\N	{}	\N	\N
12150	1041	13584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:18.982512+05	\N	{}	\N	\N
12151	1041	13585	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.023298+05	\N	{}	\N	\N
12152	1041	13586	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.026968+05	\N	{}	\N	\N
12153	1041	13587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.030114+05	\N	{}	\N	\N
12154	1041	13588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.035138+05	\N	{}	\N	\N
12155	1041	13589	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.040585+05	\N	{}	\N	\N
12156	1041	13590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.046084+05	\N	{}	\N	\N
12157	1041	13591	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.062211+05	\N	{}	\N	\N
12158	1041	13592	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.065699+05	\N	{}	\N	\N
12159	1041	13593	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.068994+05	\N	{}	\N	\N
12160	1041	13594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.072251+05	\N	{}	\N	\N
12161	1041	13595	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.075484+05	\N	{}	\N	\N
12162	1041	13596	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.078307+05	\N	{}	\N	\N
12163	1041	13597	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.081443+05	\N	{}	\N	\N
12164	1041	13598	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.084348+05	\N	{}	\N	\N
12166	1041	13600	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.090532+05	\N	{}	\N	\N
12167	1041	13601	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.093515+05	\N	{}	\N	\N
12168	1041	13602	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.097534+05	\N	{}	\N	\N
12169	1041	13603	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.100288+05	\N	{}	\N	\N
12170	1041	13604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.103116+05	\N	{}	\N	\N
12171	1041	13605	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.106554+05	\N	{}	\N	\N
12207	1042	13580	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12208	1042	13581	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12209	1042	13582	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12210	1042	13583	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12211	1042	13584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12212	1042	13585	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12213	1042	13586	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12214	1042	13587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12215	1042	13588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12216	1042	13589	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12217	1042	13590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12218	1042	13591	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12219	1042	13592	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12220	1042	13593	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12221	1042	13594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12222	1042	13595	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12223	1042	13596	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12224	1042	13597	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12225	1042	13598	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12226	1042	13599	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12227	1042	13600	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12228	1042	13601	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12229	1042	13602	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12230	1042	13603	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12231	1042	13604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12232	1042	13605	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12233	1042	13606	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12234	1042	13607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12235	1042	13608	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12236	1042	13609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12237	1042	13610	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12238	1042	13611	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12239	1042	13612	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12240	1042	13613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12241	1042	13614	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12242	1042	13615	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12243	1042	13616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12244	1042	13617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12245	1042	13618	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12246	1042	13619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12247	1042	13620	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12248	1042	13621	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12249	1042	13622	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12250	1042	13623	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12251	1042	13624	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12252	1042	13625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12253	1042	13626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12254	1042	13627	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12255	1042	13628	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12256	1042	13629	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12257	1042	13630	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12258	1042	13631	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12259	1042	13632	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12173	1041	13607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.145492+05	\N	{}	\N	\N
12174	1041	13608	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.15127+05	\N	{}	\N	\N
12175	1041	13609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.158246+05	\N	{}	\N	\N
12176	1041	13610	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.162377+05	\N	{}	\N	\N
12177	1041	13611	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.2728+05	\N	{}	\N	\N
12178	1041	13612	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.285751+05	\N	{}	\N	\N
12179	1041	13613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.288815+05	\N	{}	\N	\N
12180	1041	13614	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.292328+05	\N	{}	\N	\N
12181	1041	13615	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.295589+05	\N	{}	\N	\N
12182	1041	13616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.298764+05	\N	{}	\N	\N
12183	1041	13617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.301867+05	\N	{}	\N	\N
12184	1041	13618	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.30489+05	\N	{}	\N	\N
12185	1041	13619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.307742+05	\N	{}	\N	\N
12186	1041	13620	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.310968+05	\N	{}	\N	\N
12187	1041	13621	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.314135+05	\N	{}	\N	\N
12188	1041	13622	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.317666+05	\N	{}	\N	\N
12189	1041	13623	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.320686+05	\N	{}	\N	\N
12190	1041	13624	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.323943+05	\N	{}	\N	\N
12192	1041	13626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.329729+05	\N	{}	\N	\N
12193	1041	13627	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.332763+05	\N	{}	\N	\N
12194	1041	13628	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.335879+05	\N	{}	\N	\N
12195	1041	13629	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.339048+05	\N	{}	\N	\N
12196	1041	13630	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.342193+05	\N	{}	\N	\N
12197	1041	13631	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.345559+05	\N	{}	\N	\N
12198	1041	13632	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.348614+05	\N	{}	\N	\N
12199	1041	13633	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.351635+05	\N	{}	\N	\N
12200	1041	13634	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.3547+05	\N	{}	\N	\N
12201	1041	13635	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.357597+05	\N	{}	\N	\N
12202	1041	13636	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.361342+05	\N	{}	\N	\N
12203	1041	13637	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.36433+05	\N	{}	\N	\N
12204	1041	13638	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.367356+05	\N	{}	\N	\N
12205	1041	13639	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.370433+05	\N	{}	\N	\N
12206	1041	13640	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-08-03 15:40:38.213+05	2026-08-05 11:37:19.373434+05	\N	{}	\N	\N
12260	1042	13633	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12261	1042	13634	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12262	1042	13635	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12263	1042	13636	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12264	1042	13637	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12265	1042	13638	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12266	1042	13639	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12267	1042	13640	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.236+05	2026-08-03 15:40:38.236+05	\N	[]	\N	\N
12268	1043	13580	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12269	1043	13581	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12270	1043	13582	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12271	1043	13583	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12272	1043	13584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12273	1043	13585	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12274	1043	13586	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12275	1043	13587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12276	1043	13588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12277	1043	13589	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12278	1043	13590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12279	1043	13591	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12280	1043	13592	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12281	1043	13593	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12282	1043	13594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12283	1043	13595	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12284	1043	13596	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12285	1043	13597	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12286	1043	13598	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12287	1043	13599	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12288	1043	13600	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12289	1043	13601	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12290	1043	13602	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12291	1043	13603	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12292	1043	13604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12293	1043	13605	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12294	1043	13606	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12295	1043	13607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12296	1043	13608	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12297	1043	13609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12298	1043	13610	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12299	1043	13611	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12300	1043	13612	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12301	1043	13613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12302	1043	13614	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12303	1043	13615	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12304	1043	13616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12305	1043	13617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12306	1043	13618	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12307	1043	13619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12308	1043	13620	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12309	1043	13621	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12310	1043	13622	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12311	1043	13623	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12312	1043	13624	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12313	1043	13625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12314	1043	13626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12315	1043	13627	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12316	1043	13628	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12317	1043	13629	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12318	1043	13630	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12319	1043	13631	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12320	1043	13632	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12321	1043	13633	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12322	1043	13634	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12323	1043	13635	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12324	1043	13636	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12325	1043	13637	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12326	1043	13638	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12327	1043	13639	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12328	1043	13640	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.259+05	2026-08-03 15:40:38.259+05	\N	[]	\N	\N
12329	1044	13580	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12330	1044	13581	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12331	1044	13582	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12332	1044	13583	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12333	1044	13584	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12334	1044	13585	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12335	1044	13586	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12336	1044	13587	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12337	1044	13588	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12338	1044	13589	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12339	1044	13590	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12340	1044	13591	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12341	1044	13592	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12342	1044	13593	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12343	1044	13594	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12344	1044	13595	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12345	1044	13596	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12346	1044	13597	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12347	1044	13598	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12348	1044	13599	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12349	1044	13600	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12350	1044	13601	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12351	1044	13602	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12352	1044	13603	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12353	1044	13604	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12354	1044	13605	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12355	1044	13606	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12356	1044	13607	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12357	1044	13608	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12358	1044	13609	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12359	1044	13610	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12360	1044	13611	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12361	1044	13612	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12362	1044	13613	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12363	1044	13614	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12364	1044	13615	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12365	1044	13616	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12366	1044	13617	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12367	1044	13618	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12368	1044	13619	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12369	1044	13620	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12370	1044	13621	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12371	1044	13622	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12372	1044	13623	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12373	1044	13624	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12374	1044	13625	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12375	1044	13626	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12376	1044	13627	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12377	1044	13628	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12378	1044	13629	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12379	1044	13630	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12380	1044	13631	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12381	1044	13632	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12382	1044	13633	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12383	1044	13634	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12384	1044	13635	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12385	1044	13636	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12386	1044	13637	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12387	1044	13638	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12388	1044	13639	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
12389	1044	13640	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-08-03 15:40:38.281+05	2026-08-03 15:40:38.281+05	\N	[]	\N	\N
8982	915	13139	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-07-27 00:21:50.04+05	2026-08-04 17:06:41.870633+05	\N	[]	\N	\N
9260	922	13174	New	N/A	N	\N	\N	\N	\N	N	N/A	\N	N/A	\N	71	2026-07-27 00:22:02.972+05	2026-08-04 17:00:14.465687+05	\N	[]	\N	\N
8984	915	13141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8985	915	13142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8986	915	13143	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8987	915	13144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8988	915	13145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8989	915	13146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8990	915	13147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8991	915	13148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8992	915	13149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8981	915	13138	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	71	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8993	915	13150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8994	915	13151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8995	915	13152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8996	915	13153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8997	915	13154	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8998	915	13155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
8999	915	13156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9000	915	13157	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9001	915	13158	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9002	915	13159	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9003	915	13160	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9004	915	13161	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9005	915	13162	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9006	915	13163	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9007	915	13164	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9008	915	13165	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9009	915	13166	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9010	915	13167	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9011	915	13168	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9012	915	13169	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9013	915	13170	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9014	915	13171	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
9015	915	13172	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-07-27 00:21:50.04+05	2026-08-04 17:06:40.27+05	\N	[]	\N	\N
\.


--
-- Data for Name: sheets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sheets (id, title, description, file_name, file_path, month_year, uploaded_by, status, distributed_at, created_at, updated_at, distributed_to_teams) FROM stdin;
200	Monthly Advisory Report - 2026-August	Uploaded sheet for 2026-August	CISA_Advisories_8_2026.xlsx	D:\\K-Electric\\advisory_tracker\\backend\\uploads\\2026-08\\1786219363339_CISA_Advisories_8_2026.xlsx	2026-08-01	70	distributed	2026-08-09 01:02:43.44+05	2026-08-09 01:02:43.364654+05	2026-08-09 01:02:43.364654+05	\N
194	Monthly Advisory Report - 2026-July	Uploaded sheet for 2026-July	CISA_Advisories_7_2026 (10).xlsx	D:\\K-Electric\\advisory_tracker\\backend\\uploads\\2026-08\\1785846089175_CISA_Advisories_7_2026__10_.xlsx	2026-07-01	70	distributed	2026-08-04 17:21:29.746+05	2026-08-04 17:21:29.274306+05	2026-08-04 17:21:29.274306+05	\N
168	Monthly Advisory Report - 2026-April	Uploaded sheet for 2026-April	CISA_Advisories_4_2026.xlsx	D:\\K-Electric\\advisory_tracker\\backend\\uploads\\2026-07\\1785093709756_CISA_Advisories_4_2026.xlsx	2026-04-01	70	distributed	2026-07-27 00:21:50.061+05	2026-07-27 00:21:49.868322+05	2026-07-27 00:21:49.868322+05	\N
169	Monthly Advisory Report - 2026-February	Uploaded sheet for 2026-February	CISA_Advisories_2_2026 (1).xlsx	D:\\K-Electric\\advisory_tracker\\backend\\uploads\\2026-07\\1785093722765_CISA_Advisories_2_2026__1_.xlsx	2026-02-01	70	distributed	2026-07-27 00:22:03.006+05	2026-07-27 00:22:02.796919+05	2026-07-27 00:22:02.796919+05	\N
177	Monthly Advisory Report - 2026-March	Uploaded sheet for 2026-March	CISA_Advisories_3_2026 (3).xlsx	D:\\K-Electric\\advisory_tracker\\backend\\uploads\\2026-08\\1785738325990_CISA_Advisories_3_2026__3_.xlsx	2026-03-01	70	distributed	2026-08-03 11:25:26.392+05	2026-08-03 11:25:26.020082+05	2026-08-03 11:25:26.020082+05	\N
182	Monthly Advisory Report - 2026-June	Uploaded sheet for 2026-June	CISA_Advisories_2_2026 (3).xlsx	D:\\K-Electric\\advisory_tracker\\backend\\uploads\\2026-08\\1785739332761_CISA_Advisories_2_2026__3_.xlsx	2026-06-01	70	distributed	2026-08-03 11:42:13.202+05	2026-08-03 11:42:12.799036+05	2026-08-03 11:42:12.799036+05	\N
186	Monthly Advisory Report - 2026-May	Uploaded sheet for 2026-May	1785738623952_CISA_Advisories_7_2026__5_.xlsx	D:\\K-Electric\\advisory_tracker\\backend\\uploads\\2026-08\\1785753637753_1785738623952_CISA_Advisories_7_2026__5_.xlsx	2026-05-01	70	distributed	2026-08-03 15:40:38.291+05	2026-08-03 15:40:37.797404+05	2026-08-03 15:40:37.797404+05	\N
\.


--
-- Data for Name: team_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team_products (id, team_id, product_id, created_at, updated_at) FROM stdin;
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
29	60	24	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
30	60	25	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
31	60	27	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
32	60	28	2026-07-22 11:34:48.103+05	2026-07-22 11:34:48.103+05
38	59	21	2026-07-22 12:34:01.676+05	2026-07-22 12:34:01.676+05
39	59	20	2026-07-22 12:34:01.676+05	2026-07-22 12:34:01.676+05
40	59	22	2026-07-22 12:34:01.676+05	2026-07-22 12:34:01.676+05
41	59	30	2026-07-22 12:34:01.676+05	2026-07-22 12:34:01.676+05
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
106	58	9	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
107	58	10	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
108	58	46	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
109	58	45	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
110	58	21	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
111	58	20	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
112	58	38	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
113	58	37	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
114	58	22	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
115	58	23	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
116	58	39	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
117	58	40	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
118	58	19	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
119	58	32	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
120	58	31	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
121	58	30	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
122	58	26	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
123	58	25	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
124	58	24	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
125	58	18	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
126	58	36	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
127	58	35	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
128	58	41	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
129	58	42	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
130	58	29	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
131	58	16	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
132	58	17	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
133	58	14	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
134	58	15	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
135	58	12	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
136	58	11	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
137	58	13	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
138	58	44	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
139	58	43	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
140	58	28	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
141	58	27	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
142	58	33	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
143	58	34	2026-07-25 18:26:24.190223+05	2026-07-25 18:26:24.190223+05
150	56	54	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05
151	56	55	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05
152	56	56	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05
153	56	57	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05
155	56	58	2026-07-27 11:09:59.65103+05	2026-07-27 11:09:59.65103+05
158	55	56	2026-07-29 16:51:29.869321+05	2026-07-29 16:51:29.869321+05
167	58	64	2026-08-03 16:46:58.534997+05	2026-08-03 16:46:58.534997+05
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
913	168	56	assigned	2026-07-27 00:21:50.023+05	\N	2026-07-27 00:21:50.024315+05	2026-07-27 00:21:50.024315+05	70	\N	\N	\N
916	168	59	assigned	2026-07-27 00:21:50.043+05	\N	2026-07-27 00:21:50.044127+05	2026-07-27 00:21:50.044127+05	70	\N	\N	\N
917	168	60	assigned	2026-07-27 00:21:50.049+05	\N	2026-07-27 00:21:50.050164+05	2026-07-27 00:21:50.050164+05	70	\N	\N	\N
918	168	61	assigned	2026-07-27 00:21:50.056+05	\N	2026-07-27 00:21:50.056397+05	2026-07-27 00:21:50.056397+05	70	\N	\N	\N
919	169	55	assigned	2026-07-27 00:22:02.933+05	\N	2026-07-27 00:22:02.933749+05	2026-07-27 00:22:02.933749+05	70	\N	\N	\N
920	169	56	assigned	2026-07-27 00:22:02.954+05	\N	2026-07-27 00:22:02.954549+05	2026-07-27 00:22:02.954549+05	70	\N	\N	\N
921	169	57	assigned	2026-07-27 00:22:02.963+05	\N	2026-07-27 00:22:02.963432+05	2026-07-27 00:22:02.963432+05	70	\N	\N	\N
923	169	59	assigned	2026-07-27 00:22:02.978+05	\N	2026-07-27 00:22:02.979105+05	2026-07-27 00:22:02.979105+05	70	\N	\N	\N
924	169	60	assigned	2026-07-27 00:22:02.988+05	\N	2026-07-27 00:22:02.989022+05	2026-07-27 00:22:02.989022+05	70	\N	\N	\N
925	169	61	assigned	2026-07-27 00:22:03+05	\N	2026-07-27 00:22:03.00064+05	2026-07-27 00:22:03.00064+05	70	\N	\N	\N
914	168	57	in_progress	2026-07-27 00:21:50.031+05	\N	2026-07-27 00:21:50.03152+05	2026-07-27 00:21:50.03152+05	70	85	\N	2026-07-27 00:31:50.726+05
922	169	58	in_progress	2026-07-27 00:22:02.969+05	\N	2026-07-27 00:22:02.96969+05	2026-07-27 00:22:02.96969+05	70	71	\N	2026-07-27 16:35:51.948+05
912	168	55	in_progress	2026-07-27 00:21:50+05	\N	2026-07-27 00:21:50.000337+05	2026-07-27 00:21:50.000337+05	70	76	\N	2026-07-29 11:42:43.490254+05
1088	194	56	assigned	2026-08-04 17:21:29.61+05	\N	2026-08-04 17:21:29.6107+05	2026-08-04 17:21:29.6107+05	70	\N	\N	\N
1089	194	57	assigned	2026-08-04 17:21:29.626+05	\N	2026-08-04 17:21:29.627034+05	2026-08-04 17:21:29.627034+05	70	\N	\N	\N
1038	186	55	assigned	2026-08-03 15:40:38.145+05	\N	2026-08-03 15:40:38.145941+05	2026-08-03 15:40:38.145941+05	70	\N	\N	\N
1039	186	56	assigned	2026-08-03 15:40:38.163+05	\N	2026-08-03 15:40:38.164319+05	2026-08-03 15:40:38.164319+05	70	\N	\N	\N
1040	186	57	assigned	2026-08-03 15:40:38.186+05	\N	2026-08-03 15:40:38.18686+05	2026-08-03 15:40:38.18686+05	70	\N	\N	\N
1042	186	59	assigned	2026-08-03 15:40:38.227+05	\N	2026-08-03 15:40:38.228461+05	2026-08-03 15:40:38.228461+05	70	\N	\N	\N
1043	186	60	assigned	2026-08-03 15:40:38.25+05	\N	2026-08-03 15:40:38.250657+05	2026-08-03 15:40:38.250657+05	70	\N	\N	\N
1044	186	61	assigned	2026-08-03 15:40:38.272+05	\N	2026-08-03 15:40:38.273395+05	2026-08-03 15:40:38.273395+05	70	\N	\N	\N
1091	194	59	assigned	2026-08-04 17:21:29.699+05	\N	2026-08-04 17:21:29.699916+05	2026-08-04 17:21:29.699916+05	70	\N	\N	\N
1092	194	60	assigned	2026-08-04 17:21:29.717+05	\N	2026-08-04 17:21:29.718208+05	2026-08-04 17:21:29.718208+05	70	\N	\N	\N
1093	194	61	assigned	2026-08-04 17:21:29.733+05	\N	2026-08-04 17:21:29.73358+05	2026-08-04 17:21:29.73358+05	70	\N	\N	\N
1090	194	58	in_progress	2026-08-04 17:21:29.684+05	\N	2026-08-04 17:21:29.684463+05	2026-08-04 17:21:29.684463+05	70	71	\N	2026-08-04 17:21:49.062+05
1041	186	58	completed	2026-08-03 15:40:38.205+05	2026-08-05 11:37:19.379214+05	2026-08-03 15:40:38.205589+05	2026-08-03 15:40:38.205589+05	70	71	71	2026-08-03 16:49:21.696+05
1087	194	55	in_progress	2026-08-04 17:21:29.584+05	\N	2026-08-04 17:21:29.585357+05	2026-08-04 17:21:29.585357+05	70	76	\N	2026-08-06 09:55:39.099365+05
978	177	58	completed	2026-08-03 11:25:26.331+05	2026-08-06 10:34:51.659419+05	2026-08-03 11:25:26.332437+05	2026-08-03 11:25:26.332437+05	70	\N	71	\N
915	168	58	in_progress	2026-07-27 00:21:50.037+05	\N	2026-07-27 00:21:50.037824+05	2026-08-04 17:06:41.058808+05	70	71	\N	2026-08-06 12:13:16.61+05
975	177	55	assigned	2026-08-03 11:25:26.269+05	\N	2026-08-03 11:25:26.269717+05	2026-08-03 11:25:26.269717+05	70	\N	\N	\N
976	177	56	assigned	2026-08-03 11:25:26.295+05	\N	2026-08-03 11:25:26.29595+05	2026-08-03 11:25:26.29595+05	70	\N	\N	\N
977	177	57	assigned	2026-08-03 11:25:26.316+05	\N	2026-08-03 11:25:26.317301+05	2026-08-03 11:25:26.317301+05	70	\N	\N	\N
979	177	59	assigned	2026-08-03 11:25:26.348+05	\N	2026-08-03 11:25:26.348916+05	2026-08-03 11:25:26.348916+05	70	\N	\N	\N
980	177	60	assigned	2026-08-03 11:25:26.364+05	\N	2026-08-03 11:25:26.365103+05	2026-08-03 11:25:26.365103+05	70	\N	\N	\N
981	177	61	assigned	2026-08-03 11:25:26.379+05	\N	2026-08-03 11:25:26.37984+05	2026-08-03 11:25:26.37984+05	70	\N	\N	\N
1010	182	55	assigned	2026-08-03 11:42:13.056+05	\N	2026-08-03 11:42:13.056816+05	2026-08-03 11:42:13.056816+05	70	\N	\N	\N
1011	182	56	assigned	2026-08-03 11:42:13.095+05	\N	2026-08-03 11:42:13.095784+05	2026-08-03 11:42:13.095784+05	70	\N	\N	\N
1012	182	57	assigned	2026-08-03 11:42:13.115+05	\N	2026-08-03 11:42:13.115581+05	2026-08-03 11:42:13.115581+05	70	\N	\N	\N
1013	182	58	assigned	2026-08-03 11:42:13.133+05	\N	2026-08-03 11:42:13.134434+05	2026-08-03 11:42:13.134434+05	70	\N	\N	\N
1014	182	59	assigned	2026-08-03 11:42:13.15+05	\N	2026-08-03 11:42:13.151996+05	2026-08-03 11:42:13.151996+05	70	\N	\N	\N
1015	182	60	assigned	2026-08-03 11:42:13.167+05	\N	2026-08-03 11:42:13.167939+05	2026-08-03 11:42:13.167939+05	70	\N	\N	\N
1016	182	61	assigned	2026-08-03 11:42:13.184+05	\N	2026-08-03 11:42:13.18498+05	2026-08-03 11:42:13.18498+05	70	\N	\N	\N
1129	200	55	assigned	2026-08-09 01:02:43.401+05	\N	2026-08-09 01:02:43.401638+05	2026-08-09 01:02:43.401638+05	70	\N	\N	\N
1130	200	56	assigned	2026-08-09 01:02:43.415+05	\N	2026-08-09 01:02:43.41542+05	2026-08-09 01:02:43.41542+05	70	\N	\N	\N
1131	200	57	assigned	2026-08-09 01:02:43.419+05	\N	2026-08-09 01:02:43.419888+05	2026-08-09 01:02:43.419888+05	70	\N	\N	\N
1133	200	59	assigned	2026-08-09 01:02:43.429+05	\N	2026-08-09 01:02:43.429601+05	2026-08-09 01:02:43.429601+05	70	\N	\N	\N
1134	200	60	assigned	2026-08-09 01:02:43.433+05	\N	2026-08-09 01:02:43.433505+05	2026-08-09 01:02:43.433505+05	70	\N	\N	\N
1135	200	61	assigned	2026-08-09 01:02:43.436+05	\N	2026-08-09 01:02:43.437243+05	2026-08-09 01:02:43.437243+05	70	\N	\N	\N
1132	200	58	in_progress	2026-08-09 01:02:43.423+05	\N	2026-08-09 01:02:43.424324+05	2026-08-09 01:02:43.424324+05	70	71	\N	2026-08-09 01:03:30.055+05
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
76	hina.siddiqui	hina.siddiqui@advisorytracker.com	$2b$10$/BXia1Ir7aedgrocEnqR9uoboZrutrst8h6p7Evu2KGs6mMVffLRC	Hina	Siddiqui	36	55	t	\N	2026-07-22 16:16:00+05	2026-07-22 16:16:00+05	\N
78	sana.iqbal	sana.iqbal@advisorytracker.com	$2b$10$IhHUZ3wHa00j7ABwpUroLOCEXQqlzZnEcnJBMesbaLc/y3e0/FOra	Sana	Iqbal	36	56	t	2026-07-22 18:18:00+05	2026-07-22 16:18:00+05	2026-07-22 16:18:00+05	\N
79	adeel.raza	adeel.raza@advisorytracker.com	$2b$10$vTY126s.xgboedL2hgFRpuflRhMuT5O1Nn3ErYeqtgfQiujvsbzg6	Adeel	Raza	36	56	t	2026-07-22 18:19:00+05	2026-07-22 16:19:00+05	2026-07-22 16:19:00+05	\N
80	mariam.sheikh	mariam.sheikh@advisorytracker.com	$2b$10$v4y.chP1uuUDKifjX6Q4cuVwP0rJJ4S1fi40bkzDALaYezGVJrPa.	Mariam	Sheikh	36	56	t	\N	2026-07-22 16:20:00+05	2026-07-22 16:20:00+05	\N
81	kashif.nawaz	kashif.nawaz@advisorytracker.com	$2b$10$7U8fhvautgq6119ZyMcWF.ohsS1Scmq1xrTkpwPIe4lD.ZNZQEOwu	Kashif	Nawaz	36	56	t	\N	2026-07-22 16:21:00+05	2026-07-22 16:21:00+05	\N
83	omar.aslam	omar.aslam@advisorytracker.com	$2b$10$H0jwXXD3rKqs7qxGKsl6Ru/kXPwFGSYhp9Cq4esowAwhjeohXCUL6	Omar	Aslam	36	57	t	2026-07-22 18:23:00+05	2026-07-22 16:23:00+05	2026-07-22 16:23:00+05	\N
84	rabia.zafar	rabia.zafar@advisorytracker.com	$2b$10$HCB0GZ0VvW5Lxreaa2vN5OyPO52cfMFpUTOBK02lRP6L56SxYig/2	Rabia	Zafar	36	57	t	2026-07-22 18:24:00+05	2026-07-22 16:24:00+05	2026-07-22 16:24:00+05	\N
86	sadia.anwar	sadia.anwar@advisorytracker.com	$2b$10$xB1pCuYO3tmbURd4W01TcOwK1dxu3nzYMJnMAenbYk.8lcVXx4GB6	Sadia	Anwar	36	57	t	\N	2026-07-22 16:26:00+05	2026-07-22 16:26:00+05	\N
88	amna.rashid	amna.rashid@advisorytracker.com	$2b$10$Zr/rvTqQJZfQ2AkgFOnX/OvhLd/C6yebD4eAkGMDkHFRHy2wOPIum	Amna	Rashid	36	58	t	2026-07-22 18:28:00+05	2026-07-22 16:28:00+05	2026-07-22 16:28:00+05	\N
89	waqas.latif	waqas.latif@advisorytracker.com	$2b$10$wVLkJKJ9umx314t25ee6.OTXxMLGO/h/TblD4HgLu7vAA6dE5LZM6	Waqas	Latif	36	58	t	2026-07-22 18:29:00+05	2026-07-22 16:29:00+05	2026-07-22 16:29:00+05	\N
91	imran.chaudhry	imran.chaudhry@advisorytracker.com	$2b$10$xdQ.q8XyNNhuKDEx/AEwMOKkEWT9uwzlNGhCAYqTNso251kvj9l72	Imran	Chaudhry	36	58	t	\N	2026-07-22 16:31:00+05	2026-07-22 16:31:00+05	\N
93	hamza.riaz	hamza.riaz@advisorytracker.com	$2b$10$g0K2opmz9vWSEvuS40xEsezyHOLvLNeQiZYdplwVy88lPq2bK1IsK	Hamza	Riaz	36	59	t	2026-07-22 18:33:00+05	2026-07-22 16:33:00+05	2026-07-22 16:33:00+05	\N
94	tehmina.javed	tehmina.javed@advisorytracker.com	$2b$10$.PcHvoBUdLhDYo0oyxj.KOSXKiY9IX8yAC/.yJB4VyiGgrxZtxjFm	Tehmina	Javed	36	59	t	2026-07-22 18:34:00+05	2026-07-22 16:34:00+05	2026-07-22 16:34:00+05	\N
95	asad.bhatti	asad.bhatti@advisorytracker.com	$2b$10$RuacfOKLkb6DkHGKwNV8IeKvYm9zOexfQsEB9wWdDWdnQsXHEbXyW	Asad	Bhatti	36	59	t	\N	2026-07-22 16:35:00+05	2026-07-22 16:35:00+05	\N
98	mahnoor.gill	mahnoor.gill@advisorytracker.com	$2b$10$Ulv9kjwnVGJ8WJ5wn.yT1upoJu1OTHQPZCf7QSs26oswQ8wDCeXV.	Mahnoor	Gill	36	60	t	2026-07-22 18:38:00+05	2026-07-22 16:38:00+05	2026-07-22 16:38:00+05	\N
100	rukhsana.butt	rukhsana.butt@advisorytracker.com	$2b$10$l6p4vXNVdp9MWcZFCS/4NeRUK6htHjGiEui/CH/E7rWXxhDjmQnOK	Rukhsana	Butt	36	60	t	\N	2026-07-22 16:40:00+05	2026-07-22 16:40:00+05	\N
103	naveed.sarwar	naveed.sarwar@advisorytracker.com	$2b$10$7dVidUyZFzPlm9x7uuB2JePhbY6rB4sAJF/sd0wjWGpT9.GPU7zfq	Naveed	Sarwar	36	61	t	2026-07-22 18:43:00+05	2026-07-22 16:43:00+05	2026-07-22 16:43:00+05	\N
104	farzana.khan	farzana.khan@advisorytracker.com	$2b$10$UPJJXR/TZQx1kerlx1vtFuabIzVgKRu5q2AqM5RfiBjGpUA7aRSbi	Farzana	Khan	36	61	t	2026-07-22 18:44:00+05	2026-07-22 16:44:00+05	2026-07-22 16:44:00+05	\N
105	rizwan.cheema	rizwan.cheema@advisorytracker.com	$2b$10$tRnutvlxv4qr3jr1yIFf6uPDvnX2MwJOOmGrKudEHXXeMup8RIT8S	Rizwan	Cheema	36	61	t	\N	2026-07-22 16:45:00+05	2026-07-22 16:45:00+05	\N
106	sobia.mirza	sobia.mirza@advisorytracker.com	$2b$10$1I985Wr0STXB.hm2rjwJjODfTacZgsDlG4jQGtzXdmmKakOH/iXHe	Sobia	Mirza	36	61	t	\N	2026-07-22 16:46:00+05	2026-07-22 16:46:00+05	\N
90	fatima.shah	fatima.shah@advisorytracker.com	$2b$10$H3xPk1Z3Rrdjf/VNU.QmSOjm45FJ8OMNNtvCQLKrpeHEjMoiz2jr2	Fatima	Shah	36	55	t	\N	2026-07-22 16:30:00+05	2026-08-06 09:40:33.63+05	\N
71	Sameed-Rais	sheikhsameed4@gmail.com	$2b$10$.B9Veqltt7deGfabAOfM2.tWJ6Bas2Wl33ORFJIOfhyRn6zJK2h0S	Sameed	Sameed	36	58	t	\N	2026-07-20 12:18:57.301+05	2026-08-05 11:35:35.845+05	\N
73	bilal.hussain	bilal.hussain@advisorytracker.com	$2b$10$yRNqPkEdbpe3njjW0h6wE.HR8EJLGf4CSkwcNnF1SMS8CGkQst1ne	Bilal	Hussain	36	55	t	2026-07-22 18:13:00+05	2026-07-22 16:13:00+05	2026-07-24 16:49:55.302+05	\N
75	usman.tariq	usman.tariq@advisorytracker.com	$2b$10$fbARm0lEQsSMLKoytKurQuY6Dq1ECz6x/khp3Y6zPDfHoIDZCNJWe	Usman	Tariq	36	61	t	\N	2026-07-22 16:15:00+05	2026-07-27 11:17:27.711+05	\N
101	zeeshan.abbasi	zeeshan.abbasi@advisorytracker.com	$2b$10$x35bRlS2SFjuk1IwnGO3Oupoz8JFI4b.HHfIvkGzWJ1O1dVQnrHa.	Zeeshan	Abbasi	36	60	t	\N	2026-07-22 16:41:00+05	2026-07-26 21:39:55.329+05	\N
96	noreen.aziz	noreen.aziz@advisorytracker.com	$2b$10$C3zn6NkGVKEfJZ38pDHpa.KcoxoyYgkNYc2JXcZTZCxa0zFwAs/dm	Noreen	Aziz	36	59	t	\N	2026-07-22 16:36:00+05	2026-07-26 21:41:19.422+05	\N
85	tariq.mehmood	tariq.mehmood@advisorytracker.com	$2b$10$gSjPEdwT9lWnt7NTYYBBRu7o402dvzGFw6a6O6Lp8PfJjBqBw95dq	Tariq	Mehmood	36	57	t	\N	2026-07-22 16:25:00+05	2026-07-26 21:41:46.868+05	\N
107	ShahoodRaza	shahoodraza925@gmail.com	$2b$10$OSXxY2Wmo9a7qqPNnR5lluZSYz29FQXp1bmBPqvVcpfSOlXrCh.c.	Shahood	Raza	36	55	t	\N	2026-07-23 10:02:41.937+05	2026-07-27 02:07:49.806+05	\N
74	zainab.malik	zainab.malik@advisorytracker.com	$2b$10$RYT5sW0nq09dkE.NaSrvjO8//Tiu88e9V9i2951uoj3ir7.2gig1u	Zainab	Malik	36	55	t	2026-07-22 18:14:00+05	2026-07-22 16:14:00+05	2026-07-27 01:52:45.696+05	\N
99	salman.dar	salman.dar@advisorytracker.com	$2b$10$68L0phS9GoRX9TRzy7N9OOe3PByZ9y40ME/BwrR5e61pbMcVFinU.	Salman	Dar	36	60	t	2026-07-22 18:39:00+05	2026-07-22 16:39:00+05	2026-07-27 01:26:45.846+05	\N
70	admin	admin@advisorytracker.com	$2b$10$X19.2knRGy1NrgyzXpB0E.2vR4NZBO6uD2u/xFmvIzedhrx/MURDC	System	Administrator	34	\N	t	\N	2026-07-20 00:19:06.975+05	2026-07-28 00:37:27.082+05	\N
113	MustafaSohail	MUTAFA@GMAIL.COM	$2b$10$2CoRdH9o/3jnawTt1EF04.KX1Xhoj4LHW.EnF1RG62b6CrZ7ZH6XG	Mustafa	Sohail	36	58	t	\N	2026-08-03 16:52:06.793+05	2026-08-09 18:38:46.371+05	\N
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
59	Palo Alto Networks	2026-07-22 11:29:02.61+05	2026-07-22 11:29:02.61+05
60	Juniper Networks	2026-07-22 11:29:02.611+05	2026-07-22 11:29:02.611+05
61	Honeywell	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
62	Yokogawa Electric	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
63	Mitsubishi Electric	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
64	Delta Electronics	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
65	GE Vernova	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
66	Moxa	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
67	SonicWall	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
68	Check Point Software Technologies	2026-07-22 16:00:00+05	2026-07-22 16:00:00+05
73	MegaLine Industrial	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05
74	PowerGrid Solutions	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05
75	TransTech Engineers	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05
76	HighVolt Supplies	2026-07-27 11:08:02.117623+05	2026-07-27 11:08:02.117623+05
83	MZ Automation GmbH	2026-08-03 16:46:58.534997+05	2026-08-03 16:46:58.534997+05
\.


--
-- Name: custom_advisories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.custom_advisories_id_seq', 10, true);


--
-- Name: edited_entries_tracking_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.edited_entries_tracking_id_seq', 148, true);


--
-- Name: entry_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.entry_logs_id_seq', 7, true);


--
-- Name: knex_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.knex_migrations_id_seq', 61, true);


--
-- Name: knex_migrations_lock_index_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.knex_migrations_lock_index_seq', 3, true);


--
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.notifications_id_seq', 439, true);


--
-- Name: permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.permissions_id_seq', 277, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 65, true);


--
-- Name: role_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_permissions_id_seq', 459, true);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 36, true);


--
-- Name: sheet_entries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sheet_entries_id_seq', 14065, true);


--
-- Name: sheet_responses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sheet_responses_id_seq', 15364, true);


--
-- Name: sheets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sheets_id_seq', 200, true);


--
-- Name: team_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.team_products_id_seq', 168, true);


--
-- Name: team_sheet_responses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.team_sheet_responses_id_seq', 1, false);


--
-- Name: team_sheets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.team_sheets_id_seq', 1135, true);


--
-- Name: teams_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teams_id_seq', 62, true);


--
-- Name: user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_permissions_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 113, true);


--
-- Name: vendors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vendors_id_seq', 83, true);


--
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
-- Name: idx_sheet_entries_assigned_to; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_sheet_entries_assigned_to ON public.sheet_entries USING btree (assigned_to);


--
-- Name: idx_sheet_entries_sheet_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_sheet_entries_sheet_id ON public.sheet_entries USING btree (sheet_id);


--
-- Name: idx_team_sheets_team_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_team_sheets_team_id ON public.team_sheets USING btree (team_id);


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

\unrestrict Y3h4qRwOSL0gLW2SjeIkmOgluR6UB5XP3dLgt9NUImn4m7aJkFpKCTglzpZF5C2

