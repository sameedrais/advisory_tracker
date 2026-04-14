--
-- PostgreSQL database dump
--

\restrict m6UIaKjJ4QPoZw6ZeevcB7tKGxECggoeco2YuhOuLWbDVTj4P1WuKPj5C2AT82v

-- Dumped from database version 13.22
-- Dumped by pg_dump version 13.22

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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


ALTER TABLE public.edited_entries_tracking_id_seq OWNER TO postgres;

--
-- Name: edited_entries_tracking_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.edited_entries_tracking_id_seq OWNED BY public.edited_entries_tracking.id;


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


ALTER TABLE public.knex_migrations_id_seq OWNER TO postgres;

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


ALTER TABLE public.knex_migrations_lock_index_seq OWNER TO postgres;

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


ALTER TABLE public.notifications_id_seq OWNER TO postgres;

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


ALTER TABLE public.permissions_id_seq OWNER TO postgres;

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


ALTER TABLE public.products_id_seq OWNER TO postgres;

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


ALTER TABLE public.role_permissions_id_seq OWNER TO postgres;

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


ALTER TABLE public.roles_id_seq OWNER TO postgres;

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
    CONSTRAINT sheet_entries_compensatory_controls_provided_check CHECK ((compensatory_controls_provided = ANY (ARRAY['Y'::text, 'N'::text, 'Yes'::text, 'No'::text]))),
    CONSTRAINT sheet_entries_vendor_contacted_check CHECK ((vendor_contacted = ANY (ARRAY['Y'::text, 'N'::text, 'Yes'::text, 'No'::text])))
);


ALTER TABLE public.sheet_entries OWNER TO postgres;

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


ALTER TABLE public.sheet_entries_id_seq OWNER TO postgres;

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


ALTER TABLE public.sheet_responses_id_seq OWNER TO postgres;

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


ALTER TABLE public.sheets_id_seq OWNER TO postgres;

--
-- Name: sheets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sheets_id_seq OWNED BY public.sheets.id;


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


ALTER TABLE public.team_sheet_responses_id_seq OWNER TO postgres;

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


ALTER TABLE public.team_sheets_id_seq OWNER TO postgres;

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


ALTER TABLE public.teams_id_seq OWNER TO postgres;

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


ALTER TABLE public.user_permissions_id_seq OWNER TO postgres;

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


ALTER TABLE public.users_id_seq OWNER TO postgres;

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


ALTER TABLE public.vendors_id_seq OWNER TO postgres;

--
-- Name: vendors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vendors_id_seq OWNED BY public.vendors.id;


--
-- Name: edited_entries_tracking id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edited_entries_tracking ALTER COLUMN id SET DEFAULT nextval('public.edited_entries_tracking_id_seq'::regclass);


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
-- Data for Name: edited_entries_tracking; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.edited_entries_tracking (id, user_id, sheet_id, entry_id, response_id, first_edited_at, last_edited_at, edit_count) FROM stdin;
356	54	113	8157	4037	2026-01-26 16:46:46.955211+05	2026-01-26 16:46:46.955211+05	1
357	54	113	8158	4038	2026-01-26 16:46:48.556604+05	2026-01-26 16:46:48.556604+05	1
358	54	113	8159	4039	2026-01-26 16:46:49.935499+05	2026-01-26 16:46:49.935499+05	1
359	54	113	8160	4040	2026-01-26 16:46:52.558555+05	2026-01-26 16:46:52.558555+05	1
360	54	113	8161	4041	2026-01-26 16:46:54.487405+05	2026-01-26 16:46:54.487405+05	1
361	54	113	8162	4042	2026-01-26 16:47:08.731262+05	2026-01-26 16:47:08.731262+05	1
362	54	113	8163	4043	2026-01-26 16:47:10.88027+05	2026-01-26 16:47:10.88027+05	1
363	54	113	8164	4044	2026-01-26 16:47:12.000608+05	2026-01-26 16:47:12.000608+05	1
364	54	113	8165	4045	2026-01-26 16:47:13.220244+05	2026-01-26 16:47:13.220244+05	1
365	54	113	8166	4046	2026-01-26 16:47:14.502877+05	2026-01-26 16:47:14.502877+05	1
366	54	113	8167	4047	2026-01-26 16:47:15.687217+05	2026-01-26 16:47:15.687217+05	1
367	54	113	8168	4048	2026-01-26 16:47:18.127568+05	2026-01-26 16:47:18.127568+05	1
368	54	113	8169	4049	2026-01-26 16:47:19.186461+05	2026-01-26 16:47:19.186461+05	1
369	54	113	8170	4050	2026-01-26 16:47:20.323113+05	2026-01-26 16:47:20.323113+05	1
370	54	113	8171	4051	2026-01-26 16:47:21.454481+05	2026-01-26 16:47:21.454481+05	1
371	54	113	8172	4052	2026-01-26 16:47:22.642358+05	2026-01-26 16:47:22.642358+05	1
372	54	113	8173	4053	2026-01-26 16:47:25.053199+05	2026-01-26 16:47:25.053199+05	1
373	54	113	8174	4054	2026-01-26 16:47:26.05098+05	2026-01-26 16:47:26.05098+05	1
374	54	113	8175	4055	2026-01-26 16:47:26.923634+05	2026-01-26 16:47:26.923634+05	1
375	54	113	8176	4056	2026-01-26 16:47:28.09114+05	2026-01-26 16:47:28.09114+05	1
376	54	113	8177	4057	2026-01-26 16:47:29.186559+05	2026-01-26 16:47:29.186559+05	1
377	54	113	8178	4058	2026-01-26 16:47:30.377958+05	2026-01-26 16:47:30.377958+05	1
378	54	113	8179	4059	2026-01-26 16:47:32.598001+05	2026-01-26 16:47:32.598001+05	1
379	54	113	8180	4060	2026-01-26 16:47:33.62733+05	2026-01-26 16:47:33.62733+05	1
380	54	113	8181	4061	2026-01-26 16:47:35.158747+05	2026-01-26 16:47:35.158747+05	1
381	54	113	8182	4062	2026-01-26 16:47:36.230726+05	2026-01-26 16:47:36.230726+05	1
382	54	113	8183	4063	2026-01-26 16:47:38.951184+05	2026-01-26 16:47:38.951184+05	1
383	54	113	8184	4064	2026-01-26 16:47:40.19256+05	2026-01-26 16:47:40.19256+05	1
384	54	113	8185	4065	2026-01-26 16:47:41.768201+05	2026-01-26 16:47:41.768201+05	1
385	54	113	8187	4067	2026-01-26 16:47:45.020427+05	2026-01-26 16:47:45.020427+05	1
386	54	113	8186	4066	2026-01-26 16:47:46.333084+05	2026-01-26 16:47:46.333084+05	1
387	54	113	8188	4068	2026-01-26 16:47:47.788863+05	2026-01-26 16:47:47.788863+05	1
388	54	113	8189	4069	2026-01-26 16:47:50.161795+05	2026-01-26 16:47:50.161795+05	1
389	54	113	8191	4071	2026-01-26 16:47:51.413461+05	2026-01-26 16:47:51.413461+05	1
390	54	113	8190	4070	2026-01-26 16:47:52.93696+05	2026-01-26 16:47:52.93696+05	1
391	54	113	8192	4072	2026-01-26 16:47:54.529808+05	2026-01-26 16:47:54.529808+05	1
392	54	113	8193	4073	2026-01-26 16:47:56.963348+05	2026-01-26 16:47:56.963348+05	1
393	54	113	8194	4074	2026-01-26 16:47:58.561073+05	2026-01-26 16:47:58.561073+05	1
394	54	113	8195	4075	2026-01-26 16:47:59.875641+05	2026-01-26 16:47:59.875641+05	1
355	61	112	8115	3911	2026-01-26 12:33:46.693573+05	2026-02-02 16:40:47.478418+05	2
395	61	111	8113	4116	2026-02-02 16:44:02.767014+05	2026-02-02 16:44:02.767014+05	1
396	61	111	8114	4117	2026-02-02 16:44:04.322695+05	2026-02-02 16:44:04.322695+05	1
397	61	113	8157	3872	2026-02-02 16:46:02.935358+05	2026-02-02 16:46:02.935358+05	1
398	61	113	8158	3873	2026-02-02 16:46:05.484452+05	2026-02-02 16:46:05.484452+05	1
399	61	113	8159	3874	2026-02-02 16:46:08.067504+05	2026-02-02 16:46:08.067504+05	1
400	61	113	8160	3875	2026-02-02 16:46:10.125178+05	2026-02-02 16:46:10.125178+05	1
401	61	113	8162	3877	2026-02-02 16:46:14.09349+05	2026-02-02 16:46:14.09349+05	1
402	61	113	8163	3878	2026-02-02 16:46:18.376823+05	2026-02-02 16:46:18.376823+05	1
403	61	113	8164	3879	2026-02-02 16:46:21.346636+05	2026-02-02 16:46:21.346636+05	1
404	61	113	8165	3880	2026-02-02 16:46:24.510209+05	2026-02-02 16:46:24.510209+05	1
405	61	113	8166	3881	2026-02-02 16:46:27.720435+05	2026-02-02 16:46:27.720435+05	1
406	61	113	8167	3882	2026-02-02 16:46:30.45933+05	2026-02-02 16:46:30.45933+05	1
407	61	113	8168	3883	2026-02-02 16:46:33.327128+05	2026-02-02 16:46:33.327128+05	1
408	61	113	8169	3884	2026-02-02 16:46:35.531358+05	2026-02-02 16:46:35.531358+05	1
409	61	113	8170	3885	2026-02-02 16:46:38.564566+05	2026-02-02 16:46:38.564566+05	1
410	61	113	8172	3887	2026-02-02 16:46:41.492753+05	2026-02-02 16:46:41.492753+05	1
411	61	113	8171	3886	2026-02-02 16:46:43.663631+05	2026-02-02 16:46:43.663631+05	1
412	61	113	8173	3888	2026-02-02 16:46:45.884049+05	2026-02-02 16:46:45.884049+05	1
413	61	113	8174	3889	2026-02-02 16:46:48.249101+05	2026-02-02 16:46:48.249101+05	1
414	61	113	8175	3890	2026-02-02 16:46:51.31465+05	2026-02-02 16:46:51.31465+05	1
415	61	113	8176	3891	2026-02-02 16:46:53.054658+05	2026-02-02 16:46:53.054658+05	1
416	61	113	8177	3892	2026-02-02 16:46:56.060642+05	2026-02-02 16:46:56.060642+05	1
417	61	113	8178	3893	2026-02-02 16:47:01.870604+05	2026-02-02 16:47:01.870604+05	1
418	61	113	8179	3894	2026-02-02 16:47:04.424623+05	2026-02-02 16:47:04.424623+05	1
419	61	113	8180	3895	2026-02-02 16:47:07.287275+05	2026-02-02 16:47:07.287275+05	1
420	61	113	8181	3896	2026-02-02 16:47:11.213819+05	2026-02-02 16:47:11.213819+05	1
421	61	113	8182	3897	2026-02-02 16:47:13.527036+05	2026-02-02 16:47:13.527036+05	1
422	61	113	8183	3898	2026-02-02 16:47:15.127254+05	2026-02-02 16:47:15.127254+05	1
423	61	113	8184	3899	2026-02-02 16:47:18.124951+05	2026-02-02 16:47:18.124951+05	1
424	61	113	8185	3900	2026-02-02 16:47:21.466243+05	2026-02-02 16:47:21.466243+05	1
425	61	113	8186	3901	2026-02-02 16:47:23.741458+05	2026-02-02 16:47:23.741458+05	1
426	61	113	8187	3902	2026-02-02 16:47:26.506592+05	2026-02-02 16:47:26.506592+05	1
427	61	113	8188	3903	2026-02-02 16:47:28.528573+05	2026-02-02 16:47:28.528573+05	1
428	61	113	8189	3904	2026-02-02 16:47:30.614074+05	2026-02-02 16:47:30.614074+05	1
429	61	113	8190	3905	2026-02-02 16:47:33.797418+05	2026-02-02 16:47:33.797418+05	1
430	61	113	8191	3906	2026-02-02 16:47:36.74554+05	2026-02-02 16:47:36.74554+05	1
431	61	113	8192	3907	2026-02-02 16:47:39.015794+05	2026-02-02 16:47:39.015794+05	1
432	61	113	8193	3908	2026-02-02 16:47:41.798553+05	2026-02-02 16:47:41.798553+05	1
433	61	113	8194	3909	2026-02-02 16:47:43.296197+05	2026-02-02 16:47:43.296197+05	1
434	61	113	8195	3910	2026-02-02 16:47:45.258144+05	2026-02-02 16:47:45.258144+05	1
436	54	111	8074	3954	2026-02-03 16:02:45.920661+05	2026-02-03 16:04:12.15321+05	2
437	54	111	8075	3955	2026-02-03 16:02:45.945329+05	2026-02-03 16:04:12.180122+05	2
438	54	111	8076	3956	2026-02-03 16:02:45.974326+05	2026-02-03 16:04:12.210095+05	2
439	54	111	8077	3957	2026-02-03 16:02:45.999941+05	2026-02-03 16:04:12.241505+05	2
440	54	111	8078	3958	2026-02-03 16:02:46.024688+05	2026-02-03 16:04:12.272251+05	2
441	54	111	8079	3959	2026-02-03 16:02:46.049004+05	2026-02-03 16:04:12.303793+05	2
442	54	111	8080	3960	2026-02-03 16:02:46.075632+05	2026-02-03 16:04:12.331076+05	2
443	54	111	8081	3961	2026-02-03 16:02:46.101831+05	2026-02-03 16:04:12.36279+05	2
445	54	111	8083	3963	2026-02-03 16:02:46.150028+05	2026-02-03 16:04:12.425242+05	2
446	54	111	8084	3964	2026-02-03 16:02:46.172769+05	2026-02-03 16:04:12.454715+05	2
447	54	111	8085	3965	2026-02-03 16:02:46.195247+05	2026-02-03 16:04:12.480925+05	2
449	54	111	8087	3967	2026-02-03 16:02:46.244927+05	2026-02-03 16:04:12.542611+05	2
450	54	111	8088	3968	2026-02-03 16:02:46.269608+05	2026-02-03 16:04:12.570825+05	2
451	54	111	8089	3969	2026-02-03 16:02:46.292985+05	2026-02-03 16:04:12.601667+05	2
452	54	111	8090	3970	2026-02-03 16:02:46.316028+05	2026-02-03 16:04:12.632556+05	2
453	54	111	8091	3971	2026-02-03 16:02:46.338705+05	2026-02-03 16:04:12.663893+05	2
454	54	111	8092	3972	2026-02-03 16:02:46.361061+05	2026-02-03 16:04:12.695379+05	2
455	54	111	8093	3973	2026-02-03 16:02:46.383116+05	2026-02-03 16:04:12.731705+05	2
456	54	111	8094	3974	2026-02-03 16:02:46.410861+05	2026-02-03 16:04:12.763771+05	2
457	54	111	8095	3975	2026-02-03 16:02:46.434016+05	2026-02-03 16:04:12.8005+05	2
458	54	111	8096	3976	2026-02-03 16:02:46.457431+05	2026-02-03 16:04:12.833825+05	2
459	54	111	8097	3977	2026-02-03 16:02:46.478265+05	2026-02-03 16:04:12.864543+05	2
460	54	111	8098	3978	2026-02-03 16:02:46.503386+05	2026-02-03 16:04:12.895843+05	2
461	54	111	8099	3979	2026-02-03 16:02:46.530488+05	2026-02-03 16:04:12.928119+05	2
448	54	111	8086	3966	2026-02-03 16:02:46.217773+05	2026-02-03 16:09:29.168299+05	3
435	54	111	8073	3953	2026-02-03 16:02:45.894593+05	2026-02-03 16:04:12.126472+05	2
444	54	111	8082	3962	2026-02-03 16:02:46.125956+05	2026-02-03 16:04:12.392986+05	2
462	54	111	8100	3980	2026-02-03 16:02:46.554402+05	2026-02-03 16:04:12.960175+05	2
463	54	111	8101	3981	2026-02-03 16:02:46.583183+05	2026-02-03 16:04:12.989223+05	2
464	54	111	8102	3982	2026-02-03 16:02:46.607834+05	2026-02-03 16:04:13.021269+05	2
465	54	111	8103	3983	2026-02-03 16:02:46.637151+05	2026-02-03 16:04:13.046204+05	2
466	54	111	8104	3984	2026-02-03 16:02:46.66543+05	2026-02-03 16:04:13.074068+05	2
467	54	111	8105	3985	2026-02-03 16:02:46.686448+05	2026-02-03 16:04:13.102145+05	2
468	54	111	8106	3986	2026-02-03 16:02:46.709421+05	2026-02-03 16:04:13.128582+05	2
469	54	111	8107	3987	2026-02-03 16:02:46.733431+05	2026-02-03 16:04:13.155537+05	2
470	54	111	8108	3988	2026-02-03 16:02:46.758241+05	2026-02-03 16:04:13.181621+05	2
471	54	111	8109	3989	2026-02-03 16:02:46.782045+05	2026-02-03 16:04:13.21143+05	2
472	54	111	8110	3990	2026-02-03 16:02:46.806731+05	2026-02-03 16:04:13.249988+05	2
473	54	111	8111	3991	2026-02-03 16:02:46.832185+05	2026-02-03 16:04:13.278142+05	2
474	54	111	8112	3992	2026-02-03 16:02:46.857616+05	2026-02-03 16:04:13.308966+05	2
486	55	113	8168	4129	2026-02-04 09:31:06.52707+05	2026-02-04 09:44:36.834997+05	2
487	55	113	8169	4130	2026-02-04 09:31:13.647417+05	2026-02-04 09:44:36.873802+05	2
488	55	113	8170	4131	2026-02-04 09:31:21.014347+05	2026-02-04 09:44:36.900551+05	2
489	55	113	8171	4132	2026-02-04 09:31:24.808802+05	2026-02-04 09:44:36.929422+05	2
513	55	113	8172	4133	2026-02-04 09:34:32.405848+05	2026-02-04 09:44:36.961031+05	2
512	55	113	8173	4134	2026-02-04 09:34:31.055241+05	2026-02-04 09:44:37.001321+05	2
511	55	113	8174	4135	2026-02-04 09:34:29.68413+05	2026-02-04 09:44:37.296616+05	2
510	55	113	8175	4136	2026-02-04 09:34:28.562614+05	2026-02-04 09:44:37.322444+05	2
475	54	111	8113	3993	2026-02-03 16:02:46.881919+05	2026-02-03 16:10:50.237875+05	29
509	55	113	8176	4137	2026-02-04 09:33:54.566267+05	2026-02-04 09:44:37.352189+05	2
508	55	113	8177	4138	2026-02-04 09:33:40.328585+05	2026-02-04 09:44:37.381534+05	2
507	55	113	8178	4139	2026-02-04 09:33:38.311792+05	2026-02-04 09:44:37.426327+05	2
506	55	113	8179	4140	2026-02-04 09:33:33.500013+05	2026-02-04 09:44:37.448054+05	2
505	55	113	8180	4141	2026-02-04 09:33:30.470238+05	2026-02-04 09:44:37.47157+05	2
504	55	113	8181	4142	2026-02-04 09:33:04.515946+05	2026-02-04 09:44:37.500715+05	2
503	55	113	8182	4143	2026-02-04 09:32:58.726143+05	2026-02-04 09:44:37.525498+05	2
502	55	113	8183	4144	2026-02-04 09:32:38.884838+05	2026-02-04 09:44:37.553452+05	2
501	55	113	8184	4145	2026-02-04 09:32:18.113045+05	2026-02-04 09:44:37.575995+05	2
500	55	113	8185	4146	2026-02-04 09:32:13.874691+05	2026-02-04 09:44:37.604071+05	2
499	55	113	8186	4147	2026-02-04 09:32:11.33395+05	2026-02-04 09:44:37.633689+05	2
498	55	113	8187	4148	2026-02-04 09:32:06.567861+05	2026-02-04 09:44:37.658371+05	2
497	55	113	8188	4149	2026-02-04 09:32:04.746797+05	2026-02-04 09:44:37.687805+05	2
496	55	113	8189	4150	2026-02-04 09:32:01.961402+05	2026-02-04 09:44:37.713372+05	2
495	55	113	8190	4151	2026-02-04 09:32:00.029569+05	2026-02-04 09:44:37.737183+05	2
494	55	113	8191	4152	2026-02-04 09:31:56.486341+05	2026-02-04 09:44:37.760051+05	2
493	55	113	8192	4153	2026-02-04 09:31:54.3333+05	2026-02-04 09:44:37.789738+05	2
492	55	113	8193	4154	2026-02-04 09:31:51.957969+05	2026-02-04 09:44:37.835715+05	2
476	54	111	8114	3994	2026-02-03 16:02:46.915645+05	2026-02-03 16:10:57.045383+05	23
491	55	113	8194	4155	2026-02-04 09:31:49.294643+05	2026-02-04 09:44:37.860462+05	2
490	55	113	8195	4156	2026-02-04 09:31:46.932871+05	2026-02-04 09:44:37.886392+05	2
477	55	113	8157	4118	2026-02-04 09:28:18.413978+05	2026-02-04 09:44:36.482261+05	2
478	55	113	8158	4119	2026-02-04 09:30:06.931271+05	2026-02-04 09:44:36.509057+05	2
479	55	113	8159	4120	2026-02-04 09:30:13.394939+05	2026-02-04 09:44:36.541604+05	2
515	55	113	8160	4121	2026-02-04 09:39:47.594671+05	2026-02-04 09:44:36.572928+05	111
480	55	113	8161	4122	2026-02-04 09:30:35.327413+05	2026-02-04 09:44:36.602314+05	2
481	55	113	8162	4123	2026-02-04 09:30:37.442541+05	2026-02-04 09:44:36.640389+05	2
482	55	113	8163	4124	2026-02-04 09:30:43.181125+05	2026-02-04 09:44:36.667666+05	2
483	55	113	8164	4125	2026-02-04 09:30:46.498373+05	2026-02-04 09:44:36.706883+05	2
484	55	113	8165	4126	2026-02-04 09:30:48.863623+05	2026-02-04 09:44:36.741783+05	2
514	55	113	8166	4127	2026-02-04 09:36:27.932707+05	2026-02-04 09:44:36.77046+05	2
485	55	113	8167	4128	2026-02-04 09:31:04.564685+05	2026-02-04 09:44:36.801434+05	2
541	55	112	8139	4181	2026-02-04 10:12:51.086874+05	2026-02-04 10:12:51.086874+05	1
516	55	112	8140	4182	2026-02-04 10:11:35.670401+05	2026-02-04 10:12:51.111943+05	100
542	55	112	8141	4183	2026-02-04 10:12:51.136949+05	2026-02-04 10:12:51.136949+05	1
543	55	112	8142	4184	2026-02-04 10:12:51.164+05	2026-02-04 10:12:51.164+05	1
544	55	112	8143	4185	2026-02-04 10:12:51.19126+05	2026-02-04 10:12:51.19126+05	1
545	55	112	8144	4186	2026-02-04 10:12:51.21882+05	2026-02-04 10:12:51.21882+05	1
546	55	112	8145	4187	2026-02-04 10:12:51.247622+05	2026-02-04 10:12:51.247622+05	1
547	55	112	8146	4188	2026-02-04 10:12:51.273683+05	2026-02-04 10:12:51.273683+05	1
548	55	112	8147	4189	2026-02-04 10:12:51.29699+05	2026-02-04 10:12:51.29699+05	1
549	55	112	8148	4190	2026-02-04 10:12:51.329596+05	2026-02-04 10:12:51.329596+05	1
550	55	112	8149	4191	2026-02-04 10:12:51.35824+05	2026-02-04 10:12:51.35824+05	1
551	55	112	8150	4192	2026-02-04 10:12:51.393013+05	2026-02-04 10:12:51.393013+05	1
553	55	112	8152	4194	2026-02-04 10:12:51.44933+05	2026-02-04 10:12:51.44933+05	1
517	55	112	8115	4157	2026-02-04 10:12:50.44594+05	2026-02-04 10:12:50.44594+05	1
518	55	112	8116	4158	2026-02-04 10:12:50.473994+05	2026-02-04 10:12:50.473994+05	1
519	55	112	8117	4159	2026-02-04 10:12:50.50494+05	2026-02-04 10:12:50.50494+05	1
520	55	112	8118	4160	2026-02-04 10:12:50.530317+05	2026-02-04 10:12:50.530317+05	1
521	55	112	8119	4161	2026-02-04 10:12:50.553574+05	2026-02-04 10:12:50.553574+05	1
522	55	112	8120	4162	2026-02-04 10:12:50.577444+05	2026-02-04 10:12:50.577444+05	1
523	55	112	8121	4163	2026-02-04 10:12:50.607244+05	2026-02-04 10:12:50.607244+05	1
524	55	112	8122	4164	2026-02-04 10:12:50.639273+05	2026-02-04 10:12:50.639273+05	1
525	55	112	8123	4165	2026-02-04 10:12:50.663768+05	2026-02-04 10:12:50.663768+05	1
526	55	112	8124	4166	2026-02-04 10:12:50.689528+05	2026-02-04 10:12:50.689528+05	1
527	55	112	8125	4167	2026-02-04 10:12:50.714056+05	2026-02-04 10:12:50.714056+05	1
528	55	112	8126	4168	2026-02-04 10:12:50.740963+05	2026-02-04 10:12:50.740963+05	1
529	55	112	8127	4169	2026-02-04 10:12:50.767271+05	2026-02-04 10:12:50.767271+05	1
530	55	112	8128	4170	2026-02-04 10:12:50.795873+05	2026-02-04 10:12:50.795873+05	1
531	55	112	8129	4171	2026-02-04 10:12:50.821152+05	2026-02-04 10:12:50.821152+05	1
532	55	112	8130	4172	2026-02-04 10:12:50.849536+05	2026-02-04 10:12:50.849536+05	1
533	55	112	8131	4173	2026-02-04 10:12:50.87604+05	2026-02-04 10:12:50.87604+05	1
534	55	112	8132	4174	2026-02-04 10:12:50.90223+05	2026-02-04 10:12:50.90223+05	1
535	55	112	8133	4175	2026-02-04 10:12:50.924456+05	2026-02-04 10:12:50.924456+05	1
536	55	112	8134	4176	2026-02-04 10:12:50.948562+05	2026-02-04 10:12:50.948562+05	1
537	55	112	8135	4177	2026-02-04 10:12:50.984916+05	2026-02-04 10:12:50.984916+05	1
538	55	112	8136	4178	2026-02-04 10:12:51.009717+05	2026-02-04 10:12:51.009717+05	1
539	55	112	8137	4179	2026-02-04 10:12:51.035215+05	2026-02-04 10:12:51.035215+05	1
552	55	112	8151	4193	2026-02-04 10:12:51.426726+05	2026-02-04 10:12:51.426726+05	1
540	55	112	8138	4180	2026-02-04 10:12:51.062335+05	2026-02-04 10:12:51.062335+05	1
554	55	112	8153	4195	2026-02-04 10:12:51.471105+05	2026-02-04 10:12:51.471105+05	1
555	55	112	8154	4196	2026-02-04 10:12:51.496629+05	2026-02-04 10:12:51.496629+05	1
556	55	112	8155	4197	2026-02-04 10:12:51.531166+05	2026-02-04 10:12:51.531166+05	1
557	55	112	8156	4198	2026-02-04 10:12:51.552471+05	2026-02-04 10:12:51.552471+05	1
561	56	113	8160	4244	2026-02-04 15:15:10.201296+05	2026-02-04 15:38:04.285698+05	4
562	56	113	8161	4245	2026-02-04 15:15:14.049033+05	2026-02-04 15:38:04.318624+05	4
563	56	113	8162	4246	2026-02-04 15:15:17.435229+05	2026-02-04 15:38:04.347193+05	4
559	56	113	8158	4242	2026-02-04 15:15:02.776276+05	2026-02-04 15:38:04.221538+05	4
560	56	113	8159	4243	2026-02-04 15:15:07.051048+05	2026-02-04 15:38:04.256007+05	4
594	56	113	8193	4277	2026-02-04 15:17:31.099462+05	2026-02-04 15:38:07.745671+05	4
596	56	113	8195	4279	2026-02-04 15:20:44.046007+05	2026-02-04 15:38:07.81361+05	9
572	56	113	8171	4255	2026-02-04 15:16:07.928387+05	2026-02-04 15:38:04.649694+05	4
574	56	113	8173	4257	2026-02-04 15:16:14.266466+05	2026-02-04 15:38:06.55722+05	4
575	56	113	8174	4258	2026-02-04 15:16:18.262949+05	2026-02-04 15:38:06.836686+05	4
576	56	113	8175	4259	2026-02-04 15:16:22.540729+05	2026-02-04 15:38:06.873716+05	4
577	56	113	8176	4260	2026-02-04 15:16:28.376109+05	2026-02-04 15:38:06.908556+05	4
578	56	113	8177	4261	2026-02-04 15:16:31.728322+05	2026-02-04 15:38:06.953772+05	4
579	56	113	8178	4262	2026-02-04 15:16:35.41844+05	2026-02-04 15:38:06.994258+05	4
580	56	113	8179	4263	2026-02-04 15:16:39.201502+05	2026-02-04 15:38:07.025196+05	4
581	56	113	8180	4264	2026-02-04 15:16:48.841457+05	2026-02-04 15:38:07.296685+05	4
582	56	113	8181	4265	2026-02-04 15:16:52.01514+05	2026-02-04 15:38:07.336003+05	4
583	56	113	8182	4266	2026-02-04 15:16:55.586152+05	2026-02-04 15:38:07.368495+05	4
584	56	113	8183	4267	2026-02-04 15:16:58.702186+05	2026-02-04 15:38:07.403189+05	4
585	56	113	8184	4268	2026-02-04 15:17:00.337901+05	2026-02-04 15:38:07.44092+05	4
586	56	113	8185	4269	2026-02-04 15:17:03.880193+05	2026-02-04 15:38:07.472053+05	4
587	56	113	8186	4270	2026-02-04 15:17:06.846682+05	2026-02-04 15:38:07.508861+05	4
588	56	113	8187	4271	2026-02-04 15:17:10.705316+05	2026-02-04 15:38:07.545902+05	4
589	56	113	8188	4272	2026-02-04 15:17:14.203261+05	2026-02-04 15:38:07.57992+05	4
558	56	113	8157	4241	2026-02-04 15:14:51.636788+05	2026-02-04 15:38:04.18467+05	4
591	56	113	8190	4274	2026-02-04 15:17:20.851554+05	2026-02-04 15:38:07.647682+05	4
592	56	113	8191	4275	2026-02-04 15:17:24.79271+05	2026-02-04 15:38:07.678669+05	4
564	56	113	8163	4247	2026-02-04 15:15:32.66416+05	2026-02-04 15:38:04.380446+05	4
569	56	113	8168	4252	2026-02-04 15:15:55.349974+05	2026-02-04 15:38:04.553093+05	4
595	56	113	8194	4278	2026-02-04 15:19:56.210771+05	2026-02-04 15:38:07.775494+05	124
571	56	113	8170	4254	2026-02-04 15:16:04.574088+05	2026-02-04 15:38:04.619557+05	4
573	56	113	8172	4256	2026-02-04 15:16:11.127548+05	2026-02-04 15:38:06.525454+05	4
590	56	113	8189	4273	2026-02-04 15:17:18.491186+05	2026-02-04 15:38:07.613935+05	4
597	56	112	8115	4280	2026-02-04 15:23:29.813744+05	2026-02-04 15:23:29.813744+05	1
598	56	112	8116	4281	2026-02-04 15:23:29.844394+05	2026-02-04 15:23:29.844394+05	1
599	56	112	8117	4282	2026-02-04 15:23:29.879731+05	2026-02-04 15:23:29.879731+05	1
600	56	112	8118	4283	2026-02-04 15:23:29.913577+05	2026-02-04 15:23:29.913577+05	1
601	56	112	8119	4284	2026-02-04 15:23:29.948772+05	2026-02-04 15:23:29.948772+05	1
602	56	112	8120	4285	2026-02-04 15:23:29.981824+05	2026-02-04 15:23:29.981824+05	1
603	56	112	8121	4286	2026-02-04 15:23:30.010576+05	2026-02-04 15:23:30.010576+05	1
604	56	112	8122	4287	2026-02-04 15:23:30.048424+05	2026-02-04 15:23:30.048424+05	1
605	56	112	8123	4288	2026-02-04 15:23:30.083611+05	2026-02-04 15:23:30.083611+05	1
606	56	112	8124	4289	2026-02-04 15:23:30.118689+05	2026-02-04 15:23:30.118689+05	1
607	56	112	8125	4290	2026-02-04 15:23:30.15211+05	2026-02-04 15:23:30.15211+05	1
608	56	112	8126	4291	2026-02-04 15:23:30.186906+05	2026-02-04 15:23:30.186906+05	1
609	56	112	8127	4292	2026-02-04 15:23:30.223539+05	2026-02-04 15:23:30.223539+05	1
610	56	112	8128	4293	2026-02-04 15:23:30.263817+05	2026-02-04 15:23:30.263817+05	1
611	56	112	8129	4294	2026-02-04 15:23:30.543919+05	2026-02-04 15:23:30.543919+05	1
612	56	112	8130	4295	2026-02-04 15:23:30.575009+05	2026-02-04 15:23:30.575009+05	1
613	56	112	8131	4296	2026-02-04 15:23:30.61345+05	2026-02-04 15:23:30.61345+05	1
614	56	112	8132	4297	2026-02-04 15:23:30.648347+05	2026-02-04 15:23:30.648347+05	1
615	56	112	8133	4298	2026-02-04 15:23:30.681401+05	2026-02-04 15:23:30.681401+05	1
616	56	112	8134	4299	2026-02-04 15:23:30.71229+05	2026-02-04 15:23:30.71229+05	1
617	56	112	8135	4300	2026-02-04 15:23:30.740732+05	2026-02-04 15:23:30.740732+05	1
618	56	112	8136	4301	2026-02-04 15:23:30.766681+05	2026-02-04 15:23:30.766681+05	1
619	56	112	8137	4302	2026-02-04 15:23:30.800585+05	2026-02-04 15:23:30.800585+05	1
620	56	112	8138	4303	2026-02-04 15:23:30.832912+05	2026-02-04 15:23:30.832912+05	1
621	56	112	8139	4304	2026-02-04 15:23:30.866093+05	2026-02-04 15:23:30.866093+05	1
622	56	112	8140	4305	2026-02-04 15:23:30.892939+05	2026-02-04 15:23:30.892939+05	1
623	56	112	8141	4306	2026-02-04 15:23:30.921469+05	2026-02-04 15:23:30.921469+05	1
624	56	112	8142	4307	2026-02-04 15:23:30.955165+05	2026-02-04 15:23:30.955165+05	1
625	56	112	8143	4308	2026-02-04 15:23:30.992444+05	2026-02-04 15:23:30.992444+05	1
631	56	112	8149	4314	2026-02-04 15:23:31.433578+05	2026-02-04 15:23:31.433578+05	1
632	56	112	8150	4315	2026-02-04 15:23:31.469344+05	2026-02-04 15:23:31.469344+05	1
566	56	113	8165	4249	2026-02-04 15:15:42.220561+05	2026-02-04 15:38:04.450247+05	4
567	56	113	8166	4250	2026-02-04 15:15:44.599058+05	2026-02-04 15:38:04.483926+05	4
626	56	112	8144	4309	2026-02-04 15:23:31.026445+05	2026-02-04 15:23:31.026445+05	1
568	56	113	8167	4251	2026-02-04 15:15:49.836485+05	2026-02-04 15:38:04.520162+05	4
593	56	113	8192	4276	2026-02-04 15:17:27.919153+05	2026-02-04 15:38:07.712907+05	4
627	56	112	8145	4310	2026-02-04 15:23:31.061605+05	2026-02-04 15:23:31.061605+05	1
628	56	112	8146	4311	2026-02-04 15:23:31.095888+05	2026-02-04 15:23:31.095888+05	1
629	56	112	8147	4312	2026-02-04 15:23:31.37672+05	2026-02-04 15:23:31.37672+05	1
630	56	112	8148	4313	2026-02-04 15:23:31.404355+05	2026-02-04 15:23:31.404355+05	1
633	56	112	8151	4316	2026-02-04 15:23:31.504891+05	2026-02-04 15:23:31.504891+05	1
634	56	112	8152	4317	2026-02-04 15:23:31.542084+05	2026-02-04 15:23:31.542084+05	1
635	56	112	8153	4318	2026-02-04 15:23:31.574044+05	2026-02-04 15:23:31.574044+05	1
636	56	112	8154	4319	2026-02-04 15:23:31.611799+05	2026-02-04 15:23:31.611799+05	1
637	56	112	8155	4320	2026-02-04 15:23:31.650596+05	2026-02-04 15:23:31.650596+05	1
638	56	112	8156	4321	2026-02-04 15:23:31.68333+05	2026-02-04 15:23:31.68333+05	1
642	56	111	8110	4359	2026-02-04 15:25:07.09221+05	2026-02-04 15:37:33.377394+05	7
643	56	111	8111	4360	2026-02-04 15:25:09.491777+05	2026-02-04 15:37:33.401744+05	6
646	56	111	8073	4322	2026-02-04 15:37:31.803173+05	2026-02-04 15:37:31.803173+05	1
647	56	111	8074	4323	2026-02-04 15:37:31.834292+05	2026-02-04 15:37:31.834292+05	1
648	56	111	8075	4324	2026-02-04 15:37:31.86563+05	2026-02-04 15:37:31.86563+05	1
649	56	111	8076	4325	2026-02-04 15:37:31.892035+05	2026-02-04 15:37:31.892035+05	1
650	56	111	8077	4326	2026-02-04 15:37:31.917065+05	2026-02-04 15:37:31.917065+05	1
651	56	111	8078	4327	2026-02-04 15:37:31.945+05	2026-02-04 15:37:31.945+05	1
656	56	111	8083	4332	2026-02-04 15:37:32.570952+05	2026-02-04 15:37:32.570952+05	1
657	56	111	8084	4333	2026-02-04 15:37:32.60345+05	2026-02-04 15:37:32.60345+05	1
652	56	111	8079	4328	2026-02-04 15:37:31.970392+05	2026-02-04 15:37:31.970392+05	1
653	56	111	8080	4329	2026-02-04 15:37:32.006915+05	2026-02-04 15:37:32.006915+05	1
654	56	111	8081	4330	2026-02-04 15:37:32.034544+05	2026-02-04 15:37:32.034544+05	1
655	56	111	8082	4331	2026-02-04 15:37:32.294477+05	2026-02-04 15:37:32.294477+05	1
644	56	111	8113	4362	2026-02-04 15:26:49.771081+05	2026-02-04 15:37:33.46414+05	2
640	56	111	8108	4357	2026-02-04 15:24:59.822857+05	2026-02-04 15:37:33.319626+05	7
641	56	111	8109	4358	2026-02-04 15:25:05.006767+05	2026-02-04 15:37:33.351153+05	7
658	56	111	8085	4334	2026-02-04 15:37:32.635553+05	2026-02-04 15:37:32.635553+05	1
659	56	111	8086	4335	2026-02-04 15:37:32.663493+05	2026-02-04 15:37:32.663493+05	1
660	56	111	8087	4336	2026-02-04 15:37:32.695816+05	2026-02-04 15:37:32.695816+05	1
661	56	111	8088	4337	2026-02-04 15:37:32.725814+05	2026-02-04 15:37:32.725814+05	1
662	56	111	8089	4338	2026-02-04 15:37:32.750367+05	2026-02-04 15:37:32.750367+05	1
663	56	111	8090	4339	2026-02-04 15:37:32.776475+05	2026-02-04 15:37:32.776475+05	1
664	56	111	8091	4340	2026-02-04 15:37:32.804831+05	2026-02-04 15:37:32.804831+05	1
665	56	111	8092	4341	2026-02-04 15:37:32.834567+05	2026-02-04 15:37:32.834567+05	1
666	56	111	8093	4342	2026-02-04 15:37:32.865076+05	2026-02-04 15:37:32.865076+05	1
667	56	111	8094	4343	2026-02-04 15:37:32.895959+05	2026-02-04 15:37:32.895959+05	1
645	56	111	8114	4363	2026-02-04 15:26:51.609668+05	2026-02-04 15:37:33.495476+05	2
565	56	113	8164	4248	2026-02-04 15:15:39.371415+05	2026-02-04 15:38:04.418006+05	4
668	56	111	8095	4344	2026-02-04 15:37:32.92517+05	2026-02-04 15:37:32.92517+05	1
669	56	111	8096	4345	2026-02-04 15:37:32.953584+05	2026-02-04 15:37:32.953584+05	1
670	56	111	8097	4346	2026-02-04 15:37:32.987097+05	2026-02-04 15:37:32.987097+05	1
671	56	111	8098	4347	2026-02-04 15:37:33.026066+05	2026-02-04 15:37:33.026066+05	1
672	56	111	8099	4348	2026-02-04 15:37:33.056021+05	2026-02-04 15:37:33.056021+05	1
673	56	111	8100	4349	2026-02-04 15:37:33.083327+05	2026-02-04 15:37:33.083327+05	1
674	56	111	8101	4350	2026-02-04 15:37:33.108478+05	2026-02-04 15:37:33.108478+05	1
675	56	111	8102	4351	2026-02-04 15:37:33.136174+05	2026-02-04 15:37:33.136174+05	1
676	56	111	8103	4352	2026-02-04 15:37:33.161541+05	2026-02-04 15:37:33.161541+05	1
677	56	111	8104	4353	2026-02-04 15:37:33.19254+05	2026-02-04 15:37:33.19254+05	1
678	56	111	8105	4354	2026-02-04 15:37:33.222726+05	2026-02-04 15:37:33.222726+05	1
679	56	111	8106	4355	2026-02-04 15:37:33.252484+05	2026-02-04 15:37:33.252484+05	1
639	56	111	8107	4356	2026-02-04 15:24:57.787718+05	2026-02-04 15:37:33.287526+05	11
680	56	111	8112	4361	2026-02-04 15:37:33.430988+05	2026-02-04 15:37:33.430988+05	1
570	56	113	8169	4253	2026-02-04 15:16:00.155347+05	2026-02-04 15:38:04.591329+05	4
736	56	118	8246	4681	2026-02-25 12:31:58.155525+05	2026-02-25 12:31:58.155525+05	1
685	60	113	8157	4403	2026-02-17 10:36:25.948243+05	2026-02-25 12:07:58.159157+05	6
686	60	113	8158	4404	2026-02-17 10:37:31.274828+05	2026-02-25 12:07:58.193515+05	6
687	60	113	8159	4405	2026-02-17 10:37:32.839704+05	2026-02-25 12:07:58.222359+05	6
722	60	113	8160	4406	2026-02-17 11:39:34.086886+05	2026-02-25 12:07:58.250575+05	6
690	60	113	8161	4407	2026-02-17 11:36:46.234086+05	2026-02-25 12:07:58.287996+05	6
689	60	113	8162	4408	2026-02-17 11:34:20.108087+05	2026-02-25 12:07:58.328905+05	6
691	60	113	8163	4409	2026-02-17 11:36:51.912902+05	2026-02-25 12:07:58.364915+05	6
681	55	111	8098	4224	2026-02-06 12:29:15.52503+05	2026-02-06 12:29:46.317893+05	91
682	55	111	8099	4225	2026-02-06 12:30:02.423115+05	2026-02-06 12:30:03.290214+05	2
683	55	111	8097	4223	2026-02-06 12:32:54.462974+05	2026-02-06 12:32:56.359731+05	2
692	60	113	8164	4410	2026-02-17 11:36:53.836631+05	2026-02-25 12:07:58.398665+05	6
693	60	113	8165	4411	2026-02-17 11:36:57.399159+05	2026-02-25 12:07:58.430216+05	6
694	60	113	8166	4412	2026-02-17 11:37:02.72307+05	2026-02-25 12:07:58.468953+05	6
695	60	113	8167	4413	2026-02-17 11:37:06.228933+05	2026-02-25 12:07:58.505487+05	6
696	60	113	8168	4414	2026-02-17 11:37:12.397552+05	2026-02-25 12:07:58.544197+05	6
697	60	113	8169	4415	2026-02-17 11:37:20.08328+05	2026-02-25 12:07:58.576722+05	6
698	60	113	8170	4416	2026-02-17 11:37:21.776758+05	2026-02-25 12:07:58.626266+05	6
699	60	113	8171	4417	2026-02-17 11:37:24.823437+05	2026-02-25 12:07:58.661009+05	6
700	60	113	8172	4418	2026-02-17 11:37:26.152539+05	2026-02-25 12:07:58.690069+05	6
701	60	113	8173	4419	2026-02-17 11:37:28.471402+05	2026-02-25 12:07:58.722652+05	6
702	60	113	8174	4420	2026-02-17 11:37:30.826301+05	2026-02-25 12:07:58.759135+05	6
703	60	113	8175	4421	2026-02-17 11:37:34.039319+05	2026-02-25 12:07:58.789762+05	6
704	60	113	8176	4422	2026-02-17 11:37:37.606456+05	2026-02-25 12:07:58.84797+05	6
684	58	113	8157	4364	2026-02-12 12:48:06.338107+05	2026-02-12 12:56:19.31292+05	15
705	60	113	8177	4423	2026-02-17 11:37:39.459933+05	2026-02-25 12:07:58.884482+05	6
719	60	113	8191	4437	2026-02-17 11:38:58.847317+05	2026-02-25 12:07:59.396425+05	6
720	60	113	8192	4438	2026-02-17 11:39:00.885119+05	2026-02-25 12:07:59.425789+05	6
721	60	113	8193	4439	2026-02-17 11:39:02.505601+05	2026-02-25 12:07:59.461432+05	6
723	60	113	8194	4440	2026-02-17 11:39:44.401029+05	2026-02-25 12:07:59.499398+05	5
688	60	113	8195	4441	2026-02-17 10:38:09.375721+05	2026-02-25 12:07:59.561066+05	8
737	56	118	8247	4682	2026-02-25 12:31:58.354415+05	2026-02-25 12:31:58.354415+05	1
738	56	118	8248	4683	2026-02-25 12:31:58.532473+05	2026-02-25 12:31:58.532473+05	1
739	56	118	8249	4684	2026-02-25 12:31:58.66152+05	2026-02-25 12:31:58.66152+05	1
740	56	118	8250	4685	2026-02-25 12:31:58.887757+05	2026-02-25 12:31:58.887757+05	1
741	56	118	8251	4686	2026-02-25 12:31:59.019182+05	2026-02-25 12:31:59.019182+05	1
706	60	113	8178	4424	2026-02-17 11:37:45.242324+05	2026-02-25 12:07:58.921108+05	6
707	60	113	8179	4425	2026-02-17 11:38:06.20136+05	2026-02-25 12:07:58.955532+05	6
708	60	113	8180	4426	2026-02-17 11:38:07.942543+05	2026-02-25 12:07:58.988961+05	6
711	60	113	8181	4427	2026-02-17 11:38:36.734176+05	2026-02-25 12:07:59.049586+05	6
709	60	113	8182	4428	2026-02-17 11:38:17.881889+05	2026-02-25 12:07:59.081925+05	6
724	60	111	8113	4524	2026-02-25 12:03:25.977601+05	2026-02-25 12:03:25.977601+05	1
725	60	111	8114	4525	2026-02-25 12:03:27.260079+05	2026-02-25 12:03:27.260079+05	1
710	60	113	8183	4429	2026-02-17 11:38:20.250448+05	2026-02-25 12:07:59.117256+05	6
712	60	113	8184	4430	2026-02-17 11:38:41.889308+05	2026-02-25 12:07:59.15431+05	6
713	60	113	8185	4431	2026-02-17 11:38:43.323202+05	2026-02-25 12:07:59.190236+05	6
714	60	113	8186	4432	2026-02-17 11:38:45.064717+05	2026-02-25 12:07:59.225057+05	6
742	56	118	8252	4687	2026-02-25 12:31:59.102672+05	2026-02-25 12:31:59.102672+05	1
743	56	118	8253	4688	2026-02-25 12:31:59.258196+05	2026-02-25 12:31:59.258196+05	1
744	56	118	8254	4689	2026-02-25 12:31:59.360666+05	2026-02-25 12:31:59.360666+05	1
745	56	118	8255	4690	2026-02-25 12:31:59.487334+05	2026-02-25 12:31:59.487334+05	1
746	56	118	8256	4691	2026-02-25 12:31:59.577392+05	2026-02-25 12:31:59.577392+05	1
747	56	118	8257	4692	2026-02-25 12:31:59.651277+05	2026-02-25 12:31:59.651277+05	1
748	56	118	8258	4693	2026-02-25 12:31:59.807293+05	2026-02-25 12:31:59.807293+05	1
749	56	118	8259	4694	2026-02-25 12:31:59.962023+05	2026-02-25 12:31:59.962023+05	1
750	56	118	8260	4695	2026-02-25 12:32:00.10279+05	2026-02-25 12:32:00.10279+05	1
751	56	118	8261	4696	2026-02-25 12:32:00.285242+05	2026-02-25 12:32:00.285242+05	1
752	56	118	8262	4697	2026-02-25 12:32:00.407959+05	2026-02-25 12:32:00.407959+05	1
753	56	118	8263	4698	2026-02-25 12:32:00.579032+05	2026-02-25 12:32:00.579032+05	1
754	56	118	8264	4699	2026-02-25 12:32:00.721549+05	2026-02-25 12:32:00.721549+05	1
755	56	118	8265	4700	2026-02-25 12:32:00.908052+05	2026-02-25 12:32:00.908052+05	1
756	56	118	8266	4701	2026-02-25 12:32:01.024838+05	2026-02-25 12:32:01.024838+05	1
757	56	118	8267	4702	2026-02-25 12:32:01.474306+05	2026-02-25 12:32:01.474306+05	1
758	56	118	8268	4703	2026-02-25 12:32:01.670776+05	2026-02-25 12:32:01.670776+05	1
759	56	118	8269	4704	2026-02-25 12:32:01.827663+05	2026-02-25 12:32:01.827663+05	1
727	56	118	8272	4707	2026-02-25 12:28:56.48066+05	2026-02-25 12:32:02.635091+05	12
728	56	118	8238	4673	2026-02-25 12:31:56.229158+05	2026-02-25 12:31:56.229158+05	1
729	56	118	8239	4674	2026-02-25 12:31:56.390433+05	2026-02-25 12:31:56.390433+05	1
730	56	118	8240	4675	2026-02-25 12:31:56.500402+05	2026-02-25 12:31:56.500402+05	1
731	56	118	8241	4676	2026-02-25 12:31:56.796827+05	2026-02-25 12:31:56.796827+05	1
732	56	118	8242	4677	2026-02-25 12:31:56.938371+05	2026-02-25 12:31:56.938371+05	1
733	56	118	8243	4678	2026-02-25 12:31:57.062667+05	2026-02-25 12:31:57.062667+05	1
715	60	113	8187	4433	2026-02-17 11:38:49.795566+05	2026-02-25 12:07:59.262649+05	6
716	60	113	8188	4434	2026-02-17 11:38:51.877781+05	2026-02-25 12:07:59.30491+05	6
717	60	113	8189	4435	2026-02-17 11:38:54.095959+05	2026-02-25 12:07:59.338903+05	6
718	60	113	8190	4436	2026-02-17 11:38:55.827689+05	2026-02-25 12:07:59.368736+05	6
734	56	118	8244	4679	2026-02-25 12:31:57.79301+05	2026-02-25 12:31:57.79301+05	1
760	56	118	8270	4705	2026-02-25 12:32:02.053091+05	2026-02-25 12:32:02.053091+05	1
735	56	118	8245	4680	2026-02-25 12:31:57.925438+05	2026-02-25 12:31:57.925438+05	1
726	56	118	8271	4706	2026-02-25 12:28:52.783707+05	2026-02-25 12:32:02.37466+05	111
762	55	118	8239	4856	2026-02-27 08:33:33.297974+05	2026-02-27 08:33:33.297974+05	1
763	55	118	8240	4857	2026-02-27 08:33:33.332981+05	2026-02-27 08:33:33.332981+05	1
764	55	118	8241	4858	2026-02-27 08:33:33.393558+05	2026-02-27 08:33:33.393558+05	1
765	55	118	8242	4859	2026-02-27 08:33:33.443066+05	2026-02-27 08:33:33.443066+05	1
766	55	118	8243	4860	2026-02-27 08:33:33.473701+05	2026-02-27 08:33:33.473701+05	1
767	55	118	8244	4861	2026-02-27 08:33:33.503581+05	2026-02-27 08:33:33.503581+05	1
768	55	118	8245	4862	2026-02-27 08:33:33.536235+05	2026-02-27 08:33:33.536235+05	1
769	55	118	8246	4863	2026-02-27 08:33:33.563102+05	2026-02-27 08:33:33.563102+05	1
770	55	118	8247	4864	2026-02-27 08:33:33.59687+05	2026-02-27 08:33:33.59687+05	1
771	55	118	8248	4865	2026-02-27 08:33:33.624927+05	2026-02-27 08:33:33.624927+05	1
772	55	118	8249	4866	2026-02-27 08:33:33.656516+05	2026-02-27 08:33:33.656516+05	1
773	55	118	8250	4867	2026-02-27 08:33:33.699085+05	2026-02-27 08:33:33.699085+05	1
774	55	118	8251	4868	2026-02-27 08:33:33.73409+05	2026-02-27 08:33:33.73409+05	1
775	55	118	8252	4869	2026-02-27 08:33:33.767924+05	2026-02-27 08:33:33.767924+05	1
776	55	118	8253	4870	2026-02-27 08:33:33.79928+05	2026-02-27 08:33:33.79928+05	1
777	55	118	8254	4871	2026-02-27 08:33:33.847314+05	2026-02-27 08:33:33.847314+05	1
778	55	118	8255	4872	2026-02-27 08:33:33.892844+05	2026-02-27 08:33:33.892844+05	1
779	55	118	8256	4873	2026-02-27 08:33:33.925666+05	2026-02-27 08:33:33.925666+05	1
780	55	118	8257	4874	2026-02-27 08:33:33.956022+05	2026-02-27 08:33:33.956022+05	1
781	55	118	8258	4875	2026-02-27 08:33:33.994591+05	2026-02-27 08:33:33.994591+05	1
782	55	118	8259	4876	2026-02-27 08:33:34.035+05	2026-02-27 08:33:34.035+05	1
783	55	118	8260	4877	2026-02-27 08:33:34.065114+05	2026-02-27 08:33:34.065114+05	1
784	55	118	8261	4878	2026-02-27 08:33:34.09226+05	2026-02-27 08:33:34.09226+05	1
785	55	118	8262	4879	2026-02-27 08:33:34.124024+05	2026-02-27 08:33:34.124024+05	1
786	55	118	8263	4880	2026-02-27 08:33:34.156628+05	2026-02-27 08:33:34.156628+05	1
787	55	118	8264	4881	2026-02-27 08:33:34.187304+05	2026-02-27 08:33:34.187304+05	1
788	55	118	8265	4882	2026-02-27 08:33:34.217513+05	2026-02-27 08:33:34.217513+05	1
789	55	118	8266	4883	2026-02-27 08:33:34.26621+05	2026-02-27 08:33:34.26621+05	1
790	55	118	8267	4884	2026-02-27 08:33:34.311577+05	2026-02-27 08:33:34.311577+05	1
791	55	118	8268	4885	2026-02-27 08:33:34.343624+05	2026-02-27 08:33:34.343624+05	1
792	55	118	8269	4886	2026-02-27 08:33:34.381624+05	2026-02-27 08:33:34.381624+05	1
793	55	118	8270	4887	2026-02-27 08:33:34.404664+05	2026-02-27 08:33:34.404664+05	1
794	55	118	8271	4888	2026-02-27 08:33:34.434442+05	2026-02-27 08:33:34.434442+05	1
795	55	118	8272	4889	2026-02-27 08:33:34.467481+05	2026-02-27 08:33:34.467481+05	1
841	60	122	8347	5132	2026-03-18 09:49:56.112433+05	2026-03-18 09:50:35.310365+05	33
842	58	111	8085	5196	2026-03-30 16:34:39.1275+05	2026-03-30 16:34:39.1275+05	1
843	58	111	8092	5203	2026-03-30 16:34:56.398623+05	2026-03-30 16:34:56.398623+05	1
837	56	122	8356	5099	2026-03-16 13:43:08.736403+05	2026-03-16 14:18:12.85027+05	171
838	61	122	8356	5015	2026-03-16 14:27:07.048389+05	2026-03-16 14:27:07.048389+05	1
839	60	122	8356	5141	2026-03-17 09:37:31.822987+05	2026-03-17 09:37:31.822987+05	1
836	56	122	8355	5098	2026-03-16 13:43:08.695868+05	2026-03-16 14:13:57.094518+05	85
840	54	122	8356	5183	2026-03-18 09:45:59.543573+05	2026-03-18 09:46:18.505142+05	3
812	56	122	8331	5074	2026-03-16 13:43:07.699291+05	2026-03-16 13:48:19.225586+05	25
761	55	118	8238	4855	2026-02-27 08:33:33.264861+05	2026-02-27 08:54:03.877064+05	110
796	56	122	8315	5058	2026-03-16 13:43:06.915332+05	2026-03-16 13:43:06.915332+05	1
797	56	122	8316	5059	2026-03-16 13:43:07.003412+05	2026-03-16 13:43:07.003412+05	1
798	56	122	8317	5060	2026-03-16 13:43:07.075467+05	2026-03-16 13:43:07.075467+05	1
799	56	122	8318	5061	2026-03-16 13:43:07.14044+05	2026-03-16 13:43:07.14044+05	1
800	56	122	8319	5062	2026-03-16 13:43:07.190022+05	2026-03-16 13:43:07.190022+05	1
801	56	122	8320	5063	2026-03-16 13:43:07.240587+05	2026-03-16 13:43:07.240587+05	1
802	56	122	8321	5064	2026-03-16 13:43:07.282215+05	2026-03-16 13:43:07.282215+05	1
803	56	122	8322	5065	2026-03-16 13:43:07.330098+05	2026-03-16 13:43:07.330098+05	1
804	56	122	8323	5066	2026-03-16 13:43:07.372398+05	2026-03-16 13:43:07.372398+05	1
805	56	122	8324	5067	2026-03-16 13:43:07.412202+05	2026-03-16 13:43:07.412202+05	1
806	56	122	8325	5068	2026-03-16 13:43:07.463505+05	2026-03-16 13:43:07.463505+05	1
807	56	122	8326	5069	2026-03-16 13:43:07.509247+05	2026-03-16 13:43:07.509247+05	1
808	56	122	8327	5070	2026-03-16 13:43:07.544211+05	2026-03-16 13:43:07.544211+05	1
809	56	122	8328	5071	2026-03-16 13:43:07.581105+05	2026-03-16 13:43:07.581105+05	1
810	56	122	8329	5072	2026-03-16 13:43:07.615989+05	2026-03-16 13:43:07.615989+05	1
811	56	122	8330	5073	2026-03-16 13:43:07.650381+05	2026-03-16 13:43:07.650381+05	1
813	56	122	8332	5075	2026-03-16 13:43:07.745723+05	2026-03-16 13:43:07.745723+05	1
814	56	122	8333	5076	2026-03-16 13:43:07.783917+05	2026-03-16 13:43:07.783917+05	1
815	56	122	8334	5077	2026-03-16 13:43:07.825754+05	2026-03-16 13:43:07.825754+05	1
816	56	122	8335	5078	2026-03-16 13:43:07.864074+05	2026-03-16 13:43:07.864074+05	1
817	56	122	8336	5079	2026-03-16 13:43:07.902877+05	2026-03-16 13:43:07.902877+05	1
818	56	122	8337	5080	2026-03-16 13:43:07.940985+05	2026-03-16 13:43:07.940985+05	1
819	56	122	8338	5081	2026-03-16 13:43:07.981239+05	2026-03-16 13:43:07.981239+05	1
820	56	122	8339	5082	2026-03-16 13:43:08.022122+05	2026-03-16 13:43:08.022122+05	1
821	56	122	8340	5083	2026-03-16 13:43:08.063869+05	2026-03-16 13:43:08.063869+05	1
822	56	122	8341	5084	2026-03-16 13:43:08.110167+05	2026-03-16 13:43:08.110167+05	1
823	56	122	8342	5085	2026-03-16 13:43:08.152933+05	2026-03-16 13:43:08.152933+05	1
824	56	122	8343	5086	2026-03-16 13:43:08.1957+05	2026-03-16 13:43:08.1957+05	1
825	56	122	8344	5087	2026-03-16 13:43:08.242912+05	2026-03-16 13:43:08.242912+05	1
826	56	122	8345	5088	2026-03-16 13:43:08.286524+05	2026-03-16 13:43:08.286524+05	1
827	56	122	8346	5089	2026-03-16 13:43:08.324829+05	2026-03-16 13:43:08.324829+05	1
828	56	122	8347	5090	2026-03-16 13:43:08.368346+05	2026-03-16 13:43:08.368346+05	1
829	56	122	8348	5091	2026-03-16 13:43:08.407659+05	2026-03-16 13:43:08.407659+05	1
830	56	122	8349	5092	2026-03-16 13:43:08.447707+05	2026-03-16 13:43:08.447707+05	1
831	56	122	8350	5093	2026-03-16 13:43:08.482106+05	2026-03-16 13:43:08.482106+05	1
832	56	122	8351	5094	2026-03-16 13:43:08.520193+05	2026-03-16 13:43:08.520193+05	1
833	56	122	8352	5095	2026-03-16 13:43:08.563225+05	2026-03-16 13:43:08.563225+05	1
834	56	122	8353	5096	2026-03-16 13:43:08.609893+05	2026-03-16 13:43:08.609893+05	1
835	56	122	8354	5097	2026-03-16 13:43:08.653092+05	2026-03-16 13:43:08.653092+05	1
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
9	\N	\N	info	Test Notification	This is a test notification for admin	\N	f	2025-07-29 17:14:47.58+05	\N	\N
31	\N	\N	warning	Complete Data Reset	Complete system reset performed: 1 sheets, 0 team assignments, 0 responses, and 400 entries have been deleted	\N	f	2025-07-31 15:58:27.937+05	\N	\N
32	\N	\N	warning	Complete Data Reset	Complete system reset performed: 1 sheets, 1 team assignments, 0 responses, and 160 entries have been deleted	\N	f	2025-07-31 16:08:18.046+05	\N	\N
35	\N	\N	warning	Complete Data Reset	Complete system reset performed: 1 sheets, 3 team assignments, 0 responses, and 40 entries have been deleted	\N	f	2025-07-31 16:24:23.322+05	\N	\N
36	\N	\N	warning	Complete Data Reset	Complete system reset performed: 2 sheets, 6 team assignments, 0 responses, and 50 entries have been deleted	\N	f	2025-07-31 16:32:05.572+05	\N	\N
37	\N	\N	warning	Complete Data Reset	Complete system reset performed: 1 sheets, 3 team assignments, 0 responses, and 40 entries have been deleted	\N	f	2025-07-31 16:40:01.837+05	\N	\N
38	\N	\N	warning	Complete Data Reset	Complete system reset performed: 1 sheets, 3 team assignments, 0 responses, and 40 entries have been deleted	\N	f	2025-07-31 16:47:27.808+05	\N	\N
39	\N	\N	warning	Complete Data Reset	Complete system reset performed: 1 sheets, 3 team assignments, 0 responses, and 40 entries have been deleted	\N	f	2025-07-31 17:16:42.58+05	\N	\N
40	\N	\N	warning	Complete Data Reset	Complete system reset performed: 1 sheets, 3 team assignments, 0 responses, and 40 entries have been deleted	\N	f	2025-07-31 17:33:59.779+05	\N	\N
42	\N	\N	warning	Complete Data Reset	Complete system reset performed: 2 sheets, 6 team assignments, 0 responses, and 80 entries have been deleted	\N	f	2025-08-01 12:48:51.885+05	\N	\N
43	\N	\N	warning	Complete Data Reset	Complete system reset performed: 1 sheets, 3 team assignments, 0 responses, and 40 entries have been deleted	\N	f	2025-08-01 17:57:57.593+05	\N	\N
1948	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:13.128361+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1958	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:45.230927+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1962	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:45.731866+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1964	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:46.10061+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1967	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:46.48322+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1983	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:52.890287+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1949	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:13.130177+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1956	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:45.030965+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1951	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:44.013427+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1955	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:44.836193+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1985	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:53.059873+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1987	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:53.269398+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1989	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:53.454823+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
2647	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:14.507094+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4046"}
1991	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:53.638645+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1992	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:53.853557+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1993	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:54.038431+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1960	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:45.553744+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1969	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:46.613957+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1970	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:46.817447+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1972	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:47.015461+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1974	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:47.356635+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1976	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:47.714003+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1977	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:47.918217+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1981	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 13:58:52.726215+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1995	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 14:05:36.645028+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1997	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 14:05:37.373481+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
1999	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 14:05:38.745626+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
2001	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 14:05:39.709603+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
2004	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 14:06:34.434321+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
2005	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 3 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 14:06:34.441448+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 3, "implementation_date": "2025-08-15"}
2010	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.26489+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3118", "updated_fields": ["current_status", "comments", "implementation_date"]}
2011	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.282022+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3119", "updated_fields": ["current_status", "comments", "implementation_date"]}
2012	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.298812+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3154", "updated_fields": ["current_status", "comments", "implementation_date"]}
2013	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.314778+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3155", "updated_fields": ["current_status", "comments", "implementation_date"]}
2014	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.330802+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3156", "updated_fields": ["current_status", "comments", "implementation_date"]}
2015	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.346283+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3157", "updated_fields": ["current_status", "comments", "implementation_date"]}
2016	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.362394+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3158", "updated_fields": ["current_status", "comments", "implementation_date"]}
2017	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.378531+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3159", "updated_fields": ["current_status", "comments", "implementation_date"]}
2018	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.394129+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3160", "updated_fields": ["current_status", "comments", "implementation_date"]}
2019	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.409455+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3161", "updated_fields": ["current_status", "comments", "implementation_date"]}
2020	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.425205+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3162", "updated_fields": ["current_status", "comments", "implementation_date"]}
2021	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.440814+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3163", "updated_fields": ["current_status", "comments", "implementation_date"]}
2022	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.456118+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3164", "updated_fields": ["current_status", "comments", "implementation_date"]}
2023	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.472906+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3165", "updated_fields": ["current_status", "comments", "implementation_date"]}
2024	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.488743+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3166", "updated_fields": ["current_status", "comments", "implementation_date"]}
2025	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.505177+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3167", "updated_fields": ["current_status", "comments", "implementation_date"]}
2026	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.521582+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3168", "updated_fields": ["current_status", "comments", "implementation_date"]}
2027	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.537115+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3169", "updated_fields": ["current_status", "comments", "implementation_date"]}
2028	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.553539+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3170", "updated_fields": ["current_status", "comments", "implementation_date"]}
2648	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:15.693876+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4047"}
2029	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.569555+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3171", "updated_fields": ["current_status", "comments", "implementation_date"]}
2030	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.586344+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3172", "updated_fields": ["current_status", "comments", "implementation_date"]}
2031	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.602102+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3173", "updated_fields": ["current_status", "comments", "implementation_date"]}
2032	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.619662+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3174", "updated_fields": ["current_status", "comments", "implementation_date"]}
2033	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.63531+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3175", "updated_fields": ["current_status", "comments", "implementation_date"]}
2034	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.651055+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3176", "updated_fields": ["current_status", "comments", "implementation_date"]}
2035	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.668503+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3177", "updated_fields": ["current_status", "comments", "implementation_date"]}
2036	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.684746+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3178", "updated_fields": ["current_status", "comments", "implementation_date"]}
2037	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.703273+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3179", "updated_fields": ["current_status", "comments", "implementation_date"]}
2038	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.718962+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3180", "updated_fields": ["current_status", "comments", "implementation_date"]}
2039	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.73524+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3181", "updated_fields": ["current_status", "comments", "implementation_date"]}
2040	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.750696+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3182", "updated_fields": ["current_status", "comments", "implementation_date"]}
2041	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.765943+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3183", "updated_fields": ["current_status", "comments", "implementation_date"]}
2042	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.780474+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3184", "updated_fields": ["current_status", "comments", "implementation_date"]}
2043	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.795323+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3185", "updated_fields": ["current_status", "comments", "implementation_date"]}
2044	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.811305+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3186", "updated_fields": ["current_status", "comments", "implementation_date"]}
2045	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.826626+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3187", "updated_fields": ["current_status", "comments", "implementation_date"]}
2046	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-15 14:18:35.841251+05	\N	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3188", "updated_fields": ["current_status", "comments", "implementation_date"]}
1317	1	\N	test_sheet_submission	Test Sheet Submission	This is a test notification for sheet submission	\N	f	2025-08-13 15:29:32.78908+05	2025-08-13 16:45:49.783674+05	{"test": true, "timestamp": "2025-08-13T10:29:32.786Z"}
1661	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.331853+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2990", "updated_fields": ["current_status", "comments"]}
1662	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.349479+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2991", "updated_fields": ["current_status", "comments"]}
1626	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.751725+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2955", "updated_fields": ["current_status", "comments"]}
1627	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.769297+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2956", "updated_fields": ["current_status", "comments"]}
1628	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.785826+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2957", "updated_fields": ["current_status", "comments"]}
1629	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.801903+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2958", "updated_fields": ["current_status", "comments"]}
1630	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.818049+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2959", "updated_fields": ["current_status", "comments"]}
1631	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.834442+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2960", "updated_fields": ["current_status", "comments"]}
1632	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.850229+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2961", "updated_fields": ["current_status", "comments"]}
1633	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.867474+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2962", "updated_fields": ["current_status", "comments"]}
1634	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.883673+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2963", "updated_fields": ["current_status", "comments"]}
1635	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.900844+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2964", "updated_fields": ["current_status", "comments"]}
1636	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.917785+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2965", "updated_fields": ["current_status", "comments"]}
1637	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.934668+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2966", "updated_fields": ["current_status", "comments"]}
1638	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.95032+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2967", "updated_fields": ["current_status", "comments"]}
1639	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.967129+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2968", "updated_fields": ["current_status", "comments"]}
1640	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.983275+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2969", "updated_fields": ["current_status", "comments"]}
1641	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:01.999681+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2970", "updated_fields": ["current_status", "comments"]}
1642	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.016589+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2971", "updated_fields": ["current_status", "comments"]}
1643	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.032324+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2972", "updated_fields": ["current_status", "comments"]}
1644	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.048227+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2973", "updated_fields": ["current_status", "comments"]}
1645	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.064863+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2974", "updated_fields": ["current_status", "comments"]}
1646	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.0808+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2975", "updated_fields": ["current_status", "comments"]}
1647	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.096889+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2976", "updated_fields": ["current_status", "comments"]}
1648	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.11342+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2977", "updated_fields": ["current_status", "comments"]}
1649	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.128973+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2978", "updated_fields": ["current_status", "comments"]}
1650	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.145203+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2979", "updated_fields": ["current_status", "comments"]}
1651	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.161147+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2980", "updated_fields": ["current_status", "comments"]}
1652	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.177498+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2981", "updated_fields": ["current_status", "comments"]}
1653	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.193312+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2982", "updated_fields": ["current_status", "comments"]}
1654	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.209297+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2983", "updated_fields": ["current_status", "comments"]}
1655	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.226001+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2984", "updated_fields": ["current_status", "comments"]}
1656	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.242402+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2985", "updated_fields": ["current_status", "comments"]}
1657	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.260803+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2986", "updated_fields": ["current_status", "comments"]}
2054	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 5 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 15:02:20.210854+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 5, "implementation_date": "2025-08-15"}
2056	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 5 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 15:02:25.127572+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 5, "implementation_date": "2025-08-15"}
2058	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 5 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 15:02:34.496278+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 5, "implementation_date": "2025-08-15"}
2060	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 5 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 15:02:36.41659+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 5, "implementation_date": "2025-08-15"}
2062	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 5 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 15:02:39.038069+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 5, "implementation_date": "2025-08-15"}
2064	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 5 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 15:03:07.808928+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 5, "implementation_date": "2025-08-15"}
2066	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 5 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 15:03:10.262281+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 5, "implementation_date": "2025-08-15"}
2068	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 5 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 15:03:51.698661+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 5, "implementation_date": "2025-08-15"}
2070	1	\N	patching_reminder_admin	Patching Reminder - Admin Alert	Team Distribution has 5 patching task(s) with implementation date today in sheet "Monthly Advisory Report - 2025-March".	\N	f	2025-08-15 15:03:53.714382+05	\N	{"action": "patching_reminder_admin", "team_id": "41", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "response_count": 5, "implementation_date": "2025-08-15"}
1658	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.277321+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2987", "updated_fields": ["current_status", "comments"]}
1659	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.293588+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2988", "updated_fields": ["current_status", "comments"]}
1660	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.312303+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2989", "updated_fields": ["current_status", "comments"]}
1663	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.366779+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3118", "updated_fields": ["current_status", "comments"]}
1664	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 17:19:02.384618+05	2025-08-15 10:10:55.115672+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3119", "updated_fields": ["current_status", "comments"]}
1488	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:17.330974+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2956", "updated_fields": ["current_status", "comments"]}
1492	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:17.596107+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2958", "updated_fields": ["current_status", "comments"]}
1306	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 15:14:04.465331+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2988", "updated_fields": ["status", "comments"]}
1321	1	\N	sheet_submitted	Sheet Submitted Successfully	saad from Distribution team has submitted sheet "Monthly Advisory Report - 2025-March" with 2 responses	\N	f	2025-08-13 15:34:20.235869+05	2025-08-13 16:45:49.783674+05	{"action": "sheet_submitted", "team_id": 41, "sheet_id": "85", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "submitted_by": "saad", "response_count": 2}
1322	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 15:36:47.427915+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2957", "updated_fields": ["current_status", "comments"]}
1323	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 15:42:02.759886+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3118", "updated_fields": ["current_status", "comments"]}
1324	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 15:42:02.785351+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3119", "updated_fields": ["current_status", "comments"]}
1327	1	\N	sheet_submitted	Sheet Submitted Successfully	saad from Distribution team has submitted sheet "Monthly Advisory Report - 2025-March" with 39 responses	\N	f	2025-08-13 15:45:37.802354+05	2025-08-13 16:45:49.783674+05	{"action": "sheet_submitted", "team_id": 41, "sheet_id": "85", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "submitted_by": "saad", "response_count": 39}
1404	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.120245+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2973", "updated_fields": ["current_status", "comments"]}
1330	1	\N	sheet_submitted	Sheet Submitted Successfully	saad from Distribution team has submitted sheet "Monthly Advisory Report - 2025-March" with 39 responses	\N	f	2025-08-13 15:53:54.454403+05	2025-08-13 16:45:49.783674+05	{"action": "sheet_submitted", "team_id": 41, "sheet_id": "85", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "submitted_by": "saad", "response_count": 39}
1386	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.67172+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2955", "updated_fields": ["current_status", "comments"]}
1387	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.698398+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2956", "updated_fields": ["current_status", "comments"]}
1388	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.722339+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2957", "updated_fields": ["current_status", "comments"]}
1389	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.747189+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2958", "updated_fields": ["current_status", "comments"]}
1390	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.77074+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2959", "updated_fields": ["current_status", "comments"]}
1391	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.796186+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2960", "updated_fields": ["current_status", "comments"]}
1392	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.818731+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2961", "updated_fields": ["current_status", "comments"]}
1393	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.841979+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2962", "updated_fields": ["current_status", "comments"]}
1394	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.872861+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2963", "updated_fields": ["current_status", "comments"]}
1395	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.900795+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2964", "updated_fields": ["current_status", "comments"]}
1396	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.925113+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2965", "updated_fields": ["current_status", "comments"]}
1397	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.947773+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2966", "updated_fields": ["current_status", "comments"]}
1398	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.971881+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2967", "updated_fields": ["current_status", "comments"]}
1399	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:48.994726+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2968", "updated_fields": ["current_status", "comments"]}
1400	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.017527+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2969", "updated_fields": ["current_status", "comments"]}
1401	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.046327+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2970", "updated_fields": ["current_status", "comments"]}
1402	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.071691+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2971", "updated_fields": ["current_status", "comments"]}
1403	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.097518+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2972", "updated_fields": ["current_status", "comments"]}
1405	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.143737+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2974", "updated_fields": ["current_status", "comments"]}
1406	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.167928+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2975", "updated_fields": ["current_status", "comments"]}
1407	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.191847+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2976", "updated_fields": ["current_status", "comments"]}
1408	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.220841+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2977", "updated_fields": ["current_status", "comments"]}
1409	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.245107+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2978", "updated_fields": ["current_status", "comments"]}
1410	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.26917+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2979", "updated_fields": ["current_status", "comments"]}
1411	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.296768+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2980", "updated_fields": ["current_status", "comments"]}
1412	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.324671+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2981", "updated_fields": ["current_status", "comments"]}
1413	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.351002+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2982", "updated_fields": ["current_status", "comments"]}
1414	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.377875+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2983", "updated_fields": ["current_status", "comments"]}
1415	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.405214+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2984", "updated_fields": ["current_status", "comments"]}
1416	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.428937+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2985", "updated_fields": ["current_status", "comments"]}
1417	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.455249+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2986", "updated_fields": ["current_status", "comments"]}
1418	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.482392+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2987", "updated_fields": ["current_status", "comments"]}
1419	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.506488+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2988", "updated_fields": ["current_status", "comments"]}
1420	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.532183+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2989", "updated_fields": ["current_status", "comments"]}
1421	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.563874+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2990", "updated_fields": ["current_status", "comments"]}
1422	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.590338+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2991", "updated_fields": ["current_status", "comments"]}
1423	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.615859+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3118", "updated_fields": ["current_status", "comments"]}
1424	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:03:49.641247+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3119", "updated_fields": ["current_status", "comments"]}
1487	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:17.15897+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2955", "updated_fields": ["current_status", "comments"]}
1490	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:17.540923+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2957", "updated_fields": ["current_status", "comments"]}
1493	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.184818+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2959", "updated_fields": ["current_status", "comments"]}
1494	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.263069+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2960", "updated_fields": ["current_status", "comments"]}
1495	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.302744+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2961", "updated_fields": ["current_status", "comments"]}
1496	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.339818+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2962", "updated_fields": ["current_status", "comments"]}
1497	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.375248+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2963", "updated_fields": ["current_status", "comments"]}
1498	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.409116+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2964", "updated_fields": ["current_status", "comments"]}
1499	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.442364+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2965", "updated_fields": ["current_status", "comments"]}
1500	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.473122+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2966", "updated_fields": ["current_status", "comments"]}
1501	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.503007+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2967", "updated_fields": ["current_status", "comments"]}
1502	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.536288+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2968", "updated_fields": ["current_status", "comments"]}
1503	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.568868+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2969", "updated_fields": ["current_status", "comments"]}
1504	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.601658+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2970", "updated_fields": ["current_status", "comments"]}
1505	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.635097+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2971", "updated_fields": ["current_status", "comments"]}
1506	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.67013+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2972", "updated_fields": ["current_status", "comments"]}
1507	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.708241+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2973", "updated_fields": ["current_status", "comments"]}
1508	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.741471+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2974", "updated_fields": ["current_status", "comments"]}
1509	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.775502+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2975", "updated_fields": ["current_status", "comments"]}
1510	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.812681+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2976", "updated_fields": ["current_status", "comments"]}
1511	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.84584+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2977", "updated_fields": ["current_status", "comments"]}
1512	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.877983+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2978", "updated_fields": ["current_status", "comments"]}
1513	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.911132+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2979", "updated_fields": ["current_status", "comments"]}
1514	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.941364+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2980", "updated_fields": ["current_status", "comments"]}
1515	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:19.970705+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2981", "updated_fields": ["current_status", "comments"]}
1516	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.003705+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2982", "updated_fields": ["current_status", "comments"]}
1517	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.03736+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2983", "updated_fields": ["current_status", "comments"]}
1518	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.069628+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2984", "updated_fields": ["current_status", "comments"]}
1519	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.101028+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2985", "updated_fields": ["current_status", "comments"]}
1520	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.130772+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2986", "updated_fields": ["current_status", "comments"]}
1521	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.165244+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2987", "updated_fields": ["current_status", "comments"]}
1522	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.196078+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2988", "updated_fields": ["current_status", "comments"]}
1523	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.226936+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2989", "updated_fields": ["current_status", "comments"]}
1524	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.257507+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2990", "updated_fields": ["current_status", "comments"]}
1525	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.288485+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2991", "updated_fields": ["current_status", "comments"]}
1526	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.322407+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3118", "updated_fields": ["current_status", "comments"]}
1527	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:04:20.35383+05	2025-08-13 16:45:49.783674+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3119", "updated_fields": ["current_status", "comments"]}
1538	1	\N	sheet_submitted	Sheet Submitted Successfully	saad from Distribution team has submitted sheet "Monthly Advisory Report - 2025-March" with 39 responses	\N	f	2025-08-13 16:28:37.475509+05	2025-08-13 16:45:49.783674+05	{"action": "sheet_submitted", "team_id": 41, "sheet_id": "85", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "submitted_by": "saad", "response_count": 39}
1540	1	\N	sheet_submitted	Sheet Submitted Successfully	saad from Distribution team has submitted sheet "Monthly Advisory Report - 2025-March" with 39 responses	\N	f	2025-08-13 16:28:53.042897+05	2025-08-13 16:45:49.783674+05	{"action": "sheet_submitted", "team_id": 41, "sheet_id": "85", "team_name": "Distribution", "sheet_title": "Monthly Advisory Report - 2025-March", "submitted_by": "saad", "response_count": 39}
1578	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.186947+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2955", "updated_fields": ["current_status", "comments"]}
1579	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.222413+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2956", "updated_fields": ["current_status", "comments"]}
1580	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.254449+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2957", "updated_fields": ["current_status", "comments"]}
1581	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.2752+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2958", "updated_fields": ["current_status", "comments"]}
1582	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.303172+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2959", "updated_fields": ["current_status", "comments"]}
1583	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.3316+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2960", "updated_fields": ["current_status", "comments"]}
1584	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.363237+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2961", "updated_fields": ["current_status", "comments"]}
1585	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.386851+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2962", "updated_fields": ["current_status", "comments"]}
1586	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.416327+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2963", "updated_fields": ["current_status", "comments"]}
1587	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.450677+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2964", "updated_fields": ["current_status", "comments"]}
1588	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.490938+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2965", "updated_fields": ["current_status", "comments"]}
1589	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.532175+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2966", "updated_fields": ["current_status", "comments"]}
1590	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.595851+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2967", "updated_fields": ["current_status", "comments"]}
1591	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.673532+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2968", "updated_fields": ["current_status", "comments"]}
1592	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.776084+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2969", "updated_fields": ["current_status", "comments"]}
1593	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.838198+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2970", "updated_fields": ["current_status", "comments"]}
1594	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.894861+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2971", "updated_fields": ["current_status", "comments"]}
1595	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.945192+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2972", "updated_fields": ["current_status", "comments"]}
1596	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:06.975558+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2973", "updated_fields": ["current_status", "comments"]}
1597	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.021365+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2974", "updated_fields": ["current_status", "comments"]}
1598	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.060306+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2975", "updated_fields": ["current_status", "comments"]}
1599	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.111652+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2976", "updated_fields": ["current_status", "comments"]}
1600	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.138195+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2977", "updated_fields": ["current_status", "comments"]}
1601	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.166422+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2978", "updated_fields": ["current_status", "comments"]}
1602	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.195396+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2979", "updated_fields": ["current_status", "comments"]}
1603	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.219779+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2980", "updated_fields": ["current_status", "comments"]}
1604	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.245266+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2981", "updated_fields": ["current_status", "comments"]}
1605	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.27221+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2982", "updated_fields": ["current_status", "comments"]}
1606	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.295067+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2983", "updated_fields": ["current_status", "comments"]}
1607	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.319276+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2984", "updated_fields": ["current_status", "comments"]}
1608	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.344407+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2985", "updated_fields": ["current_status", "comments"]}
1609	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.369984+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2986", "updated_fields": ["current_status", "comments"]}
1610	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.397381+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2987", "updated_fields": ["current_status", "comments"]}
1611	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.422691+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2988", "updated_fields": ["current_status", "comments"]}
1612	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.447525+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2989", "updated_fields": ["current_status", "comments"]}
1613	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.472943+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2990", "updated_fields": ["current_status", "comments"]}
1614	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.49707+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "2991", "updated_fields": ["current_status", "comments"]}
1615	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.52128+05	2025-08-13 16:46:45.857547+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3118", "updated_fields": ["current_status", "comments"]}
1616	1	\N	team_status_comments_updated	Status/Comments Updated	saad from Distribution updated status/comments in sheet "Monthly Advisory Report - 2025-March"	\N	f	2025-08-13 16:46:07.546+05	2025-08-13 16:49:17.564949+05	{"action": "status_comments_updated", "team_id": 41, "sheet_id": 85, "team_name": "Distribution", "response_id": "3119", "updated_fields": ["current_status", "comments"]}
2575	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-01-19 13:54:14.225954+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 106, "team_name": "Distribution", "response_id": "3710"}
2576	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-01-19 13:54:40.051777+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 106, "team_name": "Distribution", "response_id": "3710"}
2577	61	\N	sheet_unlocked	Sheet Unlocked	Your sheet "Sheet" has been unlocked by an administrator. You can now continue working on it.	\N	f	2026-01-19 13:59:52.303527+05	\N	{"action": "sheet_unlocked", "reason": "Admin decision", "team_id": "41", "sheet_id": "106", "team_name": "Distribution", "unlocked_by": "admin"}
2578	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 10:49:10.642926+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 109, "team_name": "Distribution", "response_id": "3794"}
2579	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 10:49:27.965539+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 109, "team_name": "Distribution", "response_id": "3795"}
2580	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 10:49:29.983236+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 109, "team_name": "Distribution", "response_id": "3795"}
2581	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 10:49:45.682593+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 109, "team_name": "Distribution", "response_id": "3795"}
2582	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 10:49:48.681558+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 109, "team_name": "Distribution", "response_id": "3795"}
2583	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 10:49:51.526126+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 109, "team_name": "Distribution", "response_id": "3795"}
2584	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 10:49:55.278631+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 109, "team_name": "Distribution", "response_id": "3795"}
2585	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 10:49:57.626167+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 109, "team_name": "Distribution", "response_id": "3795"}
2586	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 10:50:02.52816+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 109, "team_name": "Distribution", "response_id": "3795"}
2587	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:43:21.869129+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3833"}
2588	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:43:50.231121+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3834"}
2589	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:43:53.728852+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3834"}
2590	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:44:03.208748+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3834"}
2591	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:44:11.278866+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3834"}
2592	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:44:14.211864+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3834"}
2593	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:44:22.345395+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3834"}
2594	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:44:34.907504+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3834"}
2595	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:58:10.895345+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3833"}
2596	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 11:59:24.49199+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3833"}
2597	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:23.826938+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3833"}
2598	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:23.860487+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3834"}
2599	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:23.899351+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3835"}
2600	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:23.957549+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3836"}
2601	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:23.988634+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3837"}
2602	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.021401+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3838"}
2603	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.055068+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3839"}
2604	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.082898+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3840"}
2605	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.112253+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3841"}
2606	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.13735+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3842"}
2607	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.165772+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3843"}
2608	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.190042+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3844"}
2609	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.218326+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3845"}
2610	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.245847+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3846"}
2611	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.273751+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3847"}
2612	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.298498+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3848"}
2613	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.320085+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3849"}
2614	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.342455+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3850"}
2615	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.382047+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3851"}
2616	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.407802+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3852"}
2617	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.434254+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3853"}
2618	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.459335+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3854"}
2619	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.481492+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3855"}
2620	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.509649+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3856"}
2621	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.535133+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3857"}
2622	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.584988+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3858"}
2623	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.62433+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3859"}
2624	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.65346+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3860"}
2625	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.694253+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3861"}
2626	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.726524+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3862"}
2627	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.765156+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3863"}
2628	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.794717+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3864"}
2629	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.825257+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3865"}
2630	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.855212+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3866"}
2631	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.887213+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3867"}
2632	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.914035+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3868"}
2633	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:24.955985+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3869"}
2634	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:25.003027+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3870"}
2635	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:00:25.041582+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3871"}
2636	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-21 12:01:10.096878+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 110, "team_name": "Distribution", "response_id": "3834"}
2637	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-01-26 12:33:46.701642+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 112, "team_name": "Distribution", "response_id": "3911"}
2638	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:46:46.961014+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4037"}
2639	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:46:48.56133+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4038"}
2640	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:46:49.941712+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4039"}
2641	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:46:52.564048+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4040"}
2642	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:46:54.492333+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4041"}
2643	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:08.734788+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4042"}
2644	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:10.885293+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4043"}
2645	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:12.004832+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4044"}
2646	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:13.226163+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4045"}
2649	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:18.132055+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4048"}
2650	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:19.190958+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4049"}
2651	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:20.327867+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4050"}
2652	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:21.459743+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4051"}
2653	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:22.647113+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4052"}
2654	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:25.057913+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4053"}
2655	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:26.05523+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4054"}
2656	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:26.929123+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4055"}
2657	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:28.094389+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4056"}
2658	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:29.191438+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4057"}
2659	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:30.382525+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4058"}
2660	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:32.602304+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4059"}
2661	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:33.631126+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4060"}
2662	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:35.166368+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4061"}
2663	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:36.235344+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4062"}
2664	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:38.955887+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4063"}
2665	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:40.199163+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4064"}
2666	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:41.772971+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4065"}
2667	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:45.028278+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4067"}
2668	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:46.338506+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4066"}
2669	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:47.794975+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4068"}
2670	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:50.166907+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4069"}
2671	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:51.419784+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4071"}
2672	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:52.941078+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4070"}
2673	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:54.535529+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4072"}
2674	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:56.9688+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4073"}
2675	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:58.564081+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4074"}
2676	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-01-26 16:47:59.879552+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 113, "team_name": "KPC", "response_id": "4075"}
2677	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-02 16:40:47.483534+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 112, "team_name": "Distribution", "response_id": "3911"}
2678	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-02 16:44:02.773424+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 111, "team_name": "Distribution", "response_id": "4116"}
2679	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-02 16:44:04.328102+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 111, "team_name": "Distribution", "response_id": "4117"}
2680	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:02.939857+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3872"}
2681	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:05.489451+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3873"}
2682	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:08.072631+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3874"}
2683	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:10.129517+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3875"}
2684	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:14.097236+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3877"}
2685	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:18.38136+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3878"}
2686	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:21.352798+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3879"}
2687	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:24.515257+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3880"}
2688	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:27.725981+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3881"}
2689	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:30.465339+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3882"}
2690	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:33.331021+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3883"}
2691	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:35.536429+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3884"}
2692	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:38.569128+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3885"}
2693	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:41.497241+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3887"}
2694	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:43.668619+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3886"}
2695	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:45.892547+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3888"}
2696	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:48.254339+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3889"}
2697	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:51.319595+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3890"}
2698	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:53.059498+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3891"}
2699	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:46:56.064431+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3892"}
2700	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:01.87372+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3893"}
2701	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:04.430128+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3894"}
2702	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:07.293519+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3895"}
2703	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:11.218632+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3896"}
2704	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:13.534147+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3897"}
2705	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:15.132256+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3898"}
2706	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:18.129063+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3899"}
2707	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:21.472174+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3900"}
2708	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:23.745892+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3901"}
2709	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:26.511096+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3902"}
2710	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:28.533508+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3903"}
2711	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:30.618373+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3904"}
2712	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:33.802549+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3905"}
2713	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:36.750258+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3906"}
2714	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:39.0218+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3907"}
2715	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:41.802025+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3908"}
2716	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:43.301613+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3909"}
2717	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-02 16:47:45.263381+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 113, "team_name": "Distribution", "response_id": "3910"}
2718	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:03:29.025477+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2719	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:03:34.440726+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2720	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.130265+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3953"}
2721	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.156434+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3954"}
2722	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.184552+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3955"}
2723	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.21481+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3956"}
2724	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.245061+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3957"}
2725	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.275605+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3958"}
2726	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.307155+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3959"}
2727	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.334495+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3960"}
2728	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.366455+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3961"}
2729	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.397062+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3962"}
2730	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.429616+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3963"}
2731	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.458538+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3964"}
2732	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.485791+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3965"}
2733	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.514917+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3966"}
2734	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.547055+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3967"}
2735	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.575165+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3968"}
2736	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.606188+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3969"}
2737	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.637276+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3970"}
2738	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.668691+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3971"}
2739	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.700504+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3972"}
2740	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.735877+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3973"}
2741	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.768159+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3974"}
2742	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.804672+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3975"}
2743	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.837942+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3976"}
2744	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.8683+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3977"}
2745	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.900528+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3978"}
2746	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.93311+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3979"}
2747	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.963555+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3980"}
2748	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:12.99393+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3981"}
2749	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.025759+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3982"}
2750	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.049393+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3983"}
2751	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.078043+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3984"}
2752	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.106689+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3985"}
2753	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.131577+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3986"}
2754	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.159459+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3987"}
2755	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.185538+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3988"}
2756	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.216069+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3989"}
2757	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.254156+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3990"}
2758	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.282671+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3991"}
2759	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.312972+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3992"}
2760	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.343203+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2761	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:04:13.375398+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2762	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:05:10.54598+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2763	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:05:12.894494+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2764	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:05:17.86802+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2765	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:05:19.616139+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2766	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:05:21.866204+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2767	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:09:29.172103+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3966"}
2768	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:35.490776+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2769	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:38.583124+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2770	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:40.52139+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2771	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:44.953732+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2772	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:45.197876+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2773	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:45.488923+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2774	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:45.697953+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2775	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:45.846151+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2776	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:46.080859+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2777	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:46.216382+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2778	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:46.377249+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2779	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:46.614613+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2780	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:46.864207+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2781	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:47.010438+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2782	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:47.26295+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2783	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:47.66519+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2784	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:48.130458+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2785	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:48.358233+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2786	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:48.564693+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2787	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:49.916298+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2788	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:50.046058+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2789	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:50.242686+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3993"}
2790	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:52.78383+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2791	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:52.981495+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2792	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:53.232465+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2793	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:53.483214+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2794	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:53.729844+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2795	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:53.914248+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2796	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:54.129763+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2797	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:54.380546+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2798	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:54.598944+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2799	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:54.876709+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2800	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:55.017759+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2801	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:55.263391+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2802	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:55.600495+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2803	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:55.832198+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2804	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:56.064064+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2805	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:56.230968+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2806	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:56.697554+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2807	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:56.833197+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2808	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-03 16:10:57.050249+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 111, "team_name": "KPC", "response_id": "3994"}
2809	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:28:18.4209+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4118"}
2810	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:30:06.937203+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4119"}
2811	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:30:13.399958+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4120"}
2812	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:30:35.332438+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4122"}
2813	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:30:37.44621+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4123"}
2814	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:30:43.188401+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4124"}
2815	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:30:46.503653+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4125"}
2816	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:30:48.868035+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4126"}
2817	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:04.570603+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4128"}
2818	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:06.531032+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4129"}
2819	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:13.654467+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4130"}
2820	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:21.019706+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4131"}
2821	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:24.813842+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4132"}
2822	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:46.939288+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4156"}
2823	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:49.300304+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4155"}
2824	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:51.962823+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4154"}
2825	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:54.337005+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4153"}
2826	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:31:56.49148+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4152"}
2827	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:32:00.036009+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4151"}
2828	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:32:01.965221+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4150"}
2829	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:32:04.751974+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4149"}
2830	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:32:06.573874+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4148"}
2831	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:32:11.340411+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4147"}
2832	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:32:13.878754+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4146"}
2833	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:32:18.117523+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4145"}
2834	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:32:38.889649+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4144"}
2835	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:32:58.732117+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4143"}
2836	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:33:04.521624+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4142"}
2837	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:33:30.475074+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4141"}
2838	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:33:33.505677+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4140"}
2839	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:33:38.315478+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4139"}
2840	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:33:40.332512+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4138"}
2841	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:33:54.572146+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4137"}
2842	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:34:28.567071+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4136"}
2843	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:34:29.688607+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4135"}
2844	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:34:31.067931+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4134"}
2845	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:34:32.40926+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4133"}
2846	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:36:27.937866+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4127"}
2847	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:39:47.599845+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2848	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:39:54.271615+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2849	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:18.420028+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2850	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:19.044732+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2851	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:19.214215+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2852	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:19.387053+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2853	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:19.57824+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2854	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:20.048781+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2855	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:20.297386+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2856	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:23.365+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2857	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:23.589032+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2858	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:23.735472+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2859	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:24.002311+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2860	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:24.202435+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2861	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:24.421257+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2862	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:24.634627+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2863	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:24.789452+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2864	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:24.943481+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2865	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:25.418073+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2866	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:25.562903+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2867	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:25.783125+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2868	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:25.93598+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2869	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:26.086249+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2870	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:26.381226+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2871	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:26.496907+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2872	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:26.71875+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2873	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:26.984412+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2874	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:27.215447+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2875	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:27.383606+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2876	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:27.769558+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2877	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:28.099711+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2878	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:28.633703+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2879	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:28.853666+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2880	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:29.239014+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2881	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:29.400361+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2882	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:31.513737+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2883	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:35.407761+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2884	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:36.862661+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2885	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:38.903866+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2886	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:39.135525+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2887	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:39.384397+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2888	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:39.701452+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2889	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:40.024208+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2890	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:41.352543+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2891	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:41.517958+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2892	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:41.866447+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2893	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:42.103879+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2894	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:42.314455+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2895	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:43.337825+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2896	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:43.639475+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2897	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:44.081219+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2898	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:44.42698+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2899	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:45.084969+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2900	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:45.249842+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2901	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:46.890254+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2902	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:49.682924+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2903	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:49.935945+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2904	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:50.094304+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2905	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:50.436596+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2906	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:50.615833+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2907	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:50.748569+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2908	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:51.159459+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2909	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:51.296949+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2910	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:51.577722+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2911	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:51.783347+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2912	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:52.580407+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2913	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:52.80154+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2914	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:53.048732+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2915	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:53.75133+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2916	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:53.999412+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2917	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:55.233181+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2918	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:55.417226+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2919	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:57.400588+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2920	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:57.586422+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2921	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:57.801273+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2922	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:58.157508+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2923	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:58.346759+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2924	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:58.52199+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2925	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:58.698117+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2926	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:58.852041+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2927	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:58.983525+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2928	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:40:59.298381+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2929	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:00.21574+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2930	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:00.39887+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2931	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:00.585173+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2932	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:05.384192+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2933	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:05.714065+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2934	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:05.880954+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2935	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:06.213456+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2936	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:06.398386+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2937	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:06.95302+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2938	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:07.113137+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2939	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:07.28027+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2940	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:07.582183+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2941	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:08.432429+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2942	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:08.583697+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2943	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:08.880915+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2944	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:09.332182+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2945	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:09.747719+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2946	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:09.968587+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2947	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:10.130576+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2948	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:12.969145+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2949	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:13.113301+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2950	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:13.285123+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2951	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:13.467472+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2952	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:13.628175+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2953	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:14.022113+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2954	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:41:14.370196+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2955	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:43:54.797334+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2956	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:43:56.41111+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2957	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.487511+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4118"}
2958	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.513858+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4119"}
2959	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.547305+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4120"}
2960	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.578378+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4121"}
2961	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.606718+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4122"}
2962	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.6448+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4123"}
2963	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.671597+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4124"}
2964	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.71048+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4125"}
2965	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.745625+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4126"}
2966	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.776884+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4127"}
2967	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.806084+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4128"}
2968	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.839959+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4129"}
2969	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.877683+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4130"}
2970	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.905609+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4131"}
2971	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.933595+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4132"}
2972	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:36.966818+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4133"}
2973	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.004922+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4134"}
2974	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.300603+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4135"}
2975	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.326535+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4136"}
2976	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.356917+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4137"}
2977	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.386105+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4138"}
2978	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.429682+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4139"}
2979	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.451432+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4140"}
2980	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.477349+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4141"}
2981	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.504283+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4142"}
2982	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.530453+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4143"}
2983	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.556791+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4144"}
2984	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.58146+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4145"}
2985	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.608834+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4146"}
2986	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.637492+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4147"}
2987	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.66376+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4148"}
2988	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.691288+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4149"}
2989	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.717707+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4150"}
2990	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.741023+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4151"}
2991	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.764208+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4152"}
2992	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.795446+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4153"}
2993	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.84157+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4154"}
2994	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.865081+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4155"}
2995	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 09:44:37.890268+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 113, "team_name": "BQPS1", "response_id": "4156"}
2996	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:35.6756+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
2997	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:39.294797+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
2998	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:41.923623+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
2999	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:47.078267+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3000	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:47.446776+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3001	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:47.6074+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3002	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:47.743196+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3003	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:47.856816+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3004	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:48.09068+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3005	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:48.290919+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3006	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:48.46047+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3007	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:48.633339+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3008	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:48.723859+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3009	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:49.411017+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3010	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:49.543848+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3011	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:49.78429+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3012	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:49.886624+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3013	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:50.100664+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3014	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:50.38945+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3015	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:50.543849+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3016	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:50.677809+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3017	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:50.858186+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3018	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:51.990998+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3019	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:52.239033+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3020	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:52.392134+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3021	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:52.667497+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3022	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:52.861007+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3023	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:53.243542+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3024	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:53.453454+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3025	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:53.641699+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3026	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:53.823349+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3027	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:55.655625+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3028	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:56.054812+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3029	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:56.355328+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3030	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:57.351926+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3031	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:57.574059+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3032	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:57.859129+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3033	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:58.588541+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3034	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:58.770561+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3035	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:11:59.934834+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3036	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:00.172811+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3037	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:00.405977+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3038	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:00.623101+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3039	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:01.544521+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3040	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:01.710321+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3041	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:01.94065+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3042	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:02.13395+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3043	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:02.759815+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3044	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:04.390419+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3045	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:04.509367+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3046	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:04.820149+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3047	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:04.992507+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3048	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:05.126373+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3049	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:05.439746+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3050	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:05.592731+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3051	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:05.818626+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3052	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:06.006436+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3053	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:06.442506+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3054	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:06.641026+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3055	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:06.940462+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3056	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:07.123206+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3057	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:07.192129+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3058	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:07.409446+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3059	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:07.698204+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3060	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:07.799966+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3061	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:07.887118+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3062	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:08.128076+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3063	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:08.324864+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3064	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:08.552033+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3065	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:08.682299+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3066	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:08.843828+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3067	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:10.127573+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3068	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:10.838201+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3069	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:11.109266+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3070	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:11.858546+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3071	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:12.035495+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3072	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:12.305301+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3073	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:12.459143+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3074	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:12.649137+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3075	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:13.885842+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3076	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:14.107606+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3077	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:14.245006+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3078	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:14.511373+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3079	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:14.722181+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3080	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:14.89121+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3081	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:15.067944+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3082	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:15.214527+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3083	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:15.756955+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3084	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:15.992329+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3085	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:16.126893+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3086	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:16.258617+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3087	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:16.393205+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3088	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:16.792039+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3089	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:18.257291+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3090	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:28.337264+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3091	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:28.98583+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3092	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:31.861708+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3093	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:32.861187+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3094	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:33.357399+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3095	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.449815+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4157"}
3096	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.478386+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4158"}
3097	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.508726+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4159"}
3098	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.53412+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4160"}
3099	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.556861+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4161"}
3100	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.581601+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4162"}
3101	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.612611+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4163"}
3102	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.643498+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4164"}
3103	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.667051+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4165"}
3104	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.694068+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4166"}
3105	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.718039+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4167"}
3106	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.745197+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4168"}
3107	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.772081+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4169"}
3108	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.799992+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4170"}
3109	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.825922+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4171"}
3110	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.853685+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4172"}
3111	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.88019+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4173"}
3112	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.905391+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4174"}
3113	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.927903+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4175"}
3114	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.952992+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4176"}
3115	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:50.988941+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4177"}
3116	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.014002+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4178"}
3117	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.039799+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4179"}
3118	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.066811+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4180"}
3119	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.090891+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4181"}
3120	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.11576+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4182"}
3121	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.141621+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4183"}
3122	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.168535+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4184"}
3123	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.195724+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4185"}
3124	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.22423+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4186"}
3125	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.252174+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4187"}
3126	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.277158+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4188"}
3127	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.301435+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4189"}
3128	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.334325+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4190"}
3129	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.36809+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4191"}
3130	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.402933+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4192"}
3131	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.429922+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4193"}
3132	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.452448+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4194"}
3133	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.474019+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4195"}
3134	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.501296+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4196"}
3135	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.534616+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4197"}
3136	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 10:12:51.555658+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 112, "team_name": "BQPS1", "response_id": "4198"}
3137	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:14:51.64623+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4241"}
3138	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:02.781059+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4242"}
3139	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:07.054428+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4243"}
3140	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:10.205499+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4244"}
3141	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:14.05415+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4245"}
3142	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:17.439916+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4246"}
3143	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:32.66911+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4247"}
3144	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:39.37633+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4248"}
3145	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:42.223327+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4249"}
3146	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:44.603445+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4250"}
3147	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:49.840945+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4251"}
3148	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:15:55.355682+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4252"}
3149	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:00.160463+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4253"}
3150	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:04.577266+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4254"}
3151	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:07.931782+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4255"}
3152	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:11.133318+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4256"}
3153	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:14.271931+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4257"}
3154	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:18.266245+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4258"}
3155	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:22.546615+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4259"}
3156	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:28.381092+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4260"}
3157	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:31.732779+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4261"}
3158	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:35.422375+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4262"}
3159	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:39.205123+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4263"}
3160	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:48.845843+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4264"}
3161	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:52.019985+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4265"}
3162	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:55.590286+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4266"}
3163	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:16:58.706713+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4267"}
3164	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:00.342566+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4268"}
3165	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:03.88288+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4269"}
3166	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:06.849562+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4270"}
3167	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:10.710278+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4271"}
3168	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:14.207657+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4272"}
3169	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:18.495388+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4273"}
3170	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:20.855463+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4274"}
3171	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:24.798364+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4275"}
3172	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:27.923108+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4276"}
3173	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:17:31.103632+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4277"}
3174	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:19:56.215146+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3175	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:20:07.220428+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3176	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:20:09.179413+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3177	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:20:26.528618+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3178	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:20:44.049469+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4279"}
3179	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:20:47.907269+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4279"}
3180	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:20:49.669312+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4279"}
3181	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:20:53.613891+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4279"}
3182	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:04.335156+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3183	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:04.535077+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3184	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:04.686186+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3185	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:04.938062+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3186	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:05.686599+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3187	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:05.826325+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3188	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:06.247237+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3189	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:06.360974+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3190	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:06.399236+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3191	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:06.52056+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3192	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:06.649234+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3193	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:06.836825+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3194	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:07.220047+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3195	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:07.53647+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3196	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:07.68334+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3197	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:07.898827+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3198	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:08.167848+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3199	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:08.286586+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3200	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:09.718362+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3201	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:10.886569+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3202	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:11.05067+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3203	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:11.253029+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3204	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:11.41879+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3205	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:11.92661+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3206	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:11.961845+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3207	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.029987+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3208	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.068324+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3209	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.102853+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3210	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.125899+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3211	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.162299+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3212	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.195437+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3213	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.223934+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3214	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.270761+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3215	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.287231+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3216	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.33695+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3217	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:12.362388+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3218	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:13.051683+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3219	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:13.413802+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3220	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:13.679601+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3221	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:14.68135+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3222	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:14.706867+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3223	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:14.848568+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3224	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:15.077998+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3225	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:16.189103+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3226	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:16.380322+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3227	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:16.525418+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3228	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:16.555474+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3229	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:17.700615+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3230	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:17.847968+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3231	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:17.999166+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3232	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:18.300102+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3233	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:18.369271+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3234	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:18.393542+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3235	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:18.534257+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3236	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:18.70009+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3237	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:18.96832+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3238	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:19.067957+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3239	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:19.186965+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3240	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:19.405662+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3241	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:19.519886+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3242	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:19.64834+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3243	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:19.768829+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3244	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:19.93166+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3245	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:20.09727+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3246	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:20.196118+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3247	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:20.382803+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3248	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:21.046472+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3249	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:21.631869+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3250	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:21.710333+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3251	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:21.795738+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3252	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:22.001254+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3253	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:22.085701+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3254	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:22.184602+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3255	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:22.296152+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3256	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:22.614946+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3257	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:22.768762+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3258	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:22.898427+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3259	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:23.319023+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3887	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:49.37801+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3888	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:56.235247+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4673"}
3889	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:56.39421+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4674"}
3890	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:56.506451+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4675"}
3891	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:56.801426+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4676"}
3892	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:56.943073+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4677"}
3893	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:57.068096+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4678"}
3894	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:57.798843+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4679"}
3895	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:57.929163+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4680"}
3896	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:58.160336+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4681"}
3260	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:23.335096+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3261	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:23.464776+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3262	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:23.599551+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3263	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:24.231159+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3264	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:24.376958+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3265	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:25.000917+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3266	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:25.396595+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3267	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:25.900839+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3268	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:26.080171+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3269	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:26.24979+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3270	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:26.399144+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3271	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:26.546908+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3272	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:26.857449+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3273	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:26.935057+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3274	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:27.248172+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3275	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:28.064117+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3276	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:28.216322+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3277	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:28.340165+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3278	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:28.43516+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3279	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:28.617055+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3280	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:28.885934+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3281	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:28.983601+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3282	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:29.2001+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3283	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:30.286215+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3284	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:30.394459+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3285	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:30.431034+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3286	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:30.516188+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3287	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:30.676567+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3288	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:30.800428+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3289	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:30.91669+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3290	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:31.005757+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3291	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:31.42084+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3292	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:31.54466+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3293	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:31.729103+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3294	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:31.963494+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3295	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:32.111453+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3296	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:33.085895+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3297	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:38.340339+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3298	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:44.232319+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4279"}
3299	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.022505+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4241"}
3300	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.055579+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4242"}
3301	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.087126+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4243"}
3302	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.120301+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4244"}
3303	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.231684+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4245"}
3304	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.352623+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4246"}
3305	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.379537+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4247"}
3306	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.41137+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4248"}
3307	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.444823+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4249"}
3308	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.47245+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4250"}
3309	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.50644+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4251"}
3310	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.537273+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4252"}
3311	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.570493+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4253"}
3312	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.60233+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4254"}
3313	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.633828+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4255"}
3314	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.720344+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4256"}
3315	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.780253+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4257"}
3316	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.813824+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4258"}
3317	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.845336+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4259"}
3318	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.87641+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4260"}
3319	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.904363+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4261"}
3320	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.934934+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4262"}
3321	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:58.966759+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4263"}
3322	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:59.563714+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4264"}
3323	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:59.596881+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4265"}
3324	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:59.62824+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4266"}
3325	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:59.69188+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4267"}
3326	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:59.719866+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4268"}
3327	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:59.745588+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4269"}
3328	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:21:59.768837+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4270"}
3329	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:22:00.046802+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4271"}
3330	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:22:00.079034+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4272"}
3331	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:22:00.138629+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4273"}
3332	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:22:00.169262+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4274"}
3333	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:22:00.200821+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4275"}
3334	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:22:00.257784+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4276"}
3335	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:22:00.284724+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4277"}
3336	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:22:00.315207+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3337	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:22:00.344631+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4279"}
3338	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:29.818549+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4280"}
3339	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:29.84859+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4281"}
3340	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:29.884452+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4282"}
3341	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:29.919278+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4283"}
3342	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:29.953806+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4284"}
3343	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:29.98552+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4285"}
3344	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.015742+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4286"}
3345	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.053678+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4287"}
3346	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.088585+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4288"}
3347	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.123259+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4289"}
3348	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.156775+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4290"}
3349	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.191277+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4291"}
3350	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.22866+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4292"}
3351	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.268877+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4293"}
3352	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.547284+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4294"}
3353	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.578308+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4295"}
3354	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.618079+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4296"}
3355	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.654235+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4297"}
3356	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.685183+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4298"}
3357	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.716509+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4299"}
3358	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.744084+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4300"}
3359	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.770144+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4301"}
3360	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.805345+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4302"}
3361	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.838255+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4303"}
3362	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.869226+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4304"}
3363	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.895717+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4305"}
3364	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.925817+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4306"}
3365	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.959823+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4307"}
3366	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:30.997301+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4308"}
3367	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.031537+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4309"}
3368	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.065948+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4310"}
3369	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.100416+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4311"}
3370	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.37954+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4312"}
3371	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.408174+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4313"}
3372	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.4375+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4314"}
3373	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.473531+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4315"}
3374	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.50938+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4316"}
3375	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.547081+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4317"}
3376	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.579175+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4318"}
3377	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.616732+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4319"}
3378	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.655437+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4320"}
3379	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-November"	\N	f	2026-02-04 15:23:31.688496+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 112, "team_name": "BQPS2", "response_id": "4321"}
3380	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:24:57.792826+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3381	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:24:59.82572+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4357"}
3382	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:05.01001+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4358"}
3383	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:07.095822+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4359"}
3384	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:09.496512+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4360"}
3385	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:34.146006+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3386	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:36.427894+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4357"}
3387	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:38.411661+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4358"}
3388	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:40.432292+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4359"}
3389	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:43.628154+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4360"}
3390	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:49.493602+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4360"}
3391	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:51.915228+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4359"}
3392	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:53.826065+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4358"}
3393	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:56.394744+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4357"}
3394	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:25:58.798289+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3395	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:01.019883+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3396	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:05.83276+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4357"}
3397	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:08.265719+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4358"}
3398	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:10.164283+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4359"}
3399	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:13.563591+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4360"}
3400	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:19.198504+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3401	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:19.348019+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3402	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:19.695973+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3403	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:20.099932+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3404	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:20.345126+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3405	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:24.810146+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4357"}
3406	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:26.858879+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4358"}
3407	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:28.777062+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4359"}
3408	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:30.64692+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4360"}
3409	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:49.77661+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4362"}
3410	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:26:51.614174+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4363"}
3411	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:06.692855+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3412	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:08.9291+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4357"}
3413	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:11.809575+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4358"}
3414	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:14.373356+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4359"}
3415	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:31.8074+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4322"}
3416	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:31.839164+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4323"}
3417	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:31.869764+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4324"}
3418	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:31.895257+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4325"}
3419	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:31.921771+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4326"}
3420	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:31.948995+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4327"}
3421	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:31.974144+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4328"}
3422	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.01174+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4329"}
3423	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.037912+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4330"}
3424	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.299324+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4331"}
3425	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.576515+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4332"}
3426	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.608365+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4333"}
3427	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.639272+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4334"}
3428	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.667885+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4335"}
3429	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.699855+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4336"}
3430	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.729508+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4337"}
3431	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.753457+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4338"}
3432	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.780032+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4339"}
3433	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.809729+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4340"}
3434	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.839349+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4341"}
3435	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.870105+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4342"}
3436	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.899896+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4343"}
3437	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.929772+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4344"}
3438	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.959797+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4345"}
3439	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:32.992331+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4346"}
3440	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.030516+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4347"}
3441	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.060181+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4348"}
3442	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.086709+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4349"}
3443	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.112505+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4350"}
3444	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.139423+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4351"}
3445	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.166669+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4352"}
3446	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.197992+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4353"}
3447	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.225743+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4354"}
3448	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.256244+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4355"}
3449	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.291717+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4356"}
3450	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.323754+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4357"}
3451	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.355348+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4358"}
3452	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.38022+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4359"}
3453	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.405353+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4360"}
3454	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.435277+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4361"}
3455	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.468511+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4362"}
3456	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-04 15:37:33.50013+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 111, "team_name": "BQPS2", "response_id": "4363"}
3457	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:37:55.927355+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3458	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:37:59.29214+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4279"}
3459	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:02.895947+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4241"}
3460	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:02.929257+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4242"}
3461	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:02.962419+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4243"}
3462	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:02.993604+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4244"}
3463	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.028575+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4245"}
3464	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.064041+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4246"}
3465	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.095898+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4247"}
3466	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.165519+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4248"}
3467	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.194296+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4249"}
3468	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.225661+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4250"}
3469	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.258464+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4251"}
3470	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.292799+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4252"}
3471	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.323296+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4253"}
3472	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.355064+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4254"}
3473	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.390502+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4255"}
3474	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.423254+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4256"}
3475	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.459918+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4257"}
3476	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.494358+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4258"}
3477	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.531341+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4259"}
3478	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.567337+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4260"}
3479	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.598266+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4261"}
3480	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.63238+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4262"}
3481	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.663526+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4263"}
3482	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.695499+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4264"}
3483	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:03.968779+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4265"}
3484	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.005937+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4266"}
3485	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.038435+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4267"}
3486	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.071106+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4268"}
3487	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.100885+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4269"}
3488	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.135784+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4270"}
3489	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.162467+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4271"}
3490	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.188015+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4241"}
3491	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.194744+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4272"}
3492	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.226097+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4242"}
3493	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.226755+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4273"}
3494	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.259618+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4243"}
3495	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.260072+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4274"}
3496	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.288663+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4244"}
3497	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.322884+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4245"}
3498	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.350941+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4246"}
3499	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.388853+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4247"}
3500	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.422019+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4248"}
3501	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.45471+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4249"}
3502	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.490432+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4250"}
3503	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.528516+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4251"}
3506	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.567693+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4276"}
3508	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.596044+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4253"}
3509	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.620015+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3512	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.655742+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4279"}
3513	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:06.530959+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4256"}
3514	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:06.561419+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4257"}
3515	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:06.842102+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4258"}
3516	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:06.878667+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4259"}
3517	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:06.913065+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4260"}
3518	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:06.959028+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4261"}
3519	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:06.998853+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4262"}
3520	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.029503+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4263"}
3521	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.300975+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4264"}
3522	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.340792+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4265"}
3523	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.372855+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4266"}
3524	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.40834+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4267"}
3525	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.445045+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4268"}
3526	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.475869+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4269"}
3527	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.513362+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4270"}
3528	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.54963+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4271"}
3529	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.584559+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4272"}
3530	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.617751+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4273"}
3531	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.651841+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4274"}
3532	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.682075+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4275"}
3533	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.71737+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4276"}
3534	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.749027+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4277"}
3504	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.540288+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4275"}
3505	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.557421+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4252"}
3507	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.594167+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4277"}
3510	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.623589+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4254"}
3511	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:04.654211+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4255"}
3897	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:58.357701+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4682"}
3898	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:58.537338+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4683"}
3899	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:58.66581+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4684"}
3900	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:58.891181+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4685"}
3901	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:59.023832+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4686"}
3902	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:59.107788+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4687"}
3903	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:59.264159+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4688"}
3904	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:59.364661+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4689"}
3905	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:59.491414+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4690"}
3906	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:59.582111+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4691"}
3907	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:59.655509+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4692"}
3908	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:59.812786+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4693"}
3909	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:59.966744+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4694"}
3910	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:00.106945+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4695"}
3911	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:00.288651+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4696"}
3912	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:00.411056+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4697"}
3913	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:00.58437+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4698"}
3914	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:00.72515+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4699"}
3915	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:00.913879+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4700"}
3916	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:01.028011+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4701"}
3917	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:01.478042+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4702"}
3918	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:01.674425+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4703"}
3535	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.779528+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4278"}
3536	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-04 15:38:07.818345+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 113, "team_name": "BQPS2", "response_id": "4279"}
3537	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:15.529756+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3538	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:19.689439+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3539	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:19.762582+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3540	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:19.852488+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3541	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:19.859408+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3542	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:20.011659+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3543	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:20.220111+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3544	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:20.471436+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3545	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:20.739965+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3546	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:20.991077+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3547	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:21.182688+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3548	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:21.417963+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3549	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:21.571526+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3550	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:22.032659+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3551	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:22.10682+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3552	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:22.25475+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3553	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:22.45801+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3554	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:22.659688+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3555	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:22.797896+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3556	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:22.919733+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3557	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:23.737412+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3558	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:23.901054+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3559	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:24.124283+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3560	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:24.684139+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3561	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:25.449988+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3562	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:27.323476+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3563	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:27.466471+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3564	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:27.602223+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3565	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:27.833631+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3566	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:28.358098+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3567	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:28.435508+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3568	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:28.696199+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3569	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:29.852546+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3570	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:29.987867+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3571	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:30.257804+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3572	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:31.182893+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3573	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:31.304191+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3574	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:31.387001+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3575	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:31.569843+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3576	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:31.80357+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3577	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:31.967393+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3578	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:32.718849+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3579	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:33.401435+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3580	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:33.657965+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3581	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:33.846943+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3582	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:34.243146+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3583	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:34.8761+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3584	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:35.637805+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3585	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:35.844443+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3586	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:36.279577+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3587	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:36.407164+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3588	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:36.433208+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3589	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:36.589234+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3590	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:37.125471+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3591	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:37.586972+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3592	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:37.995082+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3593	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:38.087928+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3594	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:38.237045+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3595	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:38.372896+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3596	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:38.666249+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3597	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:38.881593+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3598	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:39.108439+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3599	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:39.202693+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3600	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:39.341622+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3601	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:39.556341+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3602	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:39.703024+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3603	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:39.841766+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3604	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:40.007117+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3605	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:40.781563+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3606	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:41.113237+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3607	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:41.274356+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3608	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:41.555933+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3609	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:41.826379+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3610	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:41.999121+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3611	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:42.206584+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3612	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:42.451194+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3613	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:42.711546+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3614	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:43.080229+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3615	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:43.119411+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3616	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:43.126879+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3617	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:43.290018+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3618	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:43.431581+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3619	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:43.585046+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3620	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:43.836804+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3621	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:44.024003+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3622	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:44.334807+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3623	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:44.491617+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3624	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:44.603406+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3625	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:44.782464+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3626	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:45.117475+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3627	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:29:46.325117+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4224"}
3628	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:30:02.428097+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4225"}
3629	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:30:03.295318+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4225"}
3630	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:32:54.467555+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4223"}
3631	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-06 12:32:56.3654+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 111, "team_name": "BQPS1", "response_id": "4223"}
3632	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:48:06.345386+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3633	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:48:09.956077+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3634	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:48:23.42514+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3635	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:48:26.41888+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3636	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:48:27.932516+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3637	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:55:21.511965+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3638	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:55:26.900468+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3639	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:55:27.071367+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3640	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:55:28.142972+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3641	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:55:31.436981+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3642	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:56:02.8601+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3643	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:56:10.013553+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3644	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:56:10.14668+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3645	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:56:10.666449+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3646	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-12 12:56:19.317277+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 113, "team_name": "SCADA", "response_id": "4364"}
3647	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 10:36:25.954678+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4403"}
3648	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 10:37:31.279841+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4404"}
3649	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 10:37:32.844332+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4405"}
3650	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 10:38:09.380072+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4441"}
3651	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:34:20.11244+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4408"}
3652	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:36:46.238679+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4407"}
3653	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:36:51.917734+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4409"}
3654	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:36:53.84105+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4410"}
3655	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:36:57.404205+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4411"}
3656	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:02.727589+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4412"}
3657	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:06.233348+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4413"}
3658	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:12.406527+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4414"}
3659	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:20.090121+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4415"}
3660	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:21.780314+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4416"}
3661	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:24.82868+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4417"}
3662	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:26.158909+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4418"}
3663	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:28.475834+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4419"}
3664	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:30.830589+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4420"}
3665	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:34.044017+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4421"}
3666	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:37.610264+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4422"}
3667	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:39.465113+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4423"}
3668	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:37:45.246211+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4424"}
3669	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:06.207339+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4425"}
3670	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:07.946207+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4426"}
3671	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:17.886884+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4428"}
3672	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:20.254581+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4429"}
3673	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:36.738297+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4427"}
3674	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:41.895266+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4430"}
3675	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:43.327785+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4431"}
3676	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:45.067845+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4432"}
3677	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:49.800064+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4433"}
3678	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:51.882174+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4434"}
3679	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:54.099539+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4435"}
3680	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:55.833176+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4436"}
3681	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:38:58.852767+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4437"}
3682	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:00.889669+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4438"}
3683	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:02.51049+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4439"}
3684	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:14.936314+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4441"}
3685	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:22.836769+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4441"}
3686	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:34.091467+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4406"}
3687	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:42.935052+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4403"}
3688	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:42.978692+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4404"}
3689	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.015804+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4405"}
3690	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.051149+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4406"}
3691	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.094249+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4407"}
3692	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.133315+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4408"}
3693	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.175798+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4409"}
3694	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.214478+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4410"}
3695	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.251508+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4411"}
3696	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.296423+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4412"}
3697	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.341277+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4413"}
3698	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.377304+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4414"}
3699	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.422884+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4415"}
3700	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.465654+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4416"}
3701	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.508247+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4417"}
3702	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.544303+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4418"}
3703	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.582107+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4419"}
3704	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.628791+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4420"}
3705	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.66771+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4421"}
3706	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.707906+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4422"}
3707	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.746471+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4423"}
3708	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.780478+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4424"}
3709	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.814859+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4425"}
3710	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.851993+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4426"}
3711	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.894166+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4427"}
3712	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.92934+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4428"}
3713	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:43.973178+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4429"}
3714	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.002066+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4430"}
3715	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.034696+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4431"}
3716	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.076604+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4432"}
3717	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.120135+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4433"}
3718	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.163587+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4434"}
3719	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.198129+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4435"}
3720	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.245162+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4436"}
3721	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.286723+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4437"}
3722	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.319432+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4438"}
3723	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.361246+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4439"}
3724	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.406442+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4440"}
3725	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-17 11:39:44.443362+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4441"}
3726	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-25 12:03:25.984425+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 111, "team_name": "Generation", "response_id": "4524"}
3727	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-02-25 12:03:27.263209+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 111, "team_name": "Generation", "response_id": "4525"}
3728	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.163401+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4403"}
3729	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.197178+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4404"}
3730	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.22593+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4405"}
3731	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.254008+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4406"}
3732	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.294181+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4407"}
3733	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.333042+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4408"}
3734	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.368115+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4409"}
3735	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.40244+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4410"}
3736	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.435746+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4411"}
3737	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.472832+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4412"}
3738	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.509323+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4413"}
3739	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.549377+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4414"}
3740	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.580174+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4415"}
3741	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.630509+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4416"}
3742	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.665323+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4417"}
3743	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.694597+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4418"}
3744	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.726826+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4419"}
3745	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.763832+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4420"}
3746	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.79407+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4421"}
3747	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.85106+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4422"}
3748	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.888548+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4423"}
3749	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.926528+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4424"}
3750	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.961833+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4425"}
3751	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:58.991882+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4426"}
3752	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.053296+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4427"}
3753	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.085504+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4428"}
3754	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.121762+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4429"}
3755	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.159473+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4430"}
3756	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.194737+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4431"}
3757	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.229611+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4432"}
3758	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.267551+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4433"}
3759	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.308935+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4434"}
3760	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.344737+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4435"}
3761	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.37259+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4436"}
3762	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.399513+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4437"}
3763	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.430968+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4438"}
3764	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.466518+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4439"}
3765	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.503491+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4440"}
3766	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2025-December"	\N	f	2026-02-25 12:07:59.564956+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 113, "team_name": "Generation", "response_id": "4441"}
3767	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:28:52.788118+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3768	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:28:56.485669+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3769	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:28:58.913849+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3770	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:28:59.121075+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3771	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:28:59.44903+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3772	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:28:59.668089+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3773	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:01.024223+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3774	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:01.218689+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3775	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:03.896372+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3776	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:04.216041+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3777	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:04.43274+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3778	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:04.663831+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3779	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:05.388481+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3780	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:05.425091+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3781	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:15.186572+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3782	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:18.583801+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3783	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:21.743837+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3784	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:29:25.331006+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3785	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:30:43.582249+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3786	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:30:45.612216+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3787	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:02.523693+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3788	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:02.720573+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3789	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:02.883808+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3790	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:03.028342+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3791	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:13.337168+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3792	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:13.435658+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3793	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:13.587607+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3794	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:13.817163+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3795	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:14.08363+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3796	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:14.180296+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3797	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:15.021114+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3798	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:15.346184+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3799	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:15.447874+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3800	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:15.636295+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3801	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:16.321157+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3802	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:16.54002+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3803	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:16.803485+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3804	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:16.921039+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3805	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:17.052024+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3806	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:17.229755+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3807	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:20.390222+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3808	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:20.757505+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3809	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:22.054131+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3810	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:22.447779+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3811	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:22.7208+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3812	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:23.084371+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3813	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:23.375357+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3814	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:23.516948+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3815	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:23.688486+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3816	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:24.619774+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3817	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:24.854894+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3818	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:25.174466+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3819	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:25.708855+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3820	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:25.811186+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3821	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:26.354333+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3822	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:27.003415+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3823	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:27.141195+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3824	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:27.20601+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3825	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:27.348186+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3826	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:27.66971+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3827	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:27.811537+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3828	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:27.917857+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3829	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:28.124299+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3830	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:28.29365+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3831	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:28.405667+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3832	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:29.075497+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3833	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:29.30397+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3834	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:29.527842+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3835	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:29.597284+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3836	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:29.768614+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3837	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:30.0843+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3838	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:30.169643+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3839	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:30.38+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3840	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:30.507256+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3841	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:30.747442+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3842	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:30.933249+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3843	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:31.006404+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3844	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:31.254729+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3845	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:31.795521+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3846	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:32.350724+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3847	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:32.406658+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3848	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:32.565849+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3849	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:32.897027+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3850	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:32.964377+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3851	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:33.148218+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3852	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:33.333314+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3853	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:34.989183+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3854	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:35.155412+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3855	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:35.375558+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3856	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:36.445506+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3857	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:36.643256+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3858	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:36.818136+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3859	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:37.030346+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3860	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:37.160251+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3861	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:37.760004+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3862	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:37.905418+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3863	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:37.911967+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3864	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:38.14651+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3865	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:38.369839+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3866	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:38.664006+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3867	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:39.102856+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3868	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:39.44811+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3869	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:39.491778+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3870	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:39.562856+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3871	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:39.804593+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3872	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:40.195037+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3873	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:40.356031+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3874	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:40.92038+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3875	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:41.094825+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3876	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:41.253743+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3877	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:41.386452+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3878	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:41.611222+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3879	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:41.689466+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3880	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:41.837888+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3881	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:42.731087+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3882	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:43.019317+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3883	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:43.125638+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3884	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:43.384363+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3885	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:43.50256+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3886	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:31:44.763321+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3919	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:01.831047+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4704"}
3920	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:02.056731+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4705"}
3921	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:02.377396+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4706"}
3922	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-25 12:32:02.638835+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 118, "team_name": "BQPS2", "response_id": "4707"}
3923	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.271279+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3924	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.303841+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4856"}
3925	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.337266+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4857"}
3926	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.397526+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4858"}
3927	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.447528+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4859"}
3928	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.478117+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4860"}
3929	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.507771+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4861"}
3930	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.54159+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4862"}
3931	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.567236+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4863"}
3932	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.600701+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4864"}
3933	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.628654+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4865"}
3934	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.660339+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4866"}
3935	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.704271+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4867"}
3936	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.739052+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4868"}
3937	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.771859+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4869"}
3938	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.803775+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4870"}
3939	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.852339+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4871"}
3940	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.896937+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4872"}
3941	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.930945+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4873"}
3942	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.959497+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4874"}
3943	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:33.998801+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4875"}
3944	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.038649+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4876"}
3945	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.069213+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4877"}
3946	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.097057+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4878"}
3947	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.128118+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4879"}
3948	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.161448+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4880"}
3949	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.190798+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4881"}
3950	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.220651+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4882"}
3951	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.271047+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4883"}
3952	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.317496+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4884"}
3953	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.348452+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4885"}
3954	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.385402+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4886"}
3955	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.408028+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4887"}
3956	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.438614+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4888"}
3957	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:33:34.472144+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4889"}
3958	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:20.19063+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3959	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:30.488635+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3960	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:38.287847+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3961	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:38.653406+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3962	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:38.76128+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3963	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:38.949267+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3964	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:39.032765+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3965	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:39.470298+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3966	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:39.758485+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3967	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:40.07411+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3968	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:40.174411+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3969	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:40.28832+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3970	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:40.392382+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3971	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:40.618407+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3972	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:40.804962+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3973	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:40.965417+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3974	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:41.107959+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3975	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:41.277271+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3976	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:43.961928+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3977	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:44.139422+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3978	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:45.025316+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3979	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:47.001981+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3980	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:47.304424+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3981	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:47.599115+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3982	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:47.733744+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3983	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:47.873704+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3984	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:48.029329+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3985	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:48.339197+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3986	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:48.511374+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3987	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:48.653967+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3988	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:49.218258+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3989	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:49.498329+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3990	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:51.689628+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3991	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:51.916594+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3992	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:52.08104+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3993	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:52.322274+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3994	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:52.550543+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3995	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:54.110417+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3996	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:54.407736+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3997	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:55.252249+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3998	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:55.499337+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
3999	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:52:55.810457+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4000	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:00.273927+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4001	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:00.388185+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4002	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:02.041429+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4003	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:02.2914+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4004	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:02.470626+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4005	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:03.203252+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4006	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:03.343946+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4007	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:03.518409+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4008	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:06.830266+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4009	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:06.974974+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4010	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:07.150813+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4011	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:07.354507+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4012	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:09.127543+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4013	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:10.745252+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4014	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:10.891116+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4015	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:11.148839+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4016	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:11.435839+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4017	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:18.588873+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4018	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:18.778479+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4019	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:19.028098+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4020	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:19.283304+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4021	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:19.367405+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4022	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:20.06298+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4023	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:20.536429+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4024	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:20.759314+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4025	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:20.888494+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4026	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:21.064743+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4027	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:21.26944+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4028	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:22.299977+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4029	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:22.498607+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4030	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:22.776658+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4031	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:25.981204+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4032	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:26.187878+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4033	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:26.42264+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4034	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:27.200481+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4035	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:27.456713+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4036	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:28.019856+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4037	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:28.141352+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4038	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:28.399314+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4039	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:28.615664+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4040	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:30.217171+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4041	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:31.130299+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4042	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:31.550516+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4043	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:31.722454+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4044	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:32.027086+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4045	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:32.582732+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4046	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:32.734803+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4047	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:32.947522+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4048	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:33.051671+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4049	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:37.106188+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4050	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:37.28323+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4051	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:37.394928+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4052	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:37.535953+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4053	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:37.673225+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4054	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:38.126594+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4055	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:38.59927+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4056	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:51.235391+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4057	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:51.77896+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4058	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:52.000499+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4059	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:52.137581+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4060	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:52.322074+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4061	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:52.558901+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4062	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:52.827954+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4063	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:53:52.980838+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4064	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:54:02.19251+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4065	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:54:02.477349+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4066	55	\N	team_draft_saved	Team Draft Saved	bqps1 from BQPS1 saved a draft in sheet "Monthly Advisory Report - 2026-January"	\N	f	2026-02-27 08:54:03.880236+05	\N	{"action": "draft_saved", "team_id": 46, "sheet_id": 118, "team_name": "BQPS1", "response_id": "4855"}
4067	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:06.935083+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5058"}
4068	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.00789+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5059"}
4069	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.081826+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5060"}
4070	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.144953+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5061"}
4071	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.195777+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5062"}
4072	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.244981+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5063"}
4073	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.286411+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5064"}
4074	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.334773+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5065"}
4075	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.377242+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5066"}
4076	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.417629+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5067"}
4077	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.468313+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5068"}
4078	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.512868+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5069"}
4079	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.548465+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5070"}
4080	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.585719+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5071"}
4081	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.619947+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5072"}
4082	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.6552+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5073"}
4083	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.703582+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4084	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.750649+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5075"}
4085	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.788455+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5076"}
4086	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.829659+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5077"}
4087	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.868546+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5078"}
4088	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.906747+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5079"}
4089	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.945431+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5080"}
4090	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:07.985604+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5081"}
4091	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.026112+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5082"}
4092	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.068554+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5083"}
4093	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.114701+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5084"}
4094	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.159528+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5085"}
4095	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.200631+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5086"}
4096	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.247855+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5087"}
4097	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.290778+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5088"}
4098	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.329698+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5089"}
4099	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.372231+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5090"}
4100	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.413308+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5091"}
4101	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.451533+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5092"}
4102	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.485795+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5093"}
4103	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.524404+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5094"}
4104	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.568481+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5095"}
4105	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.614422+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5096"}
4106	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.658248+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5097"}
4107	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.699461+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4108	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:43:08.741565+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4109	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:10.284811+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4110	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:10.94269+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4111	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:11.222588+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4112	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:11.413716+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4113	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:11.56318+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4114	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:11.740968+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4115	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:11.947755+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4116	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:12.052171+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4117	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:12.631953+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4118	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:12.762515+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4119	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:13.251506+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4120	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:13.350895+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4121	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:13.49684+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4122	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:13.710212+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4123	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:13.84474+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4124	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:15.68527+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4125	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:15.882+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4126	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:16.335716+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4127	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:16.513787+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4128	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:17.540222+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4129	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:17.692226+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4130	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:18.658212+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4131	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:18.904981+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4132	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 13:48:19.230473+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5074"}
4133	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:31.183568+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4134	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:33.730252+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4135	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:33.878463+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4136	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:34.121884+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4137	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:34.24954+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4138	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:34.399578+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4139	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:34.612545+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4140	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:45.527397+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4141	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:47.98486+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4142	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:11:52.768846+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4143	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:12:08.308702+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4144	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:12:13.302453+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4145	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:12:22.994527+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4146	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:07.824596+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4147	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:07.990854+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4148	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:08.967129+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4149	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:09.112777+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4150	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:10.097227+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4151	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:10.287356+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4152	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:10.368796+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4153	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:10.543973+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4154	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:10.783306+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4155	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:10.901027+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4156	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:11.004192+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4157	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:11.094696+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4158	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:11.285075+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4159	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:11.396923+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4160	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:11.527992+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4161	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:11.663862+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4162	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:11.827302+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4163	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:12.804507+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4164	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:12.94673+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4165	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:13.178179+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4166	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:13.406477+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4167	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:13.554203+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4168	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:13.644309+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4169	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:14.752935+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4170	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:14.928451+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4171	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:15.325953+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4172	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:15.961208+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4173	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:16.084397+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4174	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:16.173136+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4175	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:16.390827+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4176	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:16.468518+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4177	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:16.591841+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4178	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:16.887264+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4179	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:17.030798+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4180	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:17.189238+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4181	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:17.278319+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4182	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:17.426919+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4183	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:18.538092+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4184	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:18.553209+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4185	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:18.674994+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4186	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:18.757636+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4187	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:18.922973+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4188	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:19.362568+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4189	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:19.684752+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4190	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:19.781573+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4191	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:19.975912+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4192	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:46.15432+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4193	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:46.363707+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4194	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:46.49814+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4195	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:46.780859+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4196	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:49.083106+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4197	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:49.695724+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4198	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:49.83933+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4199	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:50.439985+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4200	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:50.526957+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4201	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:50.707956+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4202	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:50.955251+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4203	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:52.609816+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4204	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:53.295405+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4205	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:53.383444+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4206	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:53.525993+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4207	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:53.613227+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4208	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:55.61622+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4209	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:55.807361+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4210	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:55.946195+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4211	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:56.161719+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4212	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:56.407618+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4213	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:56.480981+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4214	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:56.608953+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4215	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:56.862737+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4216	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:13:57.100892+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5098"}
4217	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:15:46.412274+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4218	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:13.506247+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4219	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:21.410885+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4220	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:22.306938+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4221	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:22.576596+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4222	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:22.708876+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4223	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:22.877209+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4224	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:23.323073+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4225	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:23.493862+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4226	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:27.447246+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4227	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:28.214212+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4228	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:28.875448+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4229	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:29.010884+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4230	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:29.228936+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4231	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:29.298841+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4232	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:29.401948+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4233	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:29.493517+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4234	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:29.709736+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4235	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:29.79479+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4236	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:29.98331+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4237	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:30.12807+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4238	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:30.262781+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4239	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:30.411792+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4240	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:30.834143+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4241	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:33.138146+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4242	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:33.145135+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4243	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:33.511208+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4244	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:33.607722+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4245	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:33.94386+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4246	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:33.990237+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4247	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:34.374941+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4248	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:34.690658+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4249	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:34.777017+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4250	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:35.042415+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4251	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:35.660965+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4252	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:35.806893+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4253	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:35.90033+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4254	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:36.098904+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4255	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:38.674392+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4256	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:38.859425+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4257	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:39.103436+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4258	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:39.424182+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4259	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:40.311124+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4260	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:40.498121+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4261	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:40.644306+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4262	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:41.192422+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4263	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:42.371731+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4264	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:42.502086+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4265	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:42.702603+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4266	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:42.880846+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4267	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:43.025378+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4268	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:43.335692+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4269	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:43.561684+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4270	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:43.665878+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4271	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:43.792235+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4272	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:44.07523+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4273	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:44.341645+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4274	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:44.47188+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4275	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:44.657339+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4276	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:44.772902+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4277	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:44.964906+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4278	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:45.656285+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4279	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:45.80761+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4280	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:45.990031+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4281	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:46.184125+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4282	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:51.37746+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4283	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:51.591893+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4284	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:51.781895+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4285	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:51.942319+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4286	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:52.269616+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4287	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:53.587194+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4288	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:54.137852+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4289	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:54.593177+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4290	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:54.807815+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4291	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:54.983649+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4292	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:55.13246+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4293	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:55.21941+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4294	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:55.454016+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4295	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:55.740222+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4296	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:55.923105+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4297	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:56.000804+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4298	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:56.148795+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4299	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:56.291609+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4300	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:16:56.455814+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4301	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:00.660547+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4302	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:03.854383+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4303	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:04.971279+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4304	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:05.941429+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4305	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:06.07581+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4306	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:06.212181+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4307	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:06.32448+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4308	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:06.473353+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4309	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:06.629918+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4310	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:06.806074+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4311	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:06.974033+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4312	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:07.12131+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4313	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:07.251995+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4314	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:07.48836+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4315	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:07.908363+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4316	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:08.190193+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4317	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:09.407611+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4318	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:09.81029+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4319	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:10.085034+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4320	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:45.37218+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4321	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:45.538434+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4322	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:45.665834+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4323	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:46.876487+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4324	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:47.363199+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4325	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:47.507849+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4326	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:47.672617+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4327	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:47.818194+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4328	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:47.92659+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4329	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:48.090223+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4330	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:48.40379+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4331	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:48.717099+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4332	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:48.900794+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4333	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:49.060474+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4334	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:49.150064+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4335	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:49.389+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4336	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:49.904656+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4337	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:50.024087+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4338	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:50.269462+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4339	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:50.815628+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4340	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:50.974307+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4341	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:51.142963+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4342	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:51.93777+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4343	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:53.009188+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4344	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:53.108135+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4345	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:53.285678+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4346	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:53.454724+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4347	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:53.61161+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4348	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:55.447503+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4349	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:55.889391+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4350	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:17:57.228601+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4351	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:01.981858+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4352	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:03.152461+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4353	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:03.488138+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4354	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:03.675041+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4355	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:03.892131+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4356	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:04.304109+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4357	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:04.86481+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4358	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:05.025923+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4359	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:05.186306+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4360	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:05.559794+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4361	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:05.868763+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4362	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:06.059805+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4363	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:06.289647+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4364	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:06.48962+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4365	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:06.700943+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4366	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:06.990593+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4367	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:07.205584+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4368	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:07.368643+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4369	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:07.788553+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4370	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:07.96656+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4371	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:08.193106+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4372	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:08.279973+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4373	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:08.472775+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4374	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:08.715883+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4375	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:09.278027+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4376	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:09.69401+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4377	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:09.790361+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4378	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:10.175612+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4379	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:10.724364+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4380	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:10.921886+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4381	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:11.104254+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4382	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:11.44236+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4383	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:12.088657+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4384	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:12.234303+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4385	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:12.317919+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4386	56	\N	team_draft_saved	Team Draft Saved	bqps2 from BQPS2 saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:18:12.853638+05	\N	{"action": "draft_saved", "team_id": 47, "sheet_id": 122, "team_name": "BQPS2", "response_id": "5099"}
4387	61	\N	team_draft_saved	Team Draft Saved	distribution from Distribution saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-16 14:27:07.054932+05	\N	{"action": "draft_saved", "team_id": 41, "sheet_id": 122, "team_name": "Distribution", "response_id": "5015"}
4388	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-17 09:37:31.829517+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5141"}
4389	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:45:59.555583+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 122, "team_name": "KPC", "response_id": "5183"}
4390	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:46:09.900752+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 122, "team_name": "KPC", "response_id": "5183"}
4391	54	\N	team_draft_saved	Team Draft Saved	KPC from KPC saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:46:18.514272+05	\N	{"action": "draft_saved", "team_id": 49, "sheet_id": 122, "team_name": "KPC", "response_id": "5183"}
4392	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:49:56.118626+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4393	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:49:59.914452+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4394	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:01.396789+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4395	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:03.877817+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4396	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:05.675437+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4397	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:07.610952+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4398	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:14.744832+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4399	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:14.881729+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4400	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:14.961051+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4401	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:15.911103+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4402	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:23.95841+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4403	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:24.233784+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4404	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:24.31604+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4405	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:24.598263+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4406	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:29.502642+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4407	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:29.788708+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4408	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:29.851137+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4409	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:30.235239+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4410	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:32.23916+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4411	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:32.467023+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4412	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:32.635107+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4413	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:32.670192+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4414	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:32.853695+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4415	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:32.931243+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4416	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:33.141055+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4417	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:33.312389+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4418	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:34.221714+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4419	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:34.479064+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4420	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:34.744484+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4421	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:34.924415+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4422	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:35.110379+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4423	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:35.240196+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4424	60	\N	team_draft_saved	Team Draft Saved	Telecom from Generation saved a draft in sheet "Monthly Advisory Report - 2026-February"	\N	f	2026-03-18 09:50:35.315422+05	\N	{"action": "draft_saved", "team_id": 44, "sheet_id": 122, "team_name": "Generation", "response_id": "5132"}
4425	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-03-30 16:34:39.131927+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 111, "team_name": "SCADA", "response_id": "5196"}
4426	58	\N	team_draft_saved	Team Draft Saved	SCADA from SCADA saved a draft in sheet "Monthly Advisory Report - 2025-October"	\N	f	2026-03-30 16:34:56.402329+05	\N	{"action": "draft_saved", "team_id": 50, "sheet_id": 111, "team_name": "SCADA", "response_id": "5203"}
\.


--
-- Data for Name: permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.permissions (id, name, description, resource, action, created_at, updated_at) FROM stdin;
221	create_users	Create new users	users	create	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
222	read_users	View user information	users	read	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
223	update_users	Update user information	users	update	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
224	delete_users	Delete users	users	delete	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
225	create_roles	Create new roles	roles	create	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
226	read_roles	View role information	roles	read	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
227	update_roles	Update role information	roles	update	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
228	delete_roles	Delete roles	roles	delete	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
229	create_teams	Create new teams	teams	create	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
230	read_teams	View team information	teams	read	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
231	update_teams	Update team information	teams	update	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
232	delete_teams	Delete teams	teams	delete	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
233	manage_team_members	Add/remove team members	teams	manage_members	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
234	create_sheets	Create and upload new sheets	sheets	create	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
235	read_sheets	View sheet information	sheets	read	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
236	update_sheets	Update sheet information	sheets	update	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
237	delete_sheets	Delete sheets	sheets	delete	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
238	distribute_sheets	Distribute sheets to teams	sheets	distribute	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
239	fill_sheets	Fill out assigned sheets	sheets	fill	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
240	export_sheet_data	Export sheet response data	sheets	export	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
241	filter_sheet_data	Filter and analyze sheet response data	sheets	filter	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
242	view_monthly_summary	View monthly sheet summaries	sheets	view_summary	2025-08-06 12:03:17.925347+05	2025-08-06 12:03:17.925347+05
244	view_teams	View team information	teams	view	2025-08-13 16:31:05.283+05	2025-08-13 16:31:05.283+05
245	manage_teams	Manage teams (create, update, delete)	teams	manage	2025-08-13 16:31:05.292+05	2025-08-13 16:31:05.292+05
246	view_users	View user information	users	view	2025-08-13 16:31:05.296+05	2025-08-13 16:31:05.296+05
247	manage_users	Manage users (create, update, delete)	users	manage	2025-08-13 16:31:05.299+05	2025-08-13 16:31:05.299+05
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, name, vendor_id, created_at, updated_at) FROM stdin;
1	MV Switchgear Panel	1	2025-08-06 12:03:18.037699+05	2025-08-06 12:03:18.037699+05
2	Power Transformer 33/11kV	2	2025-08-06 12:03:18.037699+05	2025-08-06 12:03:18.037699+05
3	Protection Relay System	3	2025-08-06 12:03:18.037699+05	2025-08-06 12:03:18.037699+05
4	SCADA Control System	4	2025-08-06 12:03:18.037699+05	2025-08-06 12:03:18.037699+05
5	Gas Turbine Generator	5	2025-08-06 12:03:18.037699+05	2025-08-06 12:03:18.037699+05
6	Smart Meter System	1	2025-08-06 12:03:18.037699+05	2025-08-06 12:03:18.037699+05
7	Underground Cable 11kV	2	2025-08-06 12:03:18.037699+05	2025-08-06 12:03:18.037699+05
8	Energy Management Software	3	2025-08-06 12:03:18.037699+05	2025-08-06 12:03:18.037699+05
\.


--
-- Data for Name: role_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role_permissions (id, role_id, permission_id, created_at, updated_at) FROM stdin;
411	31	244	2025-08-13 16:31:05.308+05	2025-08-13 16:31:05.310082+05
412	31	245	2025-08-13 16:31:05.317+05	2025-08-13 16:31:05.318543+05
413	31	246	2025-08-13 16:31:05.319+05	2025-08-13 16:31:05.320922+05
414	31	247	2025-08-13 16:31:05.322+05	2025-08-13 16:31:05.323169+05
376	31	221	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
377	31	222	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
378	31	223	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
379	31	224	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
380	31	225	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
381	31	226	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
382	31	227	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
383	31	228	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
384	31	229	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
385	31	230	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
386	31	231	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
387	31	232	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
388	31	233	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
389	31	234	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
390	31	235	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
391	31	236	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
392	31	237	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
393	31	238	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
394	31	239	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
395	31	240	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
396	31	241	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
397	31	242	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
398	32	222	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
399	32	230	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
400	32	231	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
401	32	233	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
402	32	235	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
403	32	239	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
404	32	240	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
405	32	241	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
406	32	242	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
407	33	222	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
408	33	230	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
409	33	235	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
410	33	239	2025-08-06 12:03:17.928131+05	2025-08-06 12:03:17.928131+05
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id, name, description, is_active, created_at, updated_at) FROM stdin;
31	admin	System administrator with full access	t	2025-08-06 12:03:17.92336+05	2025-08-06 12:03:17.92336+05
32	team_lead	Team leader with team management permissions	t	2025-08-06 12:03:17.92336+05	2025-08-06 12:03:17.92336+05
33	team_member	Regular team member with basic permissions	t	2025-08-06 12:03:17.92336+05	2025-08-06 12:03:17.92336+05
\.


--
-- Data for Name: sheet_entries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sheet_entries (id, sheet_id, product_name, status, deployed_in_ke, team, date, created_at, updated_at, product_id, vendor_id, oem_vendor, source, risk_level, cve, distribution_site, vendor_contacted, vendor_contact_date, patching_est_release_date, implementation_date, compensatory_controls_provided, compensatory_controls_details, estimated_time, comments, current_status, patching, site, estimated_completion_date, assigned_team, assigned_to, selected_at, is_completed, completed_at) FROM stdin;
8073	111	TropOS	\N	N	\N	\N	2026-01-26 11:25:17.404+05	2026-01-26 11:25:17.404+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-25-303-02	High	CVE-2025-1036, CVE-2025-1037, CVE-2025-1038	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8074	111	EV Car Chargers	\N	N	\N	\N	2026-01-26 11:25:17.407+05	2026-01-26 11:25:17.407+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-25-303-01	High	CVE-2025-12357	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8075	111	Hospital Manager Backend Services	\N	N	\N	\N	2026-01-26 11:25:17.409+05	2026-01-26 11:25:17.409+05	\N	\N	Vertikal Systems	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-25-301-01	High	CVE-2025-54459, CVE-2025-61959	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8076	111	EcoStruxure	\N	N	\N	\N	2026-01-26 11:25:17.411+05	2026-01-26 11:25:17.411+05	\N	\N	Schneider  Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-25-301-01	High	CVE-2024-10085	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8077	111	Central Monitor CNS-6201	\N	N	\N	\N	2026-01-26 11:25:17.413+05	2026-01-26 11:25:17.413+05	\N	\N	NIHON KOHDEN	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-25-296-01	High	CVE-2025-59668	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8078	111	ASDA-Soft	\N	N	\N	\N	2026-01-26 11:25:17.415+05	2026-01-26 11:25:17.415+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-25-296-04	High	CVE-2025-62579, CVE-2025-62580	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8079	111	TLS4B Automatic Tank Gauge System	\N	N	\N	\N	2026-01-26 11:25:17.416+05	2026-01-26 11:25:17.416+05	\N	\N	Veeder-Root	https://www.cisa.gov/news-events/ics-advisories/icsa-25-296-03	Critical	CVE-2025-58428, CVE-2025-55067	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8080	111	ALS-Mini-S8, ALS-mini-s4 IP	\N	N	\N	\N	2026-01-26 11:25:17.417+05	2026-01-26 11:25:17.417+05	\N	\N	ASKI Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-25-296-02	Critical	CVE-2025-9574	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8081	111	Productivity Suite	\N	N	\N	\N	2026-01-26 11:25:17.418+05	2026-01-26 11:25:17.418+05	\N	\N	AutomationDirect	https://www.cisa.gov/news-events/ics-advisories/icsa-25-296-01	Critical	CVE-2025-62498, CVE-2025-61977, CVE-2025-62688, CVE-2025-61934, CVE-2025-58456, CVE-2025-58078, CVE-2025-58429, CVE-2025-59776, CVE-2025-60023	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8082	111	MinKNOW	\N	N	\N	\N	2026-01-26 11:25:17.42+05	2026-01-26 11:25:17.42+05	\N	\N	Oxford Nanopore Technologies	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-25-294-01	High	CVE-2024-35585, CVE-2025-54808, CVE-2025-10937	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8083	111	RAX701-GC-WP-01 P200R002C52, RAX701-GC-WP-01 P200R002C53	\N	N	\N	\N	2026-01-26 11:25:17.421+05	2026-01-26 11:25:17.421+05	\N	\N	Raisecomm	https://www.cisa.gov/news-events/ics-advisories/icsa-25-294-06	Critical	CVE-2025-11534	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8084	111	CloudEdge App, CloudEdge Online Cameras	\N	N	\N	\N	2026-01-26 11:25:17.422+05	2026-01-26 11:25:17.422+05	\N	\N	CloudEdge	https://www.cisa.gov/news-events/ics-advisories/icsa-25-294-05	High	CVE-2025-11757	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8085	111	RUGGEDCOM ROS Devices	\N	N	\N	\N	2026-01-26 11:25:17.423+05	2026-01-26 11:25:17.423+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-294-04	High	CVE-2023-52236, CVE-2025-41222, CVE-2025-41223, CVE-2025-41224	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8086	111	SIMATIC S7-1200 CPU V1/V2 Devices	\N	N	\N	\N	2026-01-26 11:25:17.425+05	2026-01-26 11:25:17.425+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-294-03	High	CVE-2011-20001, CVE-2011-20002	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8087	111	Compact GuardLogix 5370	\N	N	\N	\N	2026-01-26 11:25:17.426+05	2026-01-26 11:25:17.426+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-294-02	High	CVE-2025-9124	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8088	111	1783-NATR	\N	N	\N	\N	2026-01-26 11:25:17.427+05	2026-01-26 11:25:17.427+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-294-01	Critical	CVE-2025-7328, CVE-2025-7329, CVE-2025-7330	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8089	111	MACH GWS	\N	N	\N	\N	2026-01-26 11:25:17.428+05	2026-01-26 11:25:17.428+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-11	High	CVE-2025-39201, CVE-2025-39203, CVE-2025-39205	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8090	111	HyperLynx and Industrial Edge App Publisher	\N	N	\N	\N	2026-01-26 11:25:17.429+05	2026-01-26 11:25:17.429+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-10	High	CVE-2025-6554	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8091	111	TeleControl Server Basic	\N	N	\N	\N	2026-01-26 11:25:17.43+05	2026-01-26 11:25:17.43+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-09	Critical	CVE-2025-40765	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8092	111	SINEC NMS	\N	N	\N	\N	2026-01-26 11:25:17.431+05	2026-01-26 11:25:17.431+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-08	High	CVE-2025-40755	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8093	111	SIMATIC ET 200SP	\N	N	\N	\N	2026-01-26 11:25:17.432+05	2026-01-26 11:25:17.432+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-07	Critical	CVE-2025-40771	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8094	111	SiPass integrated	\N	N	\N	\N	2026-01-26 11:25:17.433+05	2026-01-26 11:25:17.433+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-06	High	CVE-2023-35002, CVE-2025-40772, CVE-2025-40773, CVE-2025-40774	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8095	111	Solid Edge	\N	N	\N	\N	2026-01-26 11:25:17.434+05	2026-01-26 11:25:17.434+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-05	High	CVE-2025-40809, CVE-2025-40810, CVE-2025-40811, CVE-2025-40812	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8096	111	ArmorStart AOP	\N	N	\N	\N	2026-01-26 11:25:17.435+05	2026-01-26 11:25:17.435+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-04	High	CVE-2025-9437	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8097	111	FactoryTalk ViewPoint	\N	N	\N	\N	2026-01-26 11:25:17.436+05	2026-01-26 11:25:17.436+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-03	High	CVE-2025-9066	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8098	111	FactoryTalk Linx	\N	N	\N	\N	2026-01-26 11:25:17.437+05	2026-01-26 11:25:17.437+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-02	High	CVE-2025-9067, CVE-2025-9068	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8099	111	FactoryTalk View Machine Edition and PanelView Plus 7	\N	N	\N	\N	2026-01-26 11:25:17.438+05	2026-01-26 11:25:17.438+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-289-01	High	CVE-2025-9064, CVE-2025-9063	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8100	111	1715 EtherNet/IP	\N	N	\N	\N	2026-01-26 11:25:17.439+05	2026-01-26 11:25:17.439+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-287-01	High	CVE-2025-9177, CVE-2025-9178	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8101	111	Stratix 5700, 5400, 5410, 5200, 5800	\N	N	\N	\N	2026-01-26 11:25:17.44+05	2026-01-26 11:25:17.44+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-282-03	High	CVE-2025-20352	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8102	111	Industrial Data Center (IDC) with Cisco Switching, IDC-Managed Support contract with Cisco Switching, Network-Managed Support contract with Cisco network switch, Firewall-Managed Support contract with Cisco firewall	\N	N	\N	\N	2026-01-26 11:25:17.441+05	2026-01-26 11:25:17.441+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-282-02	High	CVE-2025-20352	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8103	111	Asset Suite	\N	N	\N	\N	2026-01-26 11:25:17.442+05	2026-01-26 11:25:17.442+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-25-282-01	Medium	CVE-2025-10217	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8104	111	DIAScreen	\N	N	\N	\N	2026-01-26 11:25:17.443+05	2026-01-26 11:25:17.443+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-25-280-01	Medium	CVE-2025-59297, CVE-2025-59298, CVE-2025-59299, CVE-2025-59300	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8105	111	MSM Product	\N	N	\N	\N	2026-01-26 11:25:17.444+05	2026-01-26 11:25:17.444+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-25-275-02	High	CVE-2023-53155, CVE-2024-53429	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8106	111	Pro2 Series	\N	N	\N	\N	2026-01-26 11:25:17.445+05	2026-01-26 11:25:17.445+05	\N	\N	Raise3D	https://www.cisa.gov/news-events/ics-advisories/icsa-25-275-01	High	CVE-2025-10653	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8107	111	FortiOS	\N	N	\N	\N	2026-01-26 11:25:17.446+05	2026-01-26 11:25:17.446+05	\N	\N	Fortinet	https://nvd.nist.gov/vuln/detail/CVE-2025-58325	High	CVE-2025-58325	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8108	111	Fortinet Multiple Products Stack-Based Buffer Overflow Vulnerability	\N	N	\N	\N	2026-01-26 11:25:17.447+05	2026-01-26 11:25:17.447+05	\N	\N	Fortinet	https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2025-32756	Critical	CVE-2025-32756	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8109	111	Fortinet FortiOS Heap-Based Buffer Overflow Vulnerability	\N	N	\N	\N	2026-01-26 11:25:17.448+05	2026-01-26 11:25:17.448+05	\N	\N	Fortinet	https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2022-42475	Critical	CVE-2022-42475	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8110	111	Fortinet FortiOS and FortiProxy SSL-VPN Heap-Based Buffer Overflow Vulnerability:	\N	N	\N	\N	2026-01-26 11:25:17.449+05	2026-01-26 11:25:17.449+05	\N	\N	Fortinet	https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2023-27997	Critical	CVE-2023-27997	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8111	111	Fortinet FortiOS and FortiProxy Authentication Bypass Vulnerabilit	\N	N	\N	\N	2026-01-26 11:25:17.449+05	2026-01-26 11:25:17.45+05	\N	\N	Fortinet	https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2025-24472	Critical	CVE-2024-55591, CVE-2025-24472	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8112	111	Cisco IOS and IOS XE	\N	N	\N	\N	2026-01-26 11:25:17.45+05	2026-01-26 11:25:17.45+05	\N	\N	Cisco Systems, Inc.	https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2025-20352	High	CVE-2025-20352	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8113	111	Cisco IOS and IOS XE	\N	\N	\N	\N	2026-01-26 11:25:17.451+05	2026-01-26 11:25:17.451+05	\N	\N	Cisco Systems, Inc.	https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2025-20352	High	\N	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8114	111	Cisco IOS and IOS XE	\N	\N	\N	\N	2026-01-26 11:25:17.452+05	2026-01-26 11:25:17.452+05	\N	\N	Cisco Systems, Inc.	https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2025-20352	High	\N	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8115	112	SMART Alert (SiSA)	\N	N	\N	\N	2026-01-26 11:25:28.572+05	2026-01-26 11:25:28.572+05	\N	\N	SiRcom	https://www.cisa.gov/news-events/ics-advisories/icsa-25-329-06	Critical	CVE-2025-13483	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8116	112	Compact Vision System, Control Block, Controller, and Operator Unit products	\N	N	\N	\N	2026-01-26 11:25:28.573+05	2026-01-26 11:25:28.573+05	\N	\N	Festo	https://www.cisa.gov/news-events/ics-advisories/icsa-25-329-05	Critical	CVE-2022-22515, CVE-2022-31806	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8117	112	groov View	\N	N	\N	\N	2026-01-26 11:25:28.575+05	2026-01-26 11:25:28.575+05	\N	\N	Opto 22	https://www.cisa.gov/news-events/ics-advisories/icsa-25-329-04	High	CVE-2025-13084	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8118	112	TCIV-3+	\N	N	\N	\N	2026-01-26 11:25:28.577+05	2026-01-26 11:25:28.577+05	\N	\N	Zenitel	https://www.cisa.gov/news-events/ics-advisories/icsa-25-329-03	Critical	CVE-2025-64126, CVE-2025-64127, CVE-2025-64128, CVE-2025-64129, CVE-2025-64130	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8119	112	Arena Simulation	\N	N	\N	\N	2026-01-26 11:25:28.578+05	2026-01-26 11:25:28.578+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-329-02	High	CVE-2025-11918	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8120	112	Cobalt, Xenon, Argon, Lithium, Cobalt Share	\N	N	\N	\N	2026-01-26 11:25:28.58+05	2026-01-26 11:25:28.58+05	\N	\N	Ashlar-Vellum	https://www.cisa.gov/news-events/ics-advisories/icsa-25-329-01	High	CVE-2025-65084, CVE-2025-65085	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8121	112	Appleton UPSMON-PRO	\N	N	\N	\N	2026-01-26 11:25:28.582+05	2026-01-26 11:25:28.582+05	\N	\N	Emerson	https://www.cisa.gov/news-events/ics-advisories/icsa-25-324-06	Critical	CVE-2024-3871	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8122	112	Didactic products	\N	N	\N	\N	2026-01-26 11:25:28.584+05	2026-01-26 11:25:28.584+05	\N	\N	Festo	https://www.cisa.gov/news-events/ics-advisories/icsa-25-324-05	High	CVE-2023-26293	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8123	112	MSE6-C2M/D2M/E2M	\N	N	\N	\N	2026-01-26 11:25:28.586+05	2026-01-26 11:25:28.586+05	\N	\N	Festo	https://www.cisa.gov/news-events/ics-advisories/icsa-25-324-04	High	CVE-2023-3634	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8124	112	GRV-EPIC-PR1, GRV-EPIC-PR2, groov RIO	\N	N	\N	\N	2026-01-26 11:25:28.588+05	2026-01-26 11:25:28.588+05	\N	\N	Opto 22	https://www.cisa.gov/news-events/ics-advisories/icsa-25-324-03	High	CVE-2025-13087	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8125	112	P201 and QC021	\N	N	\N	\N	2026-01-26 11:25:28.59+05	2026-01-26 11:25:28.59+05	\N	\N	iCam365	https://www.cisa.gov/news-events/ics-advisories/icsa-25-324-02	High	CVE-2025-64770, CVE-2025-62674	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8126	112	WebCTRL Premium Server	\N	N	\N	\N	2026-01-26 11:25:28.592+05	2026-01-26 11:25:28.592+05	\N	\N	Automated Logic	https://www.cisa.gov/news-events/ics-advisories/icsa-25-324-01	Critical	CVE-2024-8527, CVE-2024-8528	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8127	112	EWIO2	\N	N	\N	\N	2026-01-26 11:25:28.595+05	2026-01-26 11:25:28.595+05	\N	\N	METZ CONNECT	https://www.cisa.gov/news-events/ics-advisories/icsa-25-322-05	Critical	CVE-2025-41733, CVE-2025-41734, CVE-2025-41735, CVE-2025-41736, CVE-2025-41737	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8128	112	PowerChute Serial Shutdown	\N	N	\N	\N	2026-01-26 11:25:28.597+05	2026-01-26 11:25:28.597+05	\N	\N	Schneider  Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-25-322-04	High	CVE-2025-11565, CVE-2025-11566, CVE-2025-11567	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8129	112	Pro 3EM	\N	N	\N	\N	2026-01-26 11:25:28.599+05	2026-01-26 11:25:28.599+05	\N	\N	Shelly	https://www.cisa.gov/news-events/ics-advisories/icsa-25-322-03	High	CVE-2025-12056	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8130	112	Pro 4PM	\N	N	\N	\N	2026-01-26 11:25:28.602+05	2026-01-26 11:25:28.602+05	\N	\N	Shelly	https://www.cisa.gov/news-events/ics-advisories/icsa-25-322-02	High	CVE-2025-11243	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8131	112	EcoStruxure Machine SCADA Expert & Pro-face BLUE Open Studio	\N	N	\N	\N	2026-01-26 11:25:28.604+05	2026-01-26 11:25:28.604+05	\N	\N	Schneider  Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-25-322-01	High	CVE-2025-9317	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8132	112	Software Center and Solid Edge	\N	N	\N	\N	2026-01-26 11:25:28.605+05	2026-01-26 11:25:28.605+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-17	High	CVE-2025-40827	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8133	112	Altair Grid Engine	\N	N	\N	\N	2026-01-26 11:25:28.607+05	2026-01-26 11:25:28.607+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-16	High	CVE-2025-40760, CVE-2025-40763	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8134	112	COMOS	\N	N	\N	\N	2026-01-26 11:25:28.608+05	2026-01-26 11:25:28.608+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-15	Critical	CVE-2023-45133, CVE-2024-0056	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8135	112	Solid Edge	\N	N	\N	\N	2026-01-26 11:25:28.609+05	2026-01-26 11:25:28.609+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-14	High	CVE-2025-40744	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8136	112	LOGO! 8 BM Devices	\N	N	\N	\N	2026-01-26 11:25:28.61+05	2026-01-26 11:25:28.61+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-13	High	CVE-2025-40815, CVE-2025-40816, CVE-2025-40817	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8137	112	Spectrum Power 4	\N	N	\N	\N	2026-01-26 11:25:28.611+05	2026-01-26 11:25:28.611+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-12	High	CVE-2024-32008, CVE-2024-32009, CVE-2024-32010, CVE-2024-32011, CVE-2024-32014	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8138	112	SICAM P850 family and SICAM P855 family	\N	N	\N	\N	2026-01-26 11:25:28.612+05	2026-01-26 11:25:28.612+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-11	Medium	CVE-2023-30901, CVE-2023-31238	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8139	112	AADvance-Trusted SIS Workstation	\N	N	\N	\N	2026-01-26 11:25:28.613+05	2026-01-26 11:25:28.613+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-10	High	CVE-2024-48510	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8140	112	FactoryTalk Policy Manager	\N	N	\N	\N	2026-01-26 11:25:28.615+05	2026-01-26 11:25:28.615+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-09	High	CVE-2024-22019	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8141	112	Lynx+ Gateway	\N	N	\N	\N	2026-01-26 11:25:28.616+05	2026-01-26 11:25:28.616+05	\N	\N	General Industrial Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-08	Critical	CVE-2025-55034, CVE-2025-58083, CVE-2025-59780, CVE-2025-62765	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8142	112	FactoryTalk DataMosaix Private Cloud	\N	N	\N	\N	2026-01-26 11:25:28.617+05	2026-01-26 11:25:28.617+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-07	High	CVE-2025-11084, CVE-2025-11085	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8143	112	Studio 5000 Simulation Interface	\N	N	\N	\N	2026-01-26 11:25:28.618+05	2026-01-26 11:25:28.618+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-06	Critical	CVE-2025-11696, CVE-2025-11697	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8144	112	Verve Asset Manager	\N	N	\N	\N	2026-01-26 11:25:28.619+05	2026-01-26 11:25:28.619+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-05	Critical	CVE-2025-11862	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8145	112	Brightpick Mission Control / Internal Logic Control	\N	N	\N	\N	2026-01-26 11:25:28.62+05	2026-01-26 11:25:28.62+05	\N	\N	Brightpick AI	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-04	High	CVE-2025-64307, CVE-2025-64308, CVE-2025-64309	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8146	112	Edge	\N	N	\N	\N	2026-01-26 11:25:28.621+05	2026-01-26 11:25:28.621+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-03	High	CVE-2025-9317	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8147	112	Application Server IDE	\N	N	\N	\N	2026-01-26 11:25:28.622+05	2026-01-26 11:25:28.622+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-02	High	CVE-2025-8386	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8148	112	MELSEC iQ-F Series	\N	N	\N	\N	2026-01-26 11:25:28.623+05	2026-01-26 11:25:28.623+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-25-317-01	Medium	CVE-2025-10259	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8149	112	FBXi, FBVi, FBTi, CBXi	\N	N	\N	\N	2026-01-26 11:25:28.624+05	2026-01-26 11:25:28.624+05	\N	\N	ABB	https://www.cisa.gov/news-events/ics-advisories/icsa-25-310-03	High	CVE-2024-48842, CVE-2024-48851, CVE-2025-10205, CVE-2025-10207	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8150	112	Ubox	\N	N	\N	\N	2026-01-26 11:25:28.625+05	2026-01-26 11:25:28.625+05	\N	\N	Ubia	https://www.cisa.gov/news-events/ics-advisories/icsa-25-310-02	High	CVE-2025-12636	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8151	112	DeviceOn/iEdge	\N	N	\N	\N	2026-01-26 11:25:28.626+05	2026-01-26 11:25:28.626+05	\N	\N	Advantech	https://www.cisa.gov/news-events/ics-advisories/icsa-25-310-01	High	CVE-2025-64302, CVE-2025-62630, CVE-2025-59171, CVE-2025-58423	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8152	112	ICM Viewer	\N	N	\N	\N	2026-01-26 11:25:28.627+05	2026-01-26 11:25:28.627+05	\N	\N	IDIS	https://www.cisa.gov/news-events/ics-advisories/icsa-25-308-05	High	CVE-2025-12556	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8153	112	VizAir	\N	N	\N	\N	2026-01-26 11:25:28.627+05	2026-01-26 11:25:28.627+05	\N	\N	Radiometrics	https://www.cisa.gov/news-events/ics-advisories/icsa-25-308-04	Critical	CVE-2025-61945, CVE-2025-54863, CVE-2025-61956	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8154	112	CNCSoft-G2	\N	N	\N	\N	2026-01-26 11:25:28.629+05	2026-01-26 11:25:28.629+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-25-308-03	High	CVE-2025-58317	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8155	112	License Plate Recognition (LPR) Camera	\N	N	\N	\N	2026-01-26 11:25:28.63+05	2026-01-26 11:25:28.63+05	\N	\N	Survision	https://www.cisa.gov/news-events/ics-advisories/icsa-25-308-02	Critical	CVE-2025-12108	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8156	112	Vulnerabilities,                                                                                 Industrial Control Systems	\N	N	\N	\N	2026-01-26 11:25:28.631+05	2026-01-26 11:25:28.631+05	\N	\N	Fuji Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-25-308-01	Critical	CVE-2025-54496, CVE-2025-54526, CVE-2025-53524	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8157	113	Axis Communications Camera Station Pro, Camera Station, and Device Manager	\N	\N	\N	\N	2026-01-26 11:25:43.564+05	2026-01-26 11:25:43.564+05	\N	\N	Axis Communications	https://www.cisa.gov/news-events/ics-advisories/icsa-25-352-08	Critical	CVE-2025-30023, CVE-2025-30024, CVE-2025-30025, CVE-2025-30026	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8158	113	Rockwell Automation Micro820, Micro850, Micro870	\N	\N	\N	\N	2026-01-26 11:25:43.566+05	2026-01-26 11:25:43.566+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-352-07	High	CVE-2025-13823, CVE-2025-13824	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8159	113	Advantech WebAccess/SCADA	\N	\N	\N	\N	2026-01-26 11:25:43.567+05	2026-01-26 11:25:43.567+05	\N	\N	Advantech	https://www.cisa.gov/news-events/ics-advisories/icsa-25-352-06	High	CVE-2025-14850, CVE-2025-14849, CVE-2025-14848, CVE-2025-46268, CVE-2025-67653	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8160	113	Siemens Interniche IP-Stack	\N	\N	\N	\N	2026-01-26 11:25:43.569+05	2026-01-26 11:25:43.569+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-352-05	High	CVE-2025-40820	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8161	113	Mitsubishi Electric Iconics Digital Solutions and Mitsubishi Electrics Products	\N	\N	\N	\N	2026-01-26 11:25:43.571+05	2026-01-26 11:25:43.571+05	\N	\N	ICONICS, Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-25-352-04	High	CVE-2025-11774	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8162	113	National Instruments LabView	\N	\N	\N	\N	2026-01-26 11:25:43.572+05	2026-01-26 11:25:43.572+05	\N	\N	National Instruments	https://www.cisa.gov/news-events/ics-advisories/icsa-25-352-03	High	CVE-2025-64461, CVE-2025-64462, CVE-2025-64463, CVE-2025-64464, CVE-2025-64465, CVE-2025-64466, CVE-2025-64467, CVE-2025-64468, CVE-2025-64469	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8163	113	Schneider Electric EcoStruxure Foxboro DCS Advisor	\N	\N	\N	\N	2026-01-26 11:25:43.573+05	2026-01-26 11:25:43.573+05	\N	\N	Schneider  Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-25-352-02	Critical	CVE-2025-59287	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8164	113	Inductive Automation Ignition	\N	\N	\N	\N	2026-01-26 11:25:43.574+05	2026-01-26 11:25:43.574+05	\N	\N	Inductive Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-25-352-01	Medium	CVE-2025-13911	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8165	113	Mitsubishi Electric GT Designer3	\N	\N	\N	\N	2026-01-26 11:25:43.575+05	2026-01-26 11:25:43.575+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-25-350-04	Medium	CVE-2025-11009	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8166	113	Hitachi Energy AFS, AFR and AFF Series	\N	\N	\N	\N	2026-01-26 11:25:43.576+05	2026-01-26 11:25:43.576+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-25-350-03	Critical	CVE-2024-3596	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8167	113	Johnson Controls PowerG, IQPanel and IQHub	\N	\N	\N	\N	2026-01-26 11:25:43.577+05	2026-01-26 11:25:43.577+05	\N	\N	Johnson Controls Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-25-350-02	High	CVE-2025-61738, CVE-2025-61739, CVE-2025-26379, CVE-2025-61740	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8168	113	Güralp Systems Fortimus Series, Minimus Series, and Certimus Series	\N	\N	\N	\N	2026-01-26 11:25:43.578+05	2026-01-26 11:25:43.578+05	\N	\N	Güralp Systems	https://www.cisa.gov/news-events/ics-advisories/icsa-25-350-01	Medium	CVE-2025-14466	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8169	113	DICOM (GDCM)	\N	\N	\N	\N	2026-01-26 11:25:43.579+05	2026-01-26 11:25:43.579+05	\N	\N	Grassroots	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-25-345-01	Medium	CVE-2025-11266	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8170	113	Panoramic Dental Imaging Software	\N	\N	\N	\N	2026-01-26 11:25:43.581+05	2026-01-26 11:25:43.581+05	\N	\N	Varex Imaging	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-25-345-02	High	CVE-2024-22774	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8171	113	OpenPLC_V3	\N	\N	\N	\N	2026-01-26 11:25:43.581+05	2026-01-26 11:25:43.581+05	\N	\N	OpenPLC_V3	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-10	High	CVE-2025-13970	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8172	113	Gridscale X Prepay	\N	\N	\N	\N	2026-01-26 11:25:43.582+05	2026-01-26 11:25:43.582+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-09	Medium	CVE-2025-40806, CVE-2025-40807	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8173	113	Energy Services	\N	\N	\N	\N	2026-01-26 11:25:43.584+05	2026-01-26 11:25:43.584+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-08	High	CVE-2025-59392	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8174	113	Building X - Security Manager Edge Controller (ACC-AP)	\N	\N	\N	\N	2026-01-26 11:25:43.585+05	2026-01-26 11:25:43.585+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-07	Medium	CVE-2022-31807	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8175	113	SINEMA Remote Connect Server	\N	\N	\N	\N	2026-01-26 11:25:43.586+05	2026-01-26 11:25:43.586+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-06	Medium	CVE-2025-40818, CVE-2025-40819	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8176	113	Advanced Licensing (SALT) Toolkit	\N	\N	\N	\N	2026-01-26 11:25:43.587+05	2026-01-26 11:25:43.587+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-05	Critical	CVE-2025-40801	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8177	113	IAM Client	\N	\N	\N	\N	2026-01-26 11:25:43.588+05	2026-01-26 11:25:43.588+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-04	Critical	CVE-2025-40800	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8178	113	AzeoTech DAQFactory	\N	\N	\N	\N	2026-01-26 11:25:43.589+05	2026-01-26 11:25:43.589+05	\N	\N	AzeoTech	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-03	High	CVE-2025-66590, CVE-2025-66589, CVE-2025-66588, CVE-2025-66586, CVE-2025-66585	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8179	113	iSTAR Ultra, iSTAR Ultra SE, iSTAR Ultra G2, iSTAR Ultra G2 SE, iSTAR Edge G2, iSTAR Ultra LT	\N	\N	\N	\N	2026-01-26 11:25:43.59+05	2026-01-26 11:25:43.59+05	\N	\N	Johnson Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-02	High	CVE-2025-43873, CVE-2025-43874	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8180	113	iSTAR Ultra, iSTAR Ultra SE, iSTAR Ultra G2, iSTAR Ultra G2 SE, iSTAR Edge G2	\N	\N	\N	\N	2026-01-26 11:25:43.591+05	2026-01-26 11:25:43.591+05	\N	\N	Johnson Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-25-345-01	High	CVE-2025-43875, CVE-2025-43876	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8181	113	DCS-F5614-L1	\N	\N	\N	\N	2026-01-26 11:25:43.593+05	2026-01-26 11:25:43.593+05	\N	\N	D-Link (India Limited), Sparsh Securitech, Securus CCTV	https://www.cisa.gov/news-events/ics-advisories/icsa-25-343-03	Critical	CVE-2025-13607	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8182	113	LX Appliance	\N	\N	\N	\N	2026-01-26 11:25:43.594+05	2026-01-26 11:25:43.594+05	\N	\N	Festo	https://www.cisa.gov/news-events/ics-advisories/icsa-25-343-02	Medium	CVE-2021-23414	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8183	113	U-Boot	\N	\N	\N	\N	2026-01-26 11:25:43.595+05	2026-01-26 11:25:43.595+05	\N	\N	U-Boot	https://www.cisa.gov/news-events/ics-advisories/icsa-25-343-01	High	CVE-2025-24857	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8184	113	iView	\N	\N	\N	\N	2026-01-26 11:25:43.596+05	2026-01-26 11:25:43.596+05	\N	\N	Advantech	https://www.cisa.gov/news-events/ics-advisories/icsa-25-338-07	High	CVE-2025-13373	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8185	113	Monitoring Platform (Cloud API & Device Control API)	\N	\N	\N	\N	2026-01-26 11:25:43.597+05	2026-01-26 11:25:43.597+05	\N	\N	SolisCloud	https://www.cisa.gov/news-events/ics-advisories/icsa-25-338-06	High	CVE-2025-13932	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8186	113	DCIM dcTrack, Power IQ	\N	\N	\N	\N	2026-01-26 11:25:43.598+05	2026-01-26 11:25:43.598+05	\N	\N	Sunbird	https://www.cisa.gov/news-events/ics-advisories/icsa-25-338-05	High	CVE-2025-66238, CVE-2025-66237	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8187	113	iSTAR eX, iSTAR Edge, iSTAR Ultra LT, iSTAR Ultra, iSTAR Ultra SE	\N	\N	\N	\N	2026-01-26 11:25:43.599+05	2026-01-26 11:25:43.599+05	\N	\N	Johnson Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-25-338-04	High	CVE-2025-61736	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8188	113	OpenBlue Mobile Web Application for OpenBlue Workplace	\N	\N	\N	\N	2026-01-26 11:25:43.6+05	2026-01-26 11:25:43.6+05	\N	\N	Johnson Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-25-338-03	Critical	CVE-2025-26381	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8189	113	MAXHUB Pivot	\N	\N	\N	\N	2026-01-26 11:25:43.6+05	2026-01-26 11:25:43.6+05	\N	\N	MAXHUB	https://www.cisa.gov/news-events/ics-advisories/icsa-25-338-02	High	CVE-2025-53704	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8190	113	GX Works2	\N	\N	\N	\N	2026-01-26 11:25:43.601+05	2026-01-26 11:25:43.601+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-25-338-01	Medium	CVE-2025-3784	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8191	113	EC2 Software NMIS BioDose	\N	\N	\N	\N	2026-01-26 11:25:43.602+05	2026-01-26 11:25:43.602+05	\N	\N	Mirion Technologies	https://www.cisa.gov/news-events/ics-medical-advisories/icsma-25-336-01	High	CVE-2025-64642, CVE-2025-64298, CVE-2025-61940, CVE-2025-64778, CVE-2025-62575	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8192	113	iHUB and iHUB Lite	\N	\N	\N	\N	2026-01-26 11:25:43.603+05	2026-01-26 11:25:43.603+05	\N	\N	Iskra	https://www.cisa.gov/news-events/ics-advisories/icsa-25-336-02	Critical	CVE-2025-13510	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8193	113	Longwatch	\N	\N	\N	\N	2026-01-26 11:25:43.604+05	2026-01-26 11:25:43.604+05	\N	\N	Industrial Video & Control	https://www.cisa.gov/news-events/ics-advisories/icsa-25-336-01	Critical	CVE-2025-13658	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8194	113	Fortinet FortiOS, FortiSwitchMaster, FortiProxy, and FortiWeb	\N	\N	\N	\N	2026-01-26 11:25:43.605+05	2026-01-26 11:25:43.605+05	\N	\N	Fortinet	https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2025-59718	Critical	CVE-2025-59719, CVE-2025-59719	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8195	113	Fortinet FortiOS, FortiSwitchMaster, FortiProxy, and FortiWeb	\N	\N	\N	\N	2026-01-26 11:25:43.606+05	2026-01-26 11:25:43.606+05	\N	\N	Fortinet	https://www.cisa.gov/known-exploited-vulnerabilities-catalog?field_cve=CVE-2025-59718	Critical	\N	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8514	127	Autopilot	\N	N	\N	\N	2026-04-08 17:38:03.323+05	2026-04-08 17:38:03.323+05	\N	\N	PX4	https://www.cisa.gov/news-events/ics-advisories/icsa-26-090-02	Critical	CVE-2026-1579	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8515	127	Remote Spectrum Monitor MS27100A	\N	N	\N	\N	2026-04-08 17:38:03.325+05	2026-04-08 17:38:03.325+05	\N	\N	Anritsu	https://www.cisa.gov/news-events/ics-advisories/icsa-26-090-01	Critical	CVE-2026-3356	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8516	127	Windchill PDMLink	\N	N	\N	\N	2026-04-08 17:38:03.329+05	2026-04-08 17:38:03.329+05	\N	\N	PTC	https://www.cisa.gov/news-events/ics-advisories/icsa-26-085-03	Critical	CVE-2026-4681	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8517	127	OC Messaging	\N	N	\N	\N	2026-04-08 17:38:03.332+05	2026-04-08 17:38:03.332+05	\N	\N	OpenCode Systems	https://www.cisa.gov/news-events/ics-advisories/icsa-26-085-02	High	CVE-2025-70614	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8518	127	Hardware	\N	N	\N	\N	2026-04-08 17:38:03.335+05	2026-04-08 17:38:03.335+05	\N	\N	WAGO	https://www.cisa.gov/news-events/ics-advisories/icsa-26-085-02	Critical	CVE-2026-3587	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8519	127	ProLeiT	\N	N	\N	\N	2026-04-08 17:38:03.337+05	2026-04-08 17:38:03.337+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-085-01	Critical	CVE-2025-49844, CVE-2025-46817, CVE-2025-46818, CVE-2025-46819	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8520	127	EcoStruxure Foxboro DCS	\N	N	\N	\N	2026-04-08 17:38:03.34+05	2026-04-08 17:38:03.34+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-083-02	Medium	CVE-2026-1286	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8521	127	Mosaic Show Controller Firmware	\N	N	\N	\N	2026-04-08 17:38:03.341+05	2026-04-08 17:38:03.341+05	\N	\N	Pharos Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-26-083-01	Critical	CVE-2026-2417	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8522	127	WebCTRL Premium Server	\N	N	\N	\N	2026-04-08 17:38:03.344+05	2026-04-08 17:38:03.344+05	\N	\N	Automated Logic	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-08	Critical	CVE-2026-25086, CVE-2026-32666, CVE-2026-24060	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8523	127	eParking.fi	\N	N	\N	\N	2026-04-08 17:38:03.346+05	2026-04-08 17:38:03.346+05	\N	\N	IGL-Technologies	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-07	Critical	CVE-2026-29796, CVE-2026-31903, CVE-2026-32663, CVE-2026-31926	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8524	127	Chargeportal	\N	N	\N	\N	2026-04-08 17:38:03.347+05	2026-04-08 17:38:03.347+05	\N	\N	CTEK	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-06	Critical	CVE-2026-25192, CVE-2026-31904, CVE-2026-27649, CVE-2026-28204	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8525	127	M800VW (BND-2051W000)	\N	N	\N	\N	2026-04-08 17:38:03.348+05	2026-04-08 17:38:03.348+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-05	Medium	CVE-2025-2399	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8526	127	EcoStruxure Power Monitoring Expert (PME) 2022	\N	N	\N	\N	2026-04-08 17:38:03.35+05	2026-04-08 17:38:03.35+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-04	High	CVE-2025-11739	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8527	127	EcoStruxure™ Automation Expert	\N	N	\N	\N	2026-04-08 17:38:03.351+05	2026-04-08 17:38:03.351+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-03	High	CVE-2026-2273	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8528	127	Modicon Controllers M241	\N	N	\N	\N	2026-04-08 17:38:03.352+05	2026-04-08 17:38:03.352+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-02	Medium	CVE-2025-13902	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8529	127	Modicon M241	\N	N	\N	\N	2026-04-08 17:38:03.354+05	2026-04-08 17:38:03.354+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-078-01	Medium	CVE-2025-13901	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8530	127	SICAM SIAPP SDK	\N	N	\N	\N	2026-04-08 17:38:03.355+05	2026-04-08 17:38:03.355+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-076-04	High	CVE-2026-25569, CVE-2026-25570, CVE-2026-25571, CVE-2026-25572, CVE-2026-25573, CVE-2026-25605	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8531	127	EcoStruxure IT Data Center Expert	\N	N	\N	\N	2026-04-08 17:38:03.357+05	2026-04-08 17:38:03.357+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-076-03	High	CVE-2025-13957	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8532	127	SCADAPack™	\N	N	\N	\N	2026-04-08 17:38:03.358+05	2026-04-08 17:38:03.358+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-076-02	Critical	CVE-2026-0667	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8533	127	Software	\N	N	\N	\N	2026-04-08 17:38:03.36+05	2026-04-08 17:38:03.36+05	8	3	FESTO	https://www.cisa.gov/news-events/ics-advisories/icsa-26-076-01	Critical	CVE-2025-2595, CVE-2010-5250, CVE-2017-3735, CVE-2018-0739, CVE-2018-10612, CVE-2018-20025, CVE-2018-20026, CVE-2019-13532, CVE-2019-13538, CVE-2019-13542, CVE-2019-13548, CVE-2019-18858, CVE-2019-19789, CVE-2019-5105, CVE-2019-9008, CVE-2019-9009, CVE-2019-9010, CVE-2019-9011, CVE-2019-9012, CVE-2019-9013, CVE-2020-10245, CVE-2020-12067, CVE-2020-12068, CVE-2020-12069, CVE-2020-14509, CVE-2020-14513, CVE-2020-14515, CVE-2020-14517, CVE-2020-14519, CVE-2020-15806, CVE-2020-16233, CVE-2020-7052, CVE-2021-21863, CVE-2021-21864, CVE-2021-21865, CVE-2021-21866, CVE-2021-21867, CVE-2021-21868, CVE-2021-21869, CVE-2021-29239, CVE-2021-29240, CVE-2021-29241, CVE-2021-29242, CVE-2021-30186, CVE-2021-30187, CVE-2021-30188, CVE-2021-30190, CVE-2021-30195, CVE-2021-33485, CVE-2021-33486, CVE-2021-34593, CVE-2021-34595, CVE-2021-34596, CVE-2021-36763, CVE-2021-36764, CVE-2021-36765, CVE-2022-1965, CVE-2022-1989, CVE-2022-22508, CVE-2022-22513, CVE-2022-22514, CVE-2022-22515, CVE-2022-22516, CVE-2022-22517, CVE-2022-22519, CVE-2022-30791, CVE-2022-30792, CVE-2022-31805, CVE-2022-31806, CVE-2022-32136, CVE-2022-32137, CVE-2022-32138, CVE-2022-32139, CVE-2022-32140, CVE-2022-32141, CVE-2022-32142, CVE-2022-32143, CVE-2022-4046, CVE-2022-4048, CVE-2022-4224, CVE-2022-47378, CVE-2022-47379, CVE-2022-47380, CVE-2022-47381, CVE-2022-47383, CVE-2022-47384, CVE-2022-47385, CVE-2022-47386, CVE-2022-47387, CVE-2022-47388, CVE-2022-47389, CVE-2022-47390, CVE-2022-47391, CVE-2022-47392, CVE-2022-47393, CVE-2023-3662, CVE-2023-3663, CVE-2023-3669, CVE-2023-3670, CVE-2023-37545, CVE-2023-37546, CVE-2023-37547, CVE-2023-37548, CVE-2023-37549, CVE-2023-37550, CVE-2023-37551, CVE-2023-37552, CVE-2023-37553, CVE-2023-37554, CVE-2023-37555, CVE-2023-37556, CVE-2023-37557, CVE-2023-37558, CVE-2023-37559, CVE-2023-3935, CVE-2023-49675, CVE-2023-49676, CVE-2023-6357, CVE-2024-5000, CVE-2024-8175, CVE-2025-0694, CVE-2025-1468, CVE-2025-41658, CVE-2025-41659, CVE-2020-11023, CVE-2022-47382	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8534	127	Heliox Flex 180 kW EV Charging Station	\N	N	\N	\N	2026-04-08 17:38:03.361+05	2026-04-08 17:38:03.361+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-05	Low	CVE-2025-27769	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8535	127	SIMATIC Drive Controller CPU 1504D TF (6ES7615-4DF10-0AB0)	\N	N	\N	\N	2026-04-08 17:38:03.362+05	2026-04-08 17:38:03.362+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-04	Critical	CVE-2025-40943	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8536	127	SIDIS Prime	\N	N	\N	\N	2026-04-08 17:38:03.364+05	2026-04-08 17:38:03.364+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-03	High	CVE-2024-29857, CVE-2024-30171, CVE-2024-30172, CVE-2024-41996, CVE-2025-6965, CVE-2025-7783, CVE-2025-9230, CVE-2025-9232, CVE-2025-9670, CVE-2025-12816, CVE-2025-15284, CVE-2025-58751, CVE-2025-58752, CVE-2025-58754, CVE-2025-62522, CVE-2025-64718, CVE-2025-64756, CVE-2025-66030, CVE-2025-66031, CVE-2025-66035, CVE-2025-66412, CVE-2025-69277, CVE-2026-22610	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8537	127	RUGGEDCOM APE1808	\N	N	\N	\N	2026-04-08 17:38:03.365+05	2026-04-08 17:38:03.365+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-071-02	Critical	CVE-2025-55018, CVE-2025-62439, CVE-2025-64157, CVE-2026-24858	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8538	127	MultiHaul MH-B100-CCS	\N	N	\N	\N	2026-04-08 17:38:03.366+05	2026-04-08 17:38:03.366+05	\N	\N	Ceragon	https://www.cisa.gov/news-events/ics-advisories/icsa-26-069-04	Medium	CVE-2025-57176	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8539	127	IQ4E Firmware	\N	N	\N	\N	2026-04-08 17:38:03.368+05	2026-04-08 17:38:03.368+05	\N	\N	Honeywell	https://www.cisa.gov/news-events/ics-advisories/icsa-26-069-03	Critical	CVE-2026-3611	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8540	127	EDS3000PS	\N	N	\N	\N	2026-04-08 17:38:03.369+05	2026-04-08 17:38:03.369+05	\N	\N	Lantronix	https://www.cisa.gov/news-events/ics-advisories/icsa-26-069-02	Critical	CVE-2025-67034, CVE-2025-67035, CVE-2025-67036, CVE-2025-67037, CVE-2025-67038, CVE-2025-67039, CVE-2025-70082, CVE-2025-67041	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8541	127	api.everon.io	\N	N	\N	\N	2026-04-08 17:38:03.37+05	2026-04-08 17:38:03.37+05	\N	\N	Everon	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-08	Critical	CVE-2026-26288, CVE-2026-24696, CVE-2026-20748, CVE-2026-27027	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8542	127	LID-3300IP	\N	N	\N	\N	2026-04-08 17:38:03.372+05	2026-04-08 17:38:03.372+05	\N	\N	Labkotec	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-05	Critical	CVE-2026-1775	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8543	127	Portwell Engineering Toolkits	\N	N	\N	\N	2026-04-08 17:38:03.373+05	2026-04-08 17:38:03.373+05	\N	\N	Portwell	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-04	High	CVE-2026-3437	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8544	127	RTU500 series CMU Firmware	\N	N	\N	\N	2026-04-08 17:38:03.375+05	2026-04-08 17:38:03.375+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-03	High	CVE-2026-1772, CVE-2026-1773, CVE-2024-8176, CVE-2025-59375	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8545	127	Relion REB500	\N	N	\N	\N	2026-04-08 17:38:03.376+05	2026-04-08 17:38:03.376+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-062-02	Medium	CVE-2026-2459, CVE-2026-2460	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8546	127	MELSEC iQ-F Series FX5-ENET/IP Ethernet Module FX5-ENET/IP	\N	N	\N	\N	2026-04-08 17:38:03.377+05	2026-04-08 17:38:03.377+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-62-01	High	CVE-2026-1874, CVE-2026-1875, CVE-2026-1876	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8547	127	SD-WAN	\N	N	\N	\N	2026-04-08 17:38:03.379+05	2026-04-08 17:38:03.379+05	\N	\N	CISCO	https://sec.cloudapps.cisco.com/security/center/content/CiscoSecurityAdvisory/cisco-sa-sdwan-authbp-qwCX8D4v	Critical	CVE-2026-20122, CVE-2026-20126, CVE-2026-20128, CVE-2026-20129, CVE-2026-20133	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8548	127	Cisco Secure Firewall Management Center Cisco Security Cloud Control (SCC) Firewall Management	\N	N	\N	\N	2026-04-08 17:38:03.38+05	2026-04-08 17:38:03.38+05	\N	\N	CISCO	https://www.cisa.gov/news-events/alerts/2026/03/19/cisa-adds-one-known-exploited-vulnerability-catalog	Critical	CVE-2026-20131	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8238	118	Rockwell Automation ControlLogix	\N	N	\N	\N	2026-02-23 10:00:54.05+05	2026-02-23 10:00:54.05+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-029-03	High	CVE-2025-14027	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8239	118	Rockwell Automation ArmorStart LT	\N	N	\N	\N	2026-02-23 10:00:54.052+05	2026-02-23 10:00:54.052+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-029-02	High	CVE-2025-9464, CVE-2025-9465, CVE-2025-9466, CVE-2025-9278, CVE-2025-9279, CVE-2025-9280, CVE-2025-9281, CVE-2025-9282, CVE-2025-9283	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8240	118	Encoder Series	\N	N	\N	\N	2026-02-23 10:00:54.053+05	2026-02-23 10:00:54.053+05	\N	\N	KiloView	https://www.cisa.gov/news-events/ics-advisories/icsa-26-029-01	Critical	CVE-2026-1453	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8241	118	Johnson Controls Metasys Products	\N	N	\N	\N	2026-02-23 10:00:54.055+05	2026-02-23 10:00:54.055+05	\N	\N	Johnson Controls	https://www.cisa.gov/news-events/ics-advisories/icsa-26-027-04	Critical	CVE-2025-26385	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8242	118	Schneider Electric Zigbee Products	\N	N	\N	\N	2026-02-23 10:00:54.056+05	2026-02-23 10:00:54.056+05	\N	\N	Schneider  Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-027-03	Medium	CVE-2024-6350, CVE-2024-6351, CVE-2024-6352, CVE-2024-10106, CVE-2024-7322	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8243	118	Festo Didactic SE MES PC	\N	N	\N	\N	2026-02-23 10:00:54.058+05	2026-02-23 10:00:54.058+05	\N	\N	Festo	https://www.cisa.gov/news-events/ics-advisories/icsa-26-027-02	Critical	CVE-2019-11036, CVE-2023-25727, CVE-2021-2011, CVE-2022-32083, CVE-2021-46668, CVE-2018-19518, CVE-2021-2194, CVE-2019-11049, CVE-2022-31626, CVE-2022-32084, CVE-2022-32088, CVE-2022-27377,	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8244	118	iba Systems ibaPDA	\N	N	\N	\N	2026-02-23 10:00:54.061+05	2026-02-23 10:00:54.061+05	\N	\N	iba Systems	https://www.cisa.gov/news-events/ics-advisories/icsa-26-027-01	Critical	CVE-2025-14988	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8245	118	EVMAPA	\N	N	\N	\N	2026-02-23 10:00:54.063+05	2026-02-23 10:00:54.063+05	\N	\N	EVMAPA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-022-08	Critical	CVE-2025-54816, CVE-2025-53968, CVE-2025-55705	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8246	118	Delta Electronics DIAView	\N	N	\N	\N	2026-02-23 10:00:54.065+05	2026-02-23 10:00:54.065+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-022-07	High	CVE-2026-0975	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8247	118	Elevation Hubs	\N	N	\N	\N	2026-02-23 10:00:54.067+05	2026-02-23 10:00:54.067+05	\N	\N	Hubitat	https://www.cisa.gov/news-events/ics-advisories/icsa-26-022-06	Critical	CVE-2026-1201	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8248	118	Weintek cMT X Series HMI EasyWeb Service	\N	N	\N	\N	2026-02-23 10:00:54.069+05	2026-02-23 10:00:54.069+05	\N	\N	Weintek	https://www.cisa.gov/news-events/ics-advisories/icsa-26-022-05	High	CVE-2025-14750, CVE-2025-14751	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8249	118	Johnson Controls Inc. iSTAR Configuration Utility (ICU) tool	\N	N	\N	\N	2026-02-23 10:00:54.07+05	2026-02-23 10:00:54.07+05	\N	\N	Johnson Controls Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-022-04	High	CVE-2025-26386	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8250	118	Rockwell Automation CompactLogix 5370	\N	N	\N	\N	2026-02-23 10:00:54.072+05	2026-02-23 10:00:54.072+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-022-03	Medium	CVE-2025-11743	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8251	118	AutomationDirect CLICK Programmable Logic Controller	\N	N	\N	\N	2026-02-23 10:00:54.074+05	2026-02-23 10:00:54.074+05	\N	\N	AutomationDirect	https://www.cisa.gov/news-events/ics-advisories/icsa-26-022-02	Medium	CVE-2025-67652, CVE-2025-25051	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8252	118	Schneider Electric EcoStruxure Process Expert	\N	N	\N	\N	2026-02-23 10:00:54.077+05	2026-02-23 10:00:54.077+05	\N	\N	Schneider  Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-022-01	High	CVE-2025-13905	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8253	118	Rockwell Automation Verve Asset Manager	\N	N	\N	\N	2026-02-23 10:00:54.078+05	2026-02-23 10:00:54.078+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-020-03	High	CVE-2025-14376, CVE-2025-14377	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8254	118	Schneider Electric devices using CODESYS Runtime	\N	N	\N	\N	2026-02-23 10:00:54.08+05	2026-02-23 10:00:54.08+05	\N	\N	Schneider  Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-020-02	High	CVE-2022-4046, CVE-2023-28355, CVE-2022-47378, CVE-2022-47379, CVE-2022-47380, CVE-2022-47381, CVE-2022-47382, CVE-2022-47383, CVE-2022-47384, CVE-2022-47386, CVE-2022-47387, CVE-2022-47388, CVE-2022-47389, CVE-2022-47390, CVE-2022-47385, CVE-2022-47392, CVE-2022-47393, CVE-2022-47391, CVE-2023-37545, CVE-2023-37546, CVE-2023-37547, CVE-2023-37548, CVE-2023-37549, CVE-2023-37550, CVE-2023-37551, CVE-2023-37552, CVE-2023-37553, CVE-2023-37554, CVE-2023-37555, CVE-2023-37556, CVE-2023-37557, CVE-2023-37558, CVE-2023-37559, CVE-2023-3662, CVE-2023-3663, CVE-2023-3669, CVE-2023-3670	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8255	118	Schneider Electric EcoStruxure Foxboro DCS	\N	N	\N	\N	2026-02-23 10:00:54.081+05	2026-02-23 10:00:54.081+05	\N	\N	Schneider  Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-020-01	Medium	CVE-2018-12130	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8256	118	AVEVA Process Optimization	\N	N	\N	\N	2026-02-23 10:00:54.082+05	2026-02-23 10:00:54.082+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-01	Critical	CVE-2025-61937, CVE-2025-64691, CVE-2025-61943, CVE-2025-65118, CVE-2025-64729, CVE-2025-65117, CVE-2025-64769	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8257	118	Schneider Electric EcoStruxure Power Build Rapsody	\N	N	\N	\N	2026-02-23 10:00:54.084+05	2026-02-23 10:00:54.084+05	\N	\N	Schneider  Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-10	High	CVE-2025-13844, CVE-2025-13845	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8258	118	Siemens Industrial Edge Device Kit	\N	N	\N	\N	2026-02-23 10:00:54.085+05	2026-02-23 10:00:54.085+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-09	Critical	CVE-2025-40805	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8259	118	Siemens Industrial Edge Devices	\N	N	\N	\N	2026-02-23 10:00:54.087+05	2026-02-23 10:00:54.087+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-08	Critical	CVE-2025-40805	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8260	118	Siemens RUGGEDCOM APE1808 Devices	\N	N	\N	\N	2026-02-23 10:00:54.088+05	2026-02-23 10:00:54.088+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-07	High	CVE-2025-40891, CVE-2025-40892, CVE-2025-40893, CVE-2025-40898	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8261	118	Siemens SINEC Security Monitor	\N	N	\N	\N	2026-02-23 10:00:54.089+05	2026-02-23 10:00:54.089+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-06	Medium	CVE-2025-40830, CVE-2025-40831	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8262	118	Siemens RUGGEDCOM ROS	\N	N	\N	\N	2026-02-23 10:00:54.09+05	2026-02-23 10:00:54.09+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-05	Low	CVE-2025-40935	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8263	118	Siemens SIMATIC and SIPLUS products	\N	N	\N	\N	2026-02-23 10:00:54.092+05	2026-02-23 10:00:54.092+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-04	High	CVE-2025-40944	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8264	118	Siemens TeleControl Server Basic	\N	N	\N	\N	2026-02-23 10:00:54.093+05	2026-02-23 10:00:54.093+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-03	High	CVE-2025-40942	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8265	118	Festo Firmware	\N	N	\N	\N	2026-02-23 10:00:54.094+05	2026-02-23 10:00:54.094+05	\N	\N	Festo	https://www.cisa.gov/news-events/ics-advisories/icsa-26-015-02	Critical	CVE-2022-3270	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8266	118	YoLink Smart Hub	\N	N	\N	\N	2026-02-23 10:00:54.096+05	2026-02-23 10:00:54.096+05	\N	\N	YoSmart	https://www.cisa.gov/news-events/ics-advisories/icsa-26-013-03	Medium	CVE-2025-59449, CVE-2025-59452, CVE-2025-59448, CVE-2025-59451	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8267	118	Rockwell Automation FactoryTalk DataMosaix Private Cloud	\N	N	\N	\N	2026-02-23 10:00:54.097+05	2026-02-23 10:00:54.097+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-013-02	High	CVE-2025-12807	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8268	118	Rockwell Automation 432ES-IG3 Series A	\N	N	\N	\N	2026-02-23 10:00:54.098+05	2026-02-23 10:00:54.098+05	\N	\N	Rockwell Automation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-013-01	High	CVE-2025-9368	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8269	118	Hitachi Energy Asset Suite	\N	N	\N	\N	2026-02-23 10:00:54.099+05	2026-02-23 10:00:54.099+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-008-01	Critical	CVE-2025-10492	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8270	118	Columbia Weather Systems MicroServer	\N	N	\N	\N	2026-02-23 10:00:54.101+05	2026-02-23 10:00:54.101+05	\N	\N	Columbia Weather Systems	https://www.cisa.gov/news-events/ics-advisories/icsa-26-006-01	High	CVE-2025-61939, CVE-2025-64305, CVE-2025-66620	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8271	118	FortiOS and FortiSwitchManager	\N	N	\N	\N	2026-02-23 10:00:54.102+05	2026-02-23 10:00:54.102+05	\N	\N	Forti	https://fortiguard.fortinet.com/psirt/FG-IR-25-084	High	CVE-2025-25249	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8272	118	Forti OS	\N	N	\N	\N	2026-02-23 10:00:54.103+05	2026-02-23 10:00:54.103+05	\N	\N	Forti	https://www.fortiguard.com/psirt/FG-IR-19-283	Medium	CVE-2020-12812	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8315	122	chargemap.com	\N	N	\N	\N	2026-03-04 12:55:35.713+05	2026-03-04 12:55:35.713+05	\N	\N	Chargemap	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-05	Critical	CVE-2026-25851, CVE-2026-20792, CVE-2026-25711, CVE-2026-20791	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8316	122	XWEB 300D PRO	\N	N	\N	\N	2026-03-04 12:55:35.716+05	2026-03-04 12:55:35.716+05	\N	\N	Copeland	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-10	Critical	CVE-2026-25085, CVE-2026-21718, CVE-2026-24663, CVE-2026-21389, CVE-2026-25111,For more CVE's refer to the link	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8317	122	Vnet/IP Interface Package for CENTUM VP R6 (VP6C3300)	\N	N	\N	\N	2026-03-04 12:55:35.717+05	2026-03-04 12:55:35.717+05	\N	\N	Yokogawa	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-09	Medium	CVE-2025-1924, CVE-2025-48019, CVE-2025-48020, CVE-2025-48021, CVE-2025-48022, CVE-2025-48023	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8318	122	mobility46.se	\N	N	\N	\N	2026-03-04 12:55:35.718+05	2026-03-04 12:55:35.718+05	\N	\N	Mobility46	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-08	Critical	CVE-2026-27028, CVE-2026-26305, CVE-2026-27647, CVE-2026-22878	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8319	122	ev.energy	\N	N	\N	\N	2026-03-04 12:55:35.72+05	2026-03-04 12:55:35.72+05	\N	\N	EV Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-07	Critical	CVE-2026-27772, CVE-2026-24445, CVE-2026-26290, CVE-2026-25774	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8320	122	swtchenergy.com	\N	N	\N	\N	2026-03-04 12:55:35.721+05	2026-03-04 12:55:35.721+05	\N	\N	SWITCH EV	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-06	Critical	CVE-2026-27767, CVE-2026-25113, CVE-2026-25778, CVE-2026-27773	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8321	122	ev2go.io	\N	N	\N	\N	2026-03-04 12:55:35.722+05	2026-03-04 12:55:35.722+05	\N	\N	EV2GO	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-04	Critical	CVE-2026-24731, CVE-2026-25945, CVE-2026-20895, CVE-2026-22890	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8322	122	cloudcharge.se	\N	N	\N	\N	2026-03-04 12:55:35.725+05	2026-03-04 12:55:35.725+05	\N	\N	CloudCharge	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-03	Critical	CVE-2026-20781, CVE-2026-25114, CVE-2026-27652, CVE-2026-20733	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8323	122	Sarix Professional IMP 3 Series	\N	N	\N	\N	2026-03-04 12:55:35.726+05	2026-03-04 12:55:35.726+05	\N	\N	Pelco, Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-02	High	CVE-2026-1241	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8324	122	Frick Controls Quantum HD	\N	N	\N	\N	2026-03-04 12:55:35.727+05	2026-03-04 12:55:35.727+05	\N	\N	Johnson Controls, Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-057-01	Critical	CVE-2026-21654, CVE-2026-21656, CVE-2026-21657, CVE-2026-21658, CVE-2026-21659, CVE-2026-21660	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8325	122	EcoStruxure Building Operation Workstation	\N	N	\N	\N	2026-03-04 12:55:35.729+05	2026-03-04 12:55:35.729+05	\N	\N	Schneider Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-055-02	High	CVE-2026-1227, CVE-2026-1226	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8326	122	MasterSCADA BUK-TS	\N	N	\N	\N	2026-03-04 12:55:35.73+05	2026-03-04 12:55:35.73+05	\N	\N	InSAT	https://www.cisa.gov/news-events/ics-advisories/icsa-26-055-01	Critical	CVE-2026-21410, CVE-2026-22553	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8327	122	OdorEyes EcoSystem Pulse Bypass System with XL4 Controller	\N	N	\N	\N	2026-03-04 12:55:35.732+05	2026-03-04 12:55:35.732+05	\N	\N	Welker	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-04	High	CVE-2026-24790	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8328	122	Valmet DNA Engineering Web Tools	\N	N	\N	\N	2026-03-04 12:55:35.733+05	2026-03-04 12:55:35.733+05	\N	\N	Valmet	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-02	High	CVE-2025-15577	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8329	122	SmartServer IoT	\N	N	\N	\N	2026-03-04 12:55:35.734+05	2026-03-04 12:55:35.734+05	\N	\N	EnOcean Edge Inc	https://www.cisa.gov/news-events/ics-advisories/icsa-26-050-01	High	CVE-2026-20761, CVE-2026-22885	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8330	122	HDZ322DI	\N	N	\N	\N	2026-03-04 12:55:35.735+05	2026-03-04 12:55:35.735+05	\N	\N	Honeywell	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-04	Critical	CVE-2026-1670	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8331	122	Enervista UR Setup	\N	N	\N	\N	2026-03-04 12:55:35.737+05	2026-03-04 12:55:35.737+05	\N	\N	GE Vernova	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-03	High	CVE-2026-1762, CVE-2026-1763	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8332	122	ASDA-Soft	\N	N	\N	\N	2026-03-04 12:55:35.738+05	2026-03-04 12:55:35.738+05	\N	\N	Delta Electronics	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-02	High	CVE-2026-1361	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8333	122	Simcenter Femap	\N	N	\N	\N	2026-03-04 12:55:35.739+05	2026-03-04 12:55:35.739+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-048-01	High	CVE-2026-23715, CVE-2026-23716, CVE-2026-23717, CVE-2026-23718, CVE-2026-23719, CVE-2026-23720	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8334	122	Airleader Master	\N	N	\N	\N	2026-03-04 12:55:35.74+05	2026-03-04 12:55:35.74+05	\N	\N	Airleader GmbH	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-10	Critical	CVE-2026-1358	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8335	122	SuprOS	\N	N	\N	\N	2026-03-04 12:55:35.741+05	2026-03-04 12:55:35.741+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-09	High	CVE-2025-7740	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8336	122	NX	\N	N	\N	\N	2026-03-04 12:55:35.742+05	2026-03-04 12:55:35.742+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-08	High	CVE-2026-22923, CVE-2026-22924, CVE-2026-22925	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8337	122	Siveillance Video V2022 R3	\N	N	\N	\N	2026-03-04 12:55:35.743+05	2026-03-04 12:55:35.743+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-07	Medium	CVE-2025-0836	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8338	122	RUGGEDCOM RST2428P (6GK6242-6PA00)	\N	N	\N	\N	2026-03-04 12:55:35.744+05	2026-03-04 12:55:35.744+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-06	Critical	CVE-2022-48174, CVE-2023-7256, CVE-2023-39810, CVE-2023-42363, CVE-2023-42364, For more CVE's refer to the link	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8339	122	Solid Edge	\N	N	\N	\N	2026-03-04 12:55:35.745+05	2026-03-04 12:55:35.745+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-05	High	CVE-2025-40936	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8340	122	Desigo CC family V6	\N	N	\N	\N	2026-03-04 12:55:35.747+05	2026-03-04 12:55:35.747+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-04	High	CVE-2023-38545	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8341	122	COMOS V10.4	\N	N	\N	\N	2026-03-04 12:55:35.748+05	2026-03-04 12:55:35.748+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-03	Critical	CVE-2024-11053, CVE-2024-47875, CVE-2025-2783, CVE-2025-10148, CVE-2025-40800, CVE-2025-40801	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8342	122	Polarion V2404	\N	N	\N	\N	2026-03-04 12:55:35.749+05	2026-03-04 12:55:35.749+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-02	High	CVE-2025-40587	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8343	122	SINEC NMS	\N	N	\N	\N	2026-03-04 12:55:35.75+05	2026-03-04 12:55:35.75+05	\N	\N	Siemens	https://www.cisa.gov/news-events/ics-advisories/icsa-26-043-01	High	CVE-2026-25655, CVE-2026-25656	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8344	122	PI to CONNECT Agent	\N	N	\N	\N	2026-03-04 12:55:35.751+05	2026-03-04 12:55:35.751+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-04	Medium	CVE-2026-1495	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8345	122	PI Data Archive PI Server	\N	N	\N	\N	2026-03-04 12:55:35.753+05	2026-03-04 12:55:35.753+05	\N	\N	AVEVA	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-03	High	CVE-2026-1507	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8346	122	FAST/TOOLS	\N	N	\N	\N	2026-03-04 12:55:35.754+05	2026-03-04 12:55:35.754+05	\N	\N	Yokogawa	https://www.cisa.gov/news-events/ics-advisories/icsa-26-041-01	High	CVE-2025-66594, CVE-2025-66595, CVE-2025-66597, CVE-2025-66598, CVE-2025-66599, CVE-2025-66600, CVE-2025-66601, CVE-2025-66602, CVE-2025-66603, CVE-2025-66604, CVE-2025-66605, CVE-2025-66606, CVE-2025-66607, CVE-2025-66608	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8347	122	FOX61x	\N	N	\N	\N	2026-03-04 12:55:35.755+05	2026-03-04 12:55:35.755+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-06	Critical	CVE-2024-3596	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8348	122	XMC20	\N	N	\N	\N	2026-03-04 12:55:35.756+05	2026-03-04 12:55:35.756+05	\N	\N	Hitachi Energy	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-05	Critical	CVE-2024-3596	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8349	122	MELSEC iQ-R Series R08/16/32/120PCPU firmware	\N	N	\N	\N	2026-03-04 12:55:35.758+05	2026-03-04 12:55:35.758+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-02	Critical	CVE-2025-15080	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8350	122	VIGI Cx45 Series Models C345, C445	\N	N	\N	\N	2026-03-04 12:55:35.759+05	2026-03-04 12:55:35.759+05	\N	\N	TP-Link Systems Inc.	https://www.cisa.gov/news-events/ics-advisories/icsa-26-036-01	High	CVE-2026-0629	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8351	122	LAN 232 TRIO	\N	N	\N	\N	2026-03-04 12:55:35.76+05	2026-03-04 12:55:35.76+05	\N	\N	Synectix	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-04	Critical	CVE-2026-1633	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8352	122	MOMA Seismic Station	\N	N	\N	\N	2026-03-04 12:55:35.761+05	2026-03-04 12:55:35.761+05	\N	\N	RISS SRL	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-03	Critical	CVE-2026-1632	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8353	122	Light Engine Pro	\N	N	\N	\N	2026-03-04 12:55:35.763+05	2026-03-04 12:55:35.763+05	\N	\N	Avation	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-02	Critical	CVE-2026-1341	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8354	122	FREQSHIP-mini for Windows	\N	N	\N	\N	2026-03-04 12:55:35.764+05	2026-03-04 12:55:35.764+05	\N	\N	Mitsubishi Electric	https://www.cisa.gov/news-events/ics-advisories/icsa-26-034-01	High	CVE-2025-10314	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8355	122	SSL VPN	\N	N	\N	\N	2026-03-04 12:55:35.765+05	2026-03-04 12:55:35.765+05	\N	\N	Forti	https://fortiguard.fortinet.com/psirt/FG-IR-25-934#:~:text=An%20Exposure%20of%20Sensitive%20Information,%2D02%2D10:%20Initial%20publication	Medium	CVE-2025-68686	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
8356	122	Reccomended actions applicable	\N	\N	\N	\N	2026-03-04 12:55:35.766+05	2026-03-04 12:55:35.766+05	\N	\N	Poland Energy Sector Cyber Incident Highlights OT and ICS Security Gaps	https://www.cisa.gov/news-events/alerts/2026/02/10/poland-energy-sector-cyber-incident-highlights-ot-and-ics-security-gaps	NA	\N	\N	N	\N	\N	\N	N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
\.


--
-- Data for Name: sheet_responses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sheet_responses (id, team_sheet_id, original_entry_id, status, current_status, deployed_in_ke, vendor_contact_date, patching_est_release_date, implementation_date, estimated_completion_date, vendor_contacted, compensatory_controls_provided, compensatory_controls_details, estimated_time, comments, updated_by, created_at, updated_at, site) FROM stdin;
3912	462	8116	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.486+05	2026-02-02 16:43:43.242201+05	\N
3956	458	8076	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.862+05	2026-02-03 16:11:14.14684+05	\N
3957	458	8077	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.863+05	2026-02-03 16:11:14.149264+05	\N
3959	458	8079	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.866+05	2026-02-03 16:11:14.153011+05	\N
3960	458	8080	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.868+05	2026-02-03 16:11:14.154775+05	\N
3961	458	8081	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.869+05	2026-02-03 16:11:14.157255+05	\N
3962	458	8082	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.871+05	2026-02-03 16:11:14.159615+05	\N
3963	458	8083	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.872+05	2026-02-03 16:11:14.161941+05	\N
3964	458	8084	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.873+05	2026-02-03 16:11:14.164251+05	\N
3965	458	8085	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.875+05	2026-02-03 16:11:14.166491+05	\N
3967	458	8087	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.878+05	2026-02-03 16:11:14.171582+05	\N
3953	458	8073	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.854+05	2026-02-03 16:11:14.138542+05	\N
3954	458	8074	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.858+05	2026-02-03 16:11:14.141093+05	\N
3955	458	8075	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.86+05	2026-02-03 16:11:14.144148+05	\N
3913	462	8117	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.488+05	2026-02-02 16:43:43.245266+05	\N
3914	462	8118	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.489+05	2026-02-02 16:43:43.24768+05	\N
3915	462	8119	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.491+05	2026-02-02 16:43:43.250027+05	\N
3916	462	8120	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.493+05	2026-02-02 16:43:43.25236+05	\N
3917	462	8121	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.494+05	2026-02-02 16:43:43.25517+05	\N
3918	462	8122	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.496+05	2026-02-02 16:43:43.258023+05	\N
3919	462	8123	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.497+05	2026-02-02 16:43:43.260138+05	\N
3920	462	8124	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.499+05	2026-02-02 16:43:43.26229+05	\N
3921	462	8125	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.5+05	2026-02-02 16:43:43.265077+05	\N
3922	462	8126	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.502+05	2026-02-02 16:43:43.26759+05	\N
3923	462	8127	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.504+05	2026-02-02 16:43:43.271042+05	\N
3924	462	8128	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.505+05	2026-02-02 16:43:43.273785+05	\N
3925	462	8129	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.507+05	2026-02-02 16:43:43.276381+05	\N
3926	462	8130	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.509+05	2026-02-02 16:43:43.279226+05	\N
3927	462	8131	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.51+05	2026-02-02 16:43:43.281901+05	\N
3928	462	8132	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.512+05	2026-02-02 16:43:43.284485+05	\N
3929	462	8133	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.514+05	2026-02-02 16:43:43.286921+05	\N
3930	462	8134	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.515+05	2026-02-02 16:43:43.289132+05	\N
3931	462	8135	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.517+05	2026-02-02 16:43:43.291151+05	\N
3932	462	8136	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.519+05	2026-02-02 16:43:43.293321+05	\N
3933	462	8137	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.521+05	2026-02-02 16:43:43.295403+05	\N
3934	462	8138	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.524+05	2026-02-02 16:43:43.297436+05	\N
3935	462	8139	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.526+05	2026-02-02 16:43:43.299894+05	\N
3936	462	8140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.528+05	2026-02-02 16:43:43.30222+05	\N
3937	462	8141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.53+05	2026-02-02 16:43:43.304341+05	\N
3938	462	8142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.532+05	2026-02-02 16:43:43.306288+05	\N
3939	462	8143	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.534+05	2026-02-02 16:43:43.309166+05	\N
3940	462	8144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.536+05	2026-02-02 16:43:43.311784+05	\N
3941	462	8145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.538+05	2026-02-02 16:43:43.316+05	\N
3942	462	8146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.54+05	2026-02-02 16:43:43.319527+05	\N
3943	462	8147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.542+05	2026-02-02 16:43:43.32298+05	\N
3945	462	8149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.546+05	2026-02-02 16:43:43.330936+05	\N
3946	462	8150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.548+05	2026-02-02 16:43:43.334275+05	\N
3947	462	8151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.55+05	2026-02-02 16:43:43.337019+05	\N
3948	462	8152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.552+05	2026-02-02 16:43:43.339497+05	\N
3949	462	8153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.553+05	2026-02-02 16:43:43.341934+05	\N
3950	462	8154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.555+05	2026-02-02 16:43:43.344318+05	\N
3951	462	8155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.557+05	2026-02-02 16:43:43.346714+05	\N
3952	462	8156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.559+05	2026-02-02 16:43:43.348971+05	\N
3873	473	8158	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.872+05	2026-02-02 16:47:49.799339+05	N/A
3875	473	8160	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.877+05	2026-02-02 16:47:49.806102+05	N/A
3876	473	8161	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:22:36.879+05	2026-02-02 16:47:49.810411+05	\N
3878	473	8163	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.882+05	2026-02-02 16:47:49.82112+05	N/A
3879	473	8164	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.884+05	2026-02-02 16:47:49.823226+05	N/A
3882	473	8167	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.889+05	2026-02-02 16:47:49.829251+05	N/A
3883	473	8168	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.891+05	2026-02-02 16:47:49.831292+05	N/A
3884	473	8169	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.892+05	2026-02-02 16:47:49.833167+05	N/A
3886	473	8171	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.895+05	2026-02-02 16:47:49.837861+05	N/A
3887	473	8172	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.897+05	2026-02-02 16:47:49.840279+05	N/A
3888	473	8173	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.899+05	2026-02-02 16:47:49.842651+05	N/A
3889	473	8174	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.901+05	2026-02-02 16:47:49.844899+05	N/A
3891	473	8176	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.904+05	2026-02-02 16:47:49.848557+05	N/A
3892	473	8177	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.906+05	2026-02-02 16:47:49.850294+05	N/A
3893	473	8178	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.908+05	2026-02-02 16:47:49.851851+05	N/A
3894	473	8179	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.909+05	2026-02-02 16:47:49.853445+05	N/A
3896	473	8181	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.913+05	2026-02-02 16:47:49.856529+05	N/A
3898	473	8183	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.916+05	2026-02-02 16:47:49.860521+05	N/A
3899	473	8184	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.918+05	2026-02-02 16:47:49.86246+05	N/A
3901	473	8186	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.922+05	2026-02-02 16:47:49.86596+05	N/A
3902	473	8187	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.924+05	2026-02-02 16:47:49.867816+05	N/A
3903	473	8188	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.926+05	2026-02-02 16:47:49.870394+05	N/A
3904	473	8189	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.928+05	2026-02-02 16:47:49.873031+05	N/A
3906	473	8191	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.932+05	2026-02-02 16:47:49.877973+05	N/A
3907	473	8192	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.934+05	2026-02-02 16:47:49.880338+05	N/A
3908	473	8193	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.936+05	2026-02-02 16:47:49.883107+05	N/A
3909	473	8194	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.938+05	2026-02-02 16:47:49.886941+05	N/A
3872	473	8157	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.869+05	2026-02-02 16:47:49.796251+05	N/A
3877	473	8162	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.881+05	2026-02-02 16:47:49.81898+05	N/A
3971	458	8091	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.885+05	2026-02-03 16:11:14.182322+05	\N
3972	458	8092	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.886+05	2026-02-03 16:11:14.185466+05	\N
3973	458	8093	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.888+05	2026-02-03 16:11:14.18795+05	\N
3974	458	8094	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.889+05	2026-02-03 16:11:14.190848+05	\N
3975	458	8095	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.89+05	2026-02-03 16:11:14.193481+05	\N
3976	458	8096	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.892+05	2026-02-03 16:11:14.19609+05	\N
3977	458	8097	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.893+05	2026-02-03 16:11:14.198607+05	\N
3978	458	8098	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.894+05	2026-02-03 16:11:14.200904+05	\N
3979	458	8099	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.895+05	2026-02-03 16:11:14.20322+05	\N
3980	458	8100	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.897+05	2026-02-03 16:11:14.205627+05	\N
3981	458	8101	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.898+05	2026-02-03 16:11:14.20781+05	\N
3982	458	8102	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.9+05	2026-02-03 16:11:14.21015+05	\N
3983	458	8103	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.902+05	2026-02-03 16:11:14.212229+05	\N
3984	458	8104	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.905+05	2026-02-03 16:11:14.214156+05	\N
3985	458	8105	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.908+05	2026-02-03 16:11:14.216185+05	\N
3986	458	8106	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.911+05	2026-02-03 16:11:14.21817+05	\N
3987	458	8107	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.913+05	2026-02-03 16:11:14.222601+05	\N
3988	458	8108	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.915+05	2026-02-03 16:11:14.224735+05	\N
3989	458	8109	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.917+05	2026-02-03 16:11:14.22697+05	\N
3990	458	8110	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.919+05	2026-02-03 16:11:14.228931+05	\N
3991	458	8111	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.922+05	2026-02-03 16:11:14.231337+05	\N
3992	458	8112	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.924+05	2026-02-03 16:11:14.233453+05	\N
3993	458	8113	New	\N	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.926+05	2026-02-03 16:11:14.235716+05	\N
3994	458	8114	New	\N	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.929+05	2026-02-03 16:11:14.238709+05	\N
4037	480	8157	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.841+05	2026-02-03 16:07:12.041911+05	N/A
3968	458	8088	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.88+05	2026-02-03 16:11:14.174194+05	\N
3996	469	8116	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.875+05	2026-02-03 16:07:57.064715+05	\N
3997	469	8117	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.877+05	2026-02-03 16:07:57.068402+05	\N
3998	469	8118	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.879+05	2026-02-03 16:07:57.071629+05	\N
3999	469	8119	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.881+05	2026-02-03 16:07:57.075008+05	\N
4000	469	8120	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.883+05	2026-02-03 16:07:57.078141+05	\N
4001	469	8121	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.884+05	2026-02-03 16:07:57.080832+05	\N
4002	469	8122	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.886+05	2026-02-03 16:07:57.083872+05	\N
4003	469	8123	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.887+05	2026-02-03 16:07:57.086748+05	\N
4004	469	8124	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.889+05	2026-02-03 16:07:57.089192+05	\N
4005	469	8125	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.89+05	2026-02-03 16:07:57.091707+05	\N
4006	469	8126	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.892+05	2026-02-03 16:07:57.094351+05	\N
4007	469	8127	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.893+05	2026-02-03 16:07:57.097469+05	\N
4008	469	8128	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.895+05	2026-02-03 16:07:57.101539+05	\N
4009	469	8129	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.896+05	2026-02-03 16:07:57.105148+05	\N
4010	469	8130	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.898+05	2026-02-03 16:07:57.108023+05	\N
4011	469	8131	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.9+05	2026-02-03 16:07:57.111094+05	\N
4012	469	8132	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.902+05	2026-02-03 16:07:57.113852+05	\N
4013	469	8133	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.903+05	2026-02-03 16:07:57.119575+05	\N
4014	469	8134	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.905+05	2026-02-03 16:07:57.122792+05	\N
4015	469	8135	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.907+05	2026-02-03 16:07:57.126485+05	\N
4016	469	8136	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.908+05	2026-02-03 16:07:57.130317+05	\N
4017	469	8137	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.911+05	2026-02-03 16:07:57.133901+05	\N
4018	469	8138	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.913+05	2026-02-03 16:07:57.137672+05	\N
4019	469	8139	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.916+05	2026-02-03 16:07:57.139831+05	\N
4020	469	8140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.918+05	2026-02-03 16:07:57.146263+05	\N
4021	469	8141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.92+05	2026-02-03 16:07:57.149562+05	\N
4022	469	8142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.922+05	2026-02-03 16:07:57.153831+05	\N
4023	469	8143	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.925+05	2026-02-03 16:07:57.156792+05	\N
4024	469	8144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.927+05	2026-02-03 16:07:57.159832+05	\N
4025	469	8145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.929+05	2026-02-03 16:07:57.162833+05	\N
4026	469	8146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.931+05	2026-02-03 16:07:57.165731+05	\N
4027	469	8147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.933+05	2026-02-03 16:07:57.170312+05	\N
4028	469	8148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.936+05	2026-02-03 16:07:57.174367+05	\N
4029	469	8149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.938+05	2026-02-03 16:07:57.178133+05	\N
4030	469	8150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.941+05	2026-02-03 16:07:57.181285+05	\N
4031	469	8151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.943+05	2026-02-03 16:07:57.184762+05	\N
4032	469	8152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.946+05	2026-02-03 16:07:57.188219+05	\N
4033	469	8153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.949+05	2026-02-03 16:07:57.191115+05	\N
4034	469	8154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.951+05	2026-02-03 16:07:57.193875+05	\N
4035	469	8155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.954+05	2026-02-03 16:07:57.196559+05	\N
4036	469	8156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.956+05	2026-02-03 16:07:57.199554+05	\N
3958	458	8078	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.865+05	2026-02-03 16:11:14.151171+05	\N
4039	480	8159	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.845+05	2026-02-03 16:07:12.048321+05	N/A
4040	480	8160	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.846+05	2026-02-03 16:07:12.051228+05	N/A
4041	480	8161	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.848+05	2026-02-03 16:07:12.054081+05	N/A
4042	480	8162	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.85+05	2026-02-03 16:07:12.056519+05	N/A
4043	480	8163	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.851+05	2026-02-03 16:07:12.059118+05	N/A
4044	480	8164	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.853+05	2026-02-03 16:07:12.061894+05	N/A
4045	480	8165	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.854+05	2026-02-03 16:07:12.064181+05	N/A
4046	480	8166	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.856+05	2026-02-03 16:07:12.066582+05	N/A
4047	480	8167	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.858+05	2026-02-03 16:07:12.069893+05	N/A
4048	480	8168	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.859+05	2026-02-03 16:07:12.073104+05	N/A
4049	480	8169	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.861+05	2026-02-03 16:07:12.076109+05	N/A
4050	480	8170	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.863+05	2026-02-03 16:07:12.079205+05	N/A
3995	469	8115	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:45:53.873+05	2026-02-03 16:07:57.061705+05	\N
3969	458	8089	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.882+05	2026-02-03 16:11:14.176897+05	\N
4038	480	8158	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.843+05	2026-02-03 16:07:12.045208+05	N/A
3970	458	8090	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.884+05	2026-02-03 16:11:14.179381+05	\N
3944	462	8148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-01-26 12:33:42.544+05	2026-02-02 16:43:43.327127+05	\N
4052	480	8172	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.866+05	2026-02-03 16:07:12.086746+05	N/A
4053	480	8173	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.867+05	2026-02-03 16:07:12.089603+05	N/A
4054	480	8174	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.869+05	2026-02-03 16:07:12.092403+05	N/A
4055	480	8175	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.87+05	2026-02-03 16:07:12.095234+05	N/A
4056	480	8176	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.872+05	2026-02-03 16:07:12.098032+05	N/A
4057	480	8177	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.874+05	2026-02-03 16:07:12.100669+05	N/A
4058	480	8178	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.875+05	2026-02-03 16:07:12.103389+05	N/A
4059	480	8179	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.877+05	2026-02-03 16:07:12.105886+05	N/A
4060	480	8180	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.879+05	2026-02-03 16:07:12.108276+05	N/A
4061	480	8181	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.88+05	2026-02-03 16:07:12.110804+05	N/A
4062	480	8182	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.882+05	2026-02-03 16:07:12.113326+05	N/A
4063	480	8183	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.884+05	2026-02-03 16:07:12.115763+05	N/A
4064	480	8184	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.886+05	2026-02-03 16:07:12.118201+05	N/A
4065	480	8185	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.888+05	2026-02-03 16:07:12.120452+05	N/A
4066	480	8186	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.89+05	2026-02-03 16:07:12.123403+05	N/A
4067	480	8187	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.892+05	2026-02-03 16:07:12.126237+05	N/A
4068	480	8188	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.894+05	2026-02-03 16:07:12.129143+05	N/A
4069	480	8189	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.895+05	2026-02-03 16:07:12.13178+05	N/A
4070	480	8190	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.897+05	2026-02-03 16:07:12.134316+05	N/A
4071	480	8191	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.899+05	2026-02-03 16:07:12.137171+05	N/A
4072	480	8192	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.901+05	2026-02-03 16:07:12.139971+05	N/A
4073	480	8193	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.903+05	2026-02-03 16:07:12.142552+05	N/A
4074	480	8194	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.905+05	2026-02-03 16:07:12.145312+05	N/A
4075	480	8195	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.908+05	2026-02-03 16:07:12.14786+05	N/A
3911	462	8115	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:33:42.483+05	2026-02-02 16:43:43.238892+05	N/A
4076	451	8073	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.341+05	2026-02-02 16:45:42.451306+05	\N
4077	451	8074	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.343+05	2026-02-02 16:45:42.454538+05	\N
4078	451	8075	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.345+05	2026-02-02 16:45:42.457886+05	\N
4079	451	8076	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.347+05	2026-02-02 16:45:42.461159+05	\N
4080	451	8077	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.349+05	2026-02-02 16:45:42.464277+05	\N
4081	451	8078	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.351+05	2026-02-02 16:45:42.467278+05	\N
4082	451	8079	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.352+05	2026-02-02 16:45:42.470399+05	\N
4083	451	8080	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.354+05	2026-02-02 16:45:42.473274+05	\N
4084	451	8081	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.355+05	2026-02-02 16:45:42.475915+05	\N
4085	451	8082	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.357+05	2026-02-02 16:45:42.478397+05	\N
4086	451	8083	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.358+05	2026-02-02 16:45:42.481047+05	\N
4087	451	8084	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.36+05	2026-02-02 16:45:42.483646+05	\N
4088	451	8085	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.362+05	2026-02-02 16:45:42.487895+05	\N
4089	451	8086	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.364+05	2026-02-02 16:45:42.491471+05	\N
4090	451	8087	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.365+05	2026-02-02 16:45:42.494818+05	\N
4091	451	8088	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.367+05	2026-02-02 16:45:42.497818+05	\N
4092	451	8089	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.369+05	2026-02-02 16:45:42.500927+05	\N
4093	451	8090	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.371+05	2026-02-02 16:45:42.504197+05	\N
4094	451	8091	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.373+05	2026-02-02 16:45:42.507315+05	\N
4095	451	8092	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.374+05	2026-02-02 16:45:42.510257+05	\N
4096	451	8093	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.376+05	2026-02-02 16:45:42.513557+05	\N
4097	451	8094	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.378+05	2026-02-02 16:45:42.516534+05	\N
4098	451	8095	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.38+05	2026-02-02 16:45:42.519254+05	\N
4099	451	8096	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.382+05	2026-02-02 16:45:42.521761+05	\N
4100	451	8097	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.384+05	2026-02-02 16:45:42.52421+05	\N
4101	451	8098	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.386+05	2026-02-02 16:45:42.526516+05	\N
4102	451	8099	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.388+05	2026-02-02 16:45:42.529178+05	\N
4103	451	8100	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.39+05	2026-02-02 16:45:42.531598+05	\N
4104	451	8101	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.391+05	2026-02-02 16:45:42.534381+05	\N
4105	451	8102	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.393+05	2026-02-02 16:45:42.536928+05	\N
4106	451	8103	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.395+05	2026-02-02 16:45:42.539279+05	\N
4107	451	8104	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.397+05	2026-02-02 16:45:42.541928+05	\N
4108	451	8105	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.399+05	2026-02-02 16:45:42.544689+05	\N
4109	451	8106	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.401+05	2026-02-02 16:45:42.547599+05	\N
4110	451	8107	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.403+05	2026-02-02 16:45:42.550393+05	\N
4111	451	8108	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.405+05	2026-02-02 16:45:42.552748+05	\N
4112	451	8109	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.407+05	2026-02-02 16:45:42.555648+05	\N
4113	451	8110	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.409+05	2026-02-02 16:45:42.557867+05	\N
4114	451	8111	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.41+05	2026-02-02 16:45:42.559666+05	\N
4115	451	8112	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-02 16:43:51.412+05	2026-02-02 16:45:42.563366+05	\N
4116	451	8113	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-02-02 16:43:51.414+05	2026-02-02 16:45:42.565327+05	N/A
4117	451	8114	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-02-02 16:43:51.416+05	2026-02-02 16:45:42.567381+05	N/A
3874	473	8159	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.875+05	2026-02-02 16:47:49.8024+05	N/A
3880	473	8165	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.886+05	2026-02-02 16:47:49.825187+05	N/A
3881	473	8166	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.887+05	2026-02-02 16:47:49.827332+05	N/A
3885	473	8170	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.894+05	2026-02-02 16:47:49.834959+05	N/A
3890	473	8175	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.902+05	2026-02-02 16:47:49.84675+05	N/A
3895	473	8180	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.911+05	2026-02-02 16:47:49.855073+05	N/A
3897	473	8182	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.915+05	2026-02-02 16:47:49.858629+05	N/A
3900	473	8185	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.92+05	2026-02-02 16:47:49.864306+05	N/A
3905	473	8190	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.93+05	2026-02-02 16:47:49.875554+05	N/A
3910	473	8195	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-01-26 12:22:36.939+05	2026-02-02 16:47:49.890808+05	N/A
4051	480	8171	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	54	2026-01-26 16:46:33.864+05	2026-02-03 16:07:12.083358+05	N/A
3966	458	8086	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-01-26 16:44:17.877+05	2026-02-03 16:11:14.169006+05	\N
4120	477	8159	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.154+05	2026-02-06 12:27:48.013183+05	N/A
4122	477	8161	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.159+05	2026-02-06 12:27:48.019068+05	N/A
4148	477	8187	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.217+05	2026-02-06 12:27:48.08488+05	N/A
4149	477	8188	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.219+05	2026-02-06 12:27:48.086975+05	N/A
4150	477	8189	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.221+05	2026-02-06 12:27:48.089175+05	N/A
4151	477	8190	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.224+05	2026-02-06 12:27:48.091315+05	N/A
4152	477	8191	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.226+05	2026-02-06 12:27:48.093456+05	N/A
4153	477	8192	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.228+05	2026-02-06 12:27:48.095824+05	N/A
4154	477	8193	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.229+05	2026-02-06 12:27:48.098248+05	N/A
4155	477	8194	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.231+05	2026-02-06 12:27:48.10087+05	N/A
4156	477	8195	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.233+05	2026-02-06 12:27:48.103446+05	N/A
4185	466	8143	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.748+05	2026-02-06 12:28:24.636594+05	\N
4158	466	8116	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.694+05	2026-02-06 12:28:24.570309+05	\N
4159	466	8117	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.696+05	2026-02-06 12:28:24.572908+05	\N
4160	466	8118	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.698+05	2026-02-06 12:28:24.57535+05	\N
4161	466	8119	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.7+05	2026-02-06 12:28:24.577882+05	\N
4162	466	8120	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.702+05	2026-02-06 12:28:24.580506+05	\N
4163	466	8121	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.704+05	2026-02-06 12:28:24.582998+05	\N
4164	466	8122	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.706+05	2026-02-06 12:28:24.585551+05	\N
4165	466	8123	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.708+05	2026-02-06 12:28:24.588082+05	\N
4166	466	8124	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.711+05	2026-02-06 12:28:24.590199+05	\N
4157	466	8115	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.692+05	2026-02-06 12:28:24.566362+05	\N
4119	477	8158	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.152+05	2026-02-06 12:27:48.010049+05	N/A
4121	477	8160	New	Completed	Unknown	\N	\N	\N	\N	N	Y	\N	\N	\N	55	2026-02-04 09:28:08.157+05	2026-02-06 12:27:48.016758+05	\N
4123	477	8162	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.162+05	2026-02-06 12:27:48.021456+05	N/A
4124	477	8163	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.165+05	2026-02-06 12:27:48.023962+05	N/A
4125	477	8164	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.167+05	2026-02-06 12:27:48.026475+05	N/A
4126	477	8165	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.169+05	2026-02-06 12:27:48.029318+05	N/A
4127	477	8166	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.171+05	2026-02-06 12:27:48.032829+05	N/A
4128	477	8167	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.173+05	2026-02-06 12:27:48.036186+05	N/A
4129	477	8168	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.176+05	2026-02-06 12:27:48.039371+05	N/A
4130	477	8169	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.178+05	2026-02-06 12:27:48.042062+05	N/A
4131	477	8170	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.179+05	2026-02-06 12:27:48.044473+05	N/A
4132	477	8171	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.183+05	2026-02-06 12:27:48.047489+05	N/A
4133	477	8172	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.185+05	2026-02-06 12:27:48.050364+05	N/A
4134	477	8173	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.187+05	2026-02-06 12:27:48.052524+05	N/A
4135	477	8174	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.189+05	2026-02-06 12:27:48.05479+05	N/A
4136	477	8175	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.191+05	2026-02-06 12:27:48.057179+05	N/A
4137	477	8176	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.194+05	2026-02-06 12:27:48.059515+05	N/A
4138	477	8177	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.196+05	2026-02-06 12:27:48.061722+05	N/A
4139	477	8178	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.198+05	2026-02-06 12:27:48.065702+05	N/A
4140	477	8179	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.201+05	2026-02-06 12:27:48.06819+05	N/A
4141	477	8180	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.203+05	2026-02-06 12:27:48.070312+05	N/A
4142	477	8181	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.205+05	2026-02-06 12:27:48.072493+05	N/A
4143	477	8182	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.207+05	2026-02-06 12:27:48.074493+05	N/A
4144	477	8183	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.209+05	2026-02-06 12:27:48.076771+05	N/A
4145	477	8184	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.211+05	2026-02-06 12:27:48.078751+05	N/A
4146	477	8185	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.213+05	2026-02-06 12:27:48.080699+05	N/A
4147	477	8186	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.215+05	2026-02-06 12:27:48.082809+05	N/A
4167	466	8125	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.713+05	2026-02-06 12:28:24.592751+05	\N
4168	466	8126	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.715+05	2026-02-06 12:28:24.595286+05	\N
4169	466	8127	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.717+05	2026-02-06 12:28:24.597857+05	\N
4170	466	8128	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.719+05	2026-02-06 12:28:24.60029+05	\N
4171	466	8129	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.721+05	2026-02-06 12:28:24.602623+05	\N
4172	466	8130	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.723+05	2026-02-06 12:28:24.605323+05	\N
4173	466	8131	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.727+05	2026-02-06 12:28:24.607872+05	\N
4174	466	8132	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.729+05	2026-02-06 12:28:24.610437+05	\N
4175	466	8133	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.731+05	2026-02-06 12:28:24.613732+05	\N
4176	466	8134	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.733+05	2026-02-06 12:28:24.616121+05	\N
4177	466	8135	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.734+05	2026-02-06 12:28:24.618723+05	\N
4178	466	8136	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.736+05	2026-02-06 12:28:24.621469+05	\N
4179	466	8137	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.738+05	2026-02-06 12:28:24.623812+05	\N
4180	466	8138	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.739+05	2026-02-06 12:28:24.625828+05	\N
4181	466	8139	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.741+05	2026-02-06 12:28:24.628112+05	\N
4182	466	8140	New	Completed	Y	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.743+05	2026-02-06 12:28:24.63024+05	BQ1
4183	466	8141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.744+05	2026-02-06 12:28:24.632447+05	\N
4186	466	8144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.75+05	2026-02-06 12:28:24.638786+05	\N
4187	466	8145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.752+05	2026-02-06 12:28:24.641251+05	\N
4188	466	8146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.753+05	2026-02-06 12:28:24.643411+05	\N
4189	466	8147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.756+05	2026-02-06 12:28:24.645749+05	\N
4190	466	8148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.758+05	2026-02-06 12:28:24.647966+05	\N
4191	466	8149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.76+05	2026-02-06 12:28:24.650078+05	\N
4192	466	8150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.762+05	2026-02-06 12:28:24.652769+05	\N
4193	466	8151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.764+05	2026-02-06 12:28:24.655095+05	\N
4194	466	8152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.766+05	2026-02-06 12:28:24.657271+05	\N
4118	477	8157	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	55	2026-02-04 09:28:08.148+05	2026-02-06 12:27:48.00579+05	N/A
4184	466	8142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.746+05	2026-02-06 12:28:24.634614+05	\N
4196	466	8154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.771+05	2026-02-06 12:28:24.662128+05	\N
4197	466	8155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.774+05	2026-02-06 12:28:24.664382+05	\N
4198	466	8156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.776+05	2026-02-06 12:28:24.666704+05	\N
4225	455	8099	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.608+05	2026-02-06 12:33:09.829905+05	\N
4245	478	8161	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.96+05	2026-02-04 15:50:13.321602+05	N/A
4246	478	8162	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.961+05	2026-02-04 15:50:13.323396+05	N/A
4247	478	8163	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.962+05	2026-02-04 15:50:13.325068+05	N/A
4248	478	8164	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.963+05	2026-02-04 15:50:13.326989+05	N/A
4249	478	8165	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.965+05	2026-02-04 15:50:13.328838+05	N/A
4250	478	8166	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.966+05	2026-02-04 15:50:13.330955+05	N/A
4251	478	8167	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.967+05	2026-02-04 15:50:13.333493+05	N/A
4252	478	8168	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.968+05	2026-02-04 15:50:13.33555+05	N/A
4277	478	8193	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:42.016+05	2026-02-04 15:50:13.391297+05	N/A
4195	466	8153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 09:44:47.769+05	2026-02-06 12:28:24.659525+05	\N
4241	478	8157	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.954+05	2026-02-04 15:50:13.313077+05	N/A
4256	478	8172	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.974+05	2026-02-04 15:50:13.344522+05	N/A
4257	478	8173	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.975+05	2026-02-04 15:50:13.346995+05	N/A
4258	478	8174	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.977+05	2026-02-04 15:50:13.349766+05	N/A
4259	478	8175	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.979+05	2026-02-04 15:50:13.352177+05	N/A
4260	478	8176	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.981+05	2026-02-04 15:50:13.354775+05	N/A
4261	478	8177	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.984+05	2026-02-04 15:50:13.357494+05	N/A
4262	478	8178	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.986+05	2026-02-04 15:50:13.360103+05	N/A
4263	478	8179	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.989+05	2026-02-04 15:50:13.362405+05	N/A
4264	478	8180	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.991+05	2026-02-04 15:50:13.364954+05	N/A
4265	478	8181	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.993+05	2026-02-04 15:50:13.367236+05	N/A
4266	478	8182	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.995+05	2026-02-04 15:50:13.369212+05	N/A
4267	478	8183	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.997+05	2026-02-04 15:50:13.37123+05	N/A
4268	478	8184	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.999+05	2026-02-04 15:50:13.373265+05	N/A
4269	478	8185	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:42.001+05	2026-02-04 15:50:13.375017+05	N/A
4270	478	8186	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:42.003+05	2026-02-04 15:50:13.376867+05	N/A
4271	478	8187	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:42.005+05	2026-02-04 15:50:13.378505+05	N/A
4272	478	8188	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:42.007+05	2026-02-04 15:50:13.381399+05	N/A
4273	478	8189	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:42.008+05	2026-02-04 15:50:13.383386+05	N/A
4242	478	8158	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.956+05	2026-02-04 15:50:13.31535+05	N/A
4243	478	8159	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.957+05	2026-02-04 15:50:13.317751+05	N/A
4276	478	8192	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:42.014+05	2026-02-04 15:50:13.389347+05	N/A
4253	478	8169	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.97+05	2026-02-04 15:50:13.33745+05	N/A
4254	478	8170	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.971+05	2026-02-04 15:50:13.339406+05	N/A
4255	478	8171	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.972+05	2026-02-04 15:50:13.342062+05	N/A
4274	478	8190	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:42.01+05	2026-02-04 15:50:13.385338+05	N/A
4275	478	8191	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:42.012+05	2026-02-04 15:50:13.387457+05	N/A
4244	478	8160	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:14:41.958+05	2026-02-04 15:50:13.319863+05	N/A
4199	455	8073	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.568+05	2026-02-06 12:33:09.745344+05	\N
4226	455	8100	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.609+05	2026-02-06 12:33:09.832613+05	\N
4224	455	8098	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.606+05	2026-02-06 12:33:09.827436+05	\N
4200	455	8074	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.57+05	2026-02-06 12:33:09.748931+05	\N
4201	455	8075	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.572+05	2026-02-06 12:33:09.752941+05	\N
4202	455	8076	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.574+05	2026-02-06 12:33:09.756534+05	\N
4203	455	8077	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.576+05	2026-02-06 12:33:09.759873+05	\N
4204	455	8078	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.577+05	2026-02-06 12:33:09.762572+05	\N
4205	455	8079	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.578+05	2026-02-06 12:33:09.76567+05	\N
4206	455	8080	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.58+05	2026-02-06 12:33:09.768389+05	\N
4207	455	8081	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.581+05	2026-02-06 12:33:09.77133+05	\N
4208	455	8082	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.582+05	2026-02-06 12:33:09.77448+05	\N
4209	455	8083	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.583+05	2026-02-06 12:33:09.777988+05	\N
4210	455	8084	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.585+05	2026-02-06 12:33:09.782375+05	\N
4211	455	8085	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.587+05	2026-02-06 12:33:09.785271+05	\N
4212	455	8086	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.588+05	2026-02-06 12:33:09.788529+05	\N
4213	455	8087	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.589+05	2026-02-06 12:33:09.791695+05	\N
4214	455	8088	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.591+05	2026-02-06 12:33:09.794927+05	\N
4216	455	8090	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.593+05	2026-02-06 12:33:09.802868+05	\N
4217	455	8091	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.594+05	2026-02-06 12:33:09.806397+05	\N
4218	455	8092	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.596+05	2026-02-06 12:33:09.810053+05	\N
4219	455	8093	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.597+05	2026-02-06 12:33:09.813344+05	\N
4220	455	8094	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.599+05	2026-02-06 12:33:09.81622+05	\N
4221	455	8095	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.6+05	2026-02-06 12:33:09.819579+05	\N
4222	455	8096	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.603+05	2026-02-06 12:33:09.822403+05	\N
4223	455	8097	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.605+05	2026-02-06 12:33:09.82498+05	\N
4227	455	8101	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.611+05	2026-02-06 12:33:09.835342+05	\N
4228	455	8102	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.613+05	2026-02-06 12:33:09.839254+05	\N
4229	455	8103	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.614+05	2026-02-06 12:33:09.841842+05	\N
4230	455	8104	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.616+05	2026-02-06 12:33:09.844246+05	\N
4231	455	8105	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.617+05	2026-02-06 12:33:09.846366+05	\N
4232	455	8106	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.619+05	2026-02-06 12:33:09.848731+05	\N
4233	455	8107	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.62+05	2026-02-06 12:33:09.852254+05	\N
4234	455	8108	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.622+05	2026-02-06 12:33:09.855574+05	\N
4235	455	8109	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.624+05	2026-02-06 12:33:09.859349+05	\N
4236	455	8110	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.625+05	2026-02-06 12:33:09.862529+05	\N
4237	455	8111	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.627+05	2026-02-06 12:33:09.865518+05	\N
4238	455	8112	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.629+05	2026-02-06 12:33:09.868811+05	\N
4239	455	8113	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.631+05	2026-02-06 12:33:09.871872+05	\N
4240	455	8114	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.632+05	2026-02-06 12:33:09.874902+05	\N
4309	467	8144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.595+05	2026-02-04 15:50:23.803863+05	\N
4310	467	8145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.597+05	2026-02-04 15:50:23.80602+05	\N
4311	467	8146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.6+05	2026-02-04 15:50:23.808181+05	\N
4312	467	8147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.602+05	2026-02-04 15:50:23.810082+05	\N
4316	467	8151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.61+05	2026-02-04 15:50:23.817917+05	\N
4317	467	8152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.612+05	2026-02-04 15:50:23.819779+05	\N
4318	467	8153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.613+05	2026-02-04 15:50:23.821547+05	\N
4319	467	8154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.615+05	2026-02-04 15:50:23.823392+05	\N
4281	467	8116	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.546+05	2026-02-04 15:50:23.75284+05	\N
4282	467	8117	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.548+05	2026-02-04 15:50:23.755521+05	\N
4288	467	8123	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.56+05	2026-02-04 15:50:23.767712+05	\N
4289	467	8124	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.562+05	2026-02-04 15:50:23.769333+05	\N
4290	467	8125	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.564+05	2026-02-04 15:50:23.771144+05	\N
4291	467	8126	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.565+05	2026-02-04 15:50:23.772954+05	\N
4292	467	8127	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.567+05	2026-02-04 15:50:23.77465+05	\N
4293	467	8128	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.568+05	2026-02-04 15:50:23.776153+05	\N
4294	467	8129	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.57+05	2026-02-04 15:50:23.777732+05	\N
4295	467	8130	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.571+05	2026-02-04 15:50:23.779392+05	\N
4296	467	8131	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.573+05	2026-02-04 15:50:23.781178+05	\N
4297	467	8132	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.574+05	2026-02-04 15:50:23.782651+05	\N
4298	467	8133	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.576+05	2026-02-04 15:50:23.784163+05	\N
4299	467	8134	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.578+05	2026-02-04 15:50:23.785652+05	\N
4300	467	8135	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.58+05	2026-02-04 15:50:23.787247+05	\N
4301	467	8136	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.582+05	2026-02-04 15:50:23.788829+05	\N
4302	467	8137	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.583+05	2026-02-04 15:50:23.790426+05	\N
4303	467	8138	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.585+05	2026-02-04 15:50:23.792343+05	\N
4304	467	8139	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.587+05	2026-02-04 15:50:23.794252+05	\N
4305	467	8140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.589+05	2026-02-04 15:50:23.796425+05	\N
4306	467	8141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.591+05	2026-02-04 15:50:23.798238+05	\N
4307	467	8142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.592+05	2026-02-04 15:50:23.800014+05	\N
4308	467	8143	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.594+05	2026-02-04 15:50:23.801831+05	\N
4313	467	8148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.604+05	2026-02-04 15:50:23.812048+05	\N
4314	467	8149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.606+05	2026-02-04 15:50:23.813839+05	\N
4315	467	8150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.608+05	2026-02-04 15:50:23.815893+05	\N
4320	467	8155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.617+05	2026-02-04 15:50:23.825043+05	\N
4321	467	8156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.618+05	2026-02-04 15:50:23.826837+05	\N
4322	456	8073	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.455+05	2026-02-04 15:50:30.122762+05	\N
4323	456	8074	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.458+05	2026-02-04 15:50:30.124834+05	\N
4324	456	8075	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.461+05	2026-02-04 15:50:30.127121+05	\N
4325	456	8076	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.463+05	2026-02-04 15:50:30.129318+05	\N
4326	456	8077	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.465+05	2026-02-04 15:50:30.131257+05	\N
4327	456	8078	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.468+05	2026-02-04 15:50:30.133142+05	\N
4328	456	8079	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.474+05	2026-02-04 15:50:30.135217+05	\N
4329	456	8080	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.479+05	2026-02-04 15:50:30.137037+05	\N
4330	456	8081	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.481+05	2026-02-04 15:50:30.138942+05	\N
4331	456	8082	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.484+05	2026-02-04 15:50:30.141046+05	\N
4332	456	8083	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.488+05	2026-02-04 15:50:30.143061+05	\N
4333	456	8084	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.49+05	2026-02-04 15:50:30.145588+05	\N
4334	456	8085	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.494+05	2026-02-04 15:50:30.148298+05	\N
4335	456	8086	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.496+05	2026-02-04 15:50:30.150838+05	\N
4336	456	8087	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.498+05	2026-02-04 15:50:30.153308+05	\N
4337	456	8088	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.501+05	2026-02-04 15:50:30.155459+05	\N
4338	456	8089	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.507+05	2026-02-04 15:50:30.157546+05	\N
4339	456	8090	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.512+05	2026-02-04 15:50:30.15976+05	\N
4340	456	8091	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.515+05	2026-02-04 15:50:30.161772+05	\N
4341	456	8092	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.517+05	2026-02-04 15:50:30.164126+05	\N
4342	456	8093	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.52+05	2026-02-04 15:50:30.166268+05	\N
4343	456	8094	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.524+05	2026-02-04 15:50:30.168605+05	\N
4344	456	8095	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.527+05	2026-02-04 15:50:30.170859+05	\N
4345	456	8096	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.529+05	2026-02-04 15:50:30.172809+05	\N
4346	456	8097	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.532+05	2026-02-04 15:50:30.174975+05	\N
4347	456	8098	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.539+05	2026-02-04 15:50:30.17735+05	\N
4348	456	8099	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.541+05	2026-02-04 15:50:30.1794+05	\N
4349	456	8100	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.542+05	2026-02-04 15:50:30.181165+05	\N
4350	456	8101	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.545+05	2026-02-04 15:50:30.183261+05	\N
4351	456	8102	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.547+05	2026-02-04 15:50:30.184954+05	\N
4352	456	8103	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.552+05	2026-02-04 15:50:30.186549+05	\N
4353	456	8104	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.556+05	2026-02-04 15:50:30.188409+05	\N
4354	456	8105	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.559+05	2026-02-04 15:50:30.190249+05	\N
4355	456	8106	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.56+05	2026-02-04 15:50:30.191794+05	\N
4283	467	8118	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.55+05	2026-02-04 15:50:23.757543+05	\N
4284	467	8119	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.552+05	2026-02-04 15:50:23.759697+05	\N
4278	478	8194	New	In Progress	Unknown	2026-01-11	\N	\N	\N	Y	N	\N	\N	\N	56	2026-02-04 15:14:42.018+05	2026-02-04 15:50:13.393307+05	\N
4280	467	8115	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.541+05	2026-02-04 15:50:23.750842+05	\N
4285	467	8120	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.553+05	2026-02-04 15:50:23.761747+05	\N
4286	467	8121	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.556+05	2026-02-04 15:50:23.763864+05	\N
4287	467	8122	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:22:44.558+05	2026-02-04 15:50:23.766038+05	\N
5600	631	8514	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.541+05	2026-04-13 15:48:13.541+05	\N
5601	631	8515	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.544+05	2026-04-13 15:48:13.544+05	\N
5602	631	8516	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.546+05	2026-04-13 15:48:13.546+05	\N
5603	631	8517	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.548+05	2026-04-13 15:48:13.548+05	\N
5604	631	8518	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.55+05	2026-04-13 15:48:13.55+05	\N
5605	631	8519	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.551+05	2026-04-13 15:48:13.551+05	\N
5606	631	8520	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.553+05	2026-04-13 15:48:13.553+05	\N
5607	631	8521	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.555+05	2026-04-13 15:48:13.555+05	\N
5608	631	8522	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.557+05	2026-04-13 15:48:13.557+05	\N
5609	631	8523	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.559+05	2026-04-13 15:48:13.559+05	\N
5610	631	8524	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.561+05	2026-04-13 15:48:13.561+05	\N
5611	631	8525	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.564+05	2026-04-13 15:48:13.564+05	\N
5612	631	8526	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.566+05	2026-04-13 15:48:13.566+05	\N
5613	631	8527	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.568+05	2026-04-13 15:48:13.568+05	\N
5614	631	8528	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.57+05	2026-04-13 15:48:13.57+05	\N
5383	633	8514	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.215+05	2026-04-08 17:38:14.215+05	\N
5384	633	8515	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.218+05	2026-04-08 17:38:14.218+05	\N
5385	633	8516	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.224+05	2026-04-08 17:38:14.224+05	\N
5386	633	8517	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.226+05	2026-04-08 17:38:14.226+05	\N
5387	633	8518	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.228+05	2026-04-08 17:38:14.228+05	\N
5388	633	8519	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.229+05	2026-04-08 17:38:14.229+05	\N
5389	633	8520	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.231+05	2026-04-08 17:38:14.231+05	\N
5390	633	8521	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.232+05	2026-04-08 17:38:14.232+05	\N
5391	633	8522	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.234+05	2026-04-08 17:38:14.234+05	\N
5392	633	8523	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.237+05	2026-04-08 17:38:14.237+05	\N
5393	633	8524	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.239+05	2026-04-08 17:38:14.239+05	\N
5394	633	8525	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.242+05	2026-04-08 17:38:14.242+05	\N
5395	633	8526	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.245+05	2026-04-08 17:38:14.245+05	\N
5396	633	8527	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.248+05	2026-04-08 17:38:14.248+05	\N
4364	481	8157	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	58	2026-02-09 10:46:08.515+05	2026-02-12 12:56:19.30834+05	N/A
5397	633	8528	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.25+05	2026-04-08 17:38:14.25+05	\N
5398	633	8529	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.252+05	2026-04-08 17:38:14.252+05	\N
5399	633	8530	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.254+05	2026-04-08 17:38:14.254+05	\N
5400	633	8531	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.256+05	2026-04-08 17:38:14.256+05	\N
5401	633	8532	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.258+05	2026-04-08 17:38:14.258+05	\N
5402	633	8533	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.259+05	2026-04-08 17:38:14.259+05	\N
5403	633	8534	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.261+05	2026-04-08 17:38:14.261+05	\N
5404	633	8535	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.263+05	2026-04-08 17:38:14.263+05	\N
5405	633	8536	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.265+05	2026-04-08 17:38:14.265+05	\N
5406	633	8537	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.267+05	2026-04-08 17:38:14.267+05	\N
5407	633	8538	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.27+05	2026-04-08 17:38:14.27+05	\N
5408	633	8539	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.272+05	2026-04-08 17:38:14.272+05	\N
5409	633	8540	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.274+05	2026-04-08 17:38:14.274+05	\N
5410	633	8541	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.277+05	2026-04-08 17:38:14.277+05	\N
5411	633	8542	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.278+05	2026-04-08 17:38:14.278+05	\N
5412	633	8543	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.281+05	2026-04-08 17:38:14.281+05	\N
5413	633	8544	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.283+05	2026-04-08 17:38:14.283+05	\N
5414	633	8545	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.286+05	2026-04-08 17:38:14.286+05	\N
5415	633	8546	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.289+05	2026-04-08 17:38:14.289+05	\N
5416	633	8547	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.291+05	2026-04-08 17:38:14.291+05	\N
5417	633	8548	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-08 17:38:14.293+05	2026-04-08 17:38:14.293+05	\N
5615	631	8529	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.572+05	2026-04-13 15:48:13.572+05	\N
4279	478	8195	New	In Progress	Unknown	2026-01-11	\N	\N	\N	Y	N	\N	\N	\N	56	2026-02-04 15:14:42.02+05	2026-02-04 15:50:13.395628+05	\N
4356	456	8107	New	In Progress	Y	\N	\N	\N	\N	Y	N	\N	\N	\N	56	2026-02-04 15:23:47.563+05	2026-02-04 15:50:30.19347+05	BQPS2
4357	456	8108	New	In Progress	Y	\N	\N	\N	\N	Y	N	\N	\N	\N	56	2026-02-04 15:23:47.565+05	2026-02-04 15:50:30.195378+05	BQPS2
4358	456	8109	New	In Progress	Y	\N	\N	\N	\N	Y	N	\N	\N	\N	56	2026-02-04 15:23:47.567+05	2026-02-04 15:50:30.197128+05	BQPS2
4359	456	8110	New	In Progress	Y	\N	\N	\N	\N	Y	N	\N	\N	\N	56	2026-02-04 15:23:47.569+05	2026-02-04 15:50:30.199234+05	BQPS2
4360	456	8111	New	Not Started	Y	\N	\N	\N	\N	Y	N	\N	\N	\N	56	2026-02-04 15:23:47.572+05	2026-02-04 15:50:30.201234+05	BQPS2
4361	456	8112	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-04 15:23:47.574+05	2026-02-04 15:50:30.203358+05	\N
4362	456	8113	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:23:47.576+05	2026-02-04 15:50:30.206213+05	N/A
4363	456	8114	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	56	2026-02-04 15:23:47.582+05	2026-02-04 15:50:30.208952+05	N/A
4215	455	8089	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-04 10:13:00.592+05	2026-02-06 12:33:09.798512+05	\N
4365	481	8158	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.519+05	2026-02-09 10:46:08.519+05	\N
4366	481	8159	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.521+05	2026-02-09 10:46:08.521+05	\N
4367	481	8160	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.524+05	2026-02-09 10:46:08.524+05	\N
4368	481	8161	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.529+05	2026-02-09 10:46:08.529+05	\N
4369	481	8162	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.532+05	2026-02-09 10:46:08.532+05	\N
4370	481	8163	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.534+05	2026-02-09 10:46:08.534+05	\N
4371	481	8164	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.537+05	2026-02-09 10:46:08.537+05	\N
4372	481	8165	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.539+05	2026-02-09 10:46:08.539+05	\N
4373	481	8166	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.541+05	2026-02-09 10:46:08.541+05	\N
4374	481	8167	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.544+05	2026-02-09 10:46:08.544+05	\N
4375	481	8168	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.546+05	2026-02-09 10:46:08.546+05	\N
5616	631	8530	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.574+05	2026-04-13 15:48:13.574+05	\N
5617	631	8531	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.576+05	2026-04-13 15:48:13.576+05	\N
5618	631	8532	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.578+05	2026-04-13 15:48:13.578+05	\N
5619	631	8533	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.58+05	2026-04-13 15:48:13.58+05	\N
5620	631	8534	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.582+05	2026-04-13 15:48:13.582+05	\N
5621	631	8535	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.584+05	2026-04-13 15:48:13.584+05	\N
5622	631	8536	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.586+05	2026-04-13 15:48:13.586+05	\N
5623	631	8537	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.588+05	2026-04-13 15:48:13.588+05	\N
5624	631	8538	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.589+05	2026-04-13 15:48:13.589+05	\N
5625	631	8539	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.591+05	2026-04-13 15:48:13.591+05	\N
5626	631	8540	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.595+05	2026-04-13 15:48:13.595+05	\N
5627	631	8541	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.596+05	2026-04-13 15:48:13.596+05	\N
5628	631	8542	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.598+05	2026-04-13 15:48:13.598+05	\N
5629	631	8543	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.6+05	2026-04-13 15:48:13.6+05	\N
5630	631	8544	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.602+05	2026-04-13 15:48:13.602+05	\N
5631	631	8545	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.603+05	2026-04-13 15:48:13.603+05	\N
5632	631	8546	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.605+05	2026-04-13 15:48:13.605+05	\N
5633	631	8547	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.607+05	2026-04-13 15:48:13.607+05	\N
5634	631	8548	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:48:13.61+05	2026-04-13 15:48:13.61+05	\N
4376	481	8169	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.549+05	2026-02-09 10:46:08.549+05	\N
4377	481	8170	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.551+05	2026-02-09 10:46:08.551+05	\N
4378	481	8171	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.554+05	2026-02-09 10:46:08.554+05	\N
4379	481	8172	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.556+05	2026-02-09 10:46:08.556+05	\N
4380	481	8173	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.566+05	2026-02-09 10:46:08.566+05	\N
4381	481	8174	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.571+05	2026-02-09 10:46:08.571+05	\N
4382	481	8175	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.573+05	2026-02-09 10:46:08.573+05	\N
4383	481	8176	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.575+05	2026-02-09 10:46:08.575+05	\N
4384	481	8177	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.579+05	2026-02-09 10:46:08.579+05	\N
4385	481	8178	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.582+05	2026-02-09 10:46:08.582+05	\N
4386	481	8179	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.583+05	2026-02-09 10:46:08.583+05	\N
4387	481	8180	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.585+05	2026-02-09 10:46:08.585+05	\N
4388	481	8181	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.587+05	2026-02-09 10:46:08.587+05	\N
4389	481	8182	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.589+05	2026-02-09 10:46:08.589+05	\N
4390	481	8183	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.591+05	2026-02-09 10:46:08.591+05	\N
4391	481	8184	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.593+05	2026-02-09 10:46:08.593+05	\N
4392	481	8185	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.595+05	2026-02-09 10:46:08.595+05	\N
4393	481	8186	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.597+05	2026-02-09 10:46:08.597+05	\N
4394	481	8187	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.598+05	2026-02-09 10:46:08.598+05	\N
4395	481	8188	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.6+05	2026-02-09 10:46:08.6+05	\N
4396	481	8189	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.602+05	2026-02-09 10:46:08.602+05	\N
4397	481	8190	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.603+05	2026-02-09 10:46:08.603+05	\N
4398	481	8191	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.605+05	2026-02-09 10:46:08.605+05	\N
4399	481	8192	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.606+05	2026-02-09 10:46:08.606+05	\N
4400	481	8193	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.608+05	2026-02-09 10:46:08.608+05	\N
4401	481	8194	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.61+05	2026-02-09 10:46:08.61+05	\N
4402	481	8195	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-09 10:46:08.612+05	2026-02-09 10:46:08.612+05	\N
5418	461	8073	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:28.979+05	2026-04-09 12:12:28.979+05	\N
4409	475	8163	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.254+05	2026-02-25 12:07:58.360427+05	N/A
4410	475	8164	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.256+05	2026-02-25 12:07:58.394363+05	N/A
4411	475	8165	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.257+05	2026-02-25 12:07:58.425857+05	N/A
4412	475	8166	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.259+05	2026-02-25 12:07:58.464513+05	N/A
4414	475	8168	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.263+05	2026-02-25 12:07:58.538258+05	N/A
4413	475	8167	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.261+05	2026-02-25 12:07:58.501718+05	N/A
4415	475	8169	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.267+05	2026-02-25 12:07:58.572845+05	N/A
4416	475	8170	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.269+05	2026-02-25 12:07:58.621438+05	N/A
4417	475	8171	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.271+05	2026-02-25 12:07:58.656266+05	N/A
4418	475	8172	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.272+05	2026-02-25 12:07:58.68519+05	N/A
4419	475	8173	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.274+05	2026-02-25 12:07:58.717347+05	N/A
4420	475	8174	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.276+05	2026-02-25 12:07:58.754296+05	N/A
4422	475	8176	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.28+05	2026-02-25 12:07:58.84445+05	N/A
4423	475	8177	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.282+05	2026-02-25 12:07:58.880352+05	N/A
4424	475	8178	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.284+05	2026-02-25 12:07:58.916091+05	N/A
4425	475	8179	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.286+05	2026-02-25 12:07:58.95008+05	N/A
4427	475	8181	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.289+05	2026-02-25 12:07:59.044859+05	N/A
4428	475	8182	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.291+05	2026-02-25 12:07:59.07726+05	N/A
4429	475	8183	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.293+05	2026-02-25 12:07:59.112274+05	N/A
4430	475	8184	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.295+05	2026-02-25 12:07:59.148599+05	N/A
4432	475	8186	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.299+05	2026-02-25 12:07:59.220159+05	N/A
4433	475	8187	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.3+05	2026-02-25 12:07:59.256594+05	N/A
4435	475	8189	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.304+05	2026-02-25 12:07:59.333088+05	N/A
4437	475	8191	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.308+05	2026-02-25 12:07:59.393525+05	N/A
4434	475	8188	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.302+05	2026-02-25 12:07:59.299441+05	N/A
4438	475	8192	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.31+05	2026-02-25 12:07:59.421706+05	N/A
4439	475	8193	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.312+05	2026-02-25 12:07:59.456081+05	N/A
4440	475	8194	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:36:16.314+05	2026-02-25 12:07:59.494444+05	\N
4403	475	8157	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.24+05	2026-02-25 12:07:58.15377+05	N/A
4404	475	8158	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.244+05	2026-02-25 12:07:58.1889+05	N/A
4405	475	8159	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.246+05	2026-02-25 12:07:58.217306+05	N/A
4442	464	8115	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.771+05	2026-02-25 12:03:11.03765+05	\N
4408	475	8162	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.252+05	2026-02-25 12:07:58.323842+05	N/A
4407	475	8161	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.25+05	2026-02-25 12:07:58.280999+05	N/A
4443	464	8116	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.773+05	2026-02-25 12:03:11.040276+05	\N
4444	464	8117	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.775+05	2026-02-25 12:03:11.0429+05	\N
4445	464	8118	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.777+05	2026-02-25 12:03:11.045388+05	\N
4446	464	8119	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.779+05	2026-02-25 12:03:11.048209+05	\N
4447	464	8120	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.78+05	2026-02-25 12:03:11.050497+05	\N
4448	464	8121	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.782+05	2026-02-25 12:03:11.052699+05	\N
4449	464	8122	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.784+05	2026-02-25 12:03:11.054868+05	\N
4450	464	8123	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.785+05	2026-02-25 12:03:11.0571+05	\N
4451	464	8124	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.788+05	2026-02-25 12:03:11.05933+05	\N
4452	464	8125	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.79+05	2026-02-25 12:03:11.061735+05	\N
4453	464	8126	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.791+05	2026-02-25 12:03:11.064289+05	\N
4454	464	8127	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.795+05	2026-02-25 12:03:11.066775+05	\N
4455	464	8128	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.798+05	2026-02-25 12:03:11.069207+05	\N
4456	464	8129	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.8+05	2026-02-25 12:03:11.074303+05	\N
4457	464	8130	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.803+05	2026-02-25 12:03:11.077874+05	\N
4458	464	8131	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.805+05	2026-02-25 12:03:11.08084+05	\N
4459	464	8132	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.808+05	2026-02-25 12:03:11.084057+05	\N
4460	464	8133	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.81+05	2026-02-25 12:03:11.087152+05	\N
4461	464	8134	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.813+05	2026-02-25 12:03:11.089702+05	\N
4462	464	8135	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.815+05	2026-02-25 12:03:11.092404+05	\N
4463	464	8136	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.816+05	2026-02-25 12:03:11.095458+05	\N
4465	464	8138	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.819+05	2026-02-25 12:03:11.101417+05	\N
4466	464	8139	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.821+05	2026-02-25 12:03:11.104287+05	\N
4467	464	8140	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.823+05	2026-02-25 12:03:11.106924+05	\N
4406	475	8160	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.248+05	2026-02-25 12:07:58.246956+05	N/A
5419	461	8074	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:28.983+05	2026-04-09 12:12:28.983+05	\N
4484	453	8073	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.373+05	2026-02-25 12:03:34.201977+05	\N
4485	453	8074	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.375+05	2026-02-25 12:03:34.204455+05	\N
4486	453	8075	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.377+05	2026-02-25 12:03:34.206611+05	\N
4487	453	8076	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.38+05	2026-02-25 12:03:34.208689+05	\N
5420	461	8075	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:28.986+05	2026-04-09 12:12:28.986+05	\N
5421	461	8076	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:28.988+05	2026-04-09 12:12:28.988+05	\N
5422	461	8077	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:28.99+05	2026-04-09 12:12:28.99+05	\N
5423	461	8078	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:28.992+05	2026-04-09 12:12:28.992+05	\N
5424	461	8079	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:28.994+05	2026-04-09 12:12:28.994+05	\N
5425	461	8080	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:28.996+05	2026-04-09 12:12:28.996+05	\N
5426	461	8081	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:28.999+05	2026-04-09 12:12:28.999+05	\N
5427	461	8082	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.001+05	2026-04-09 12:12:29.001+05	\N
5428	461	8083	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.004+05	2026-04-09 12:12:29.004+05	\N
5429	461	8084	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.006+05	2026-04-09 12:12:29.006+05	\N
5430	461	8085	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.008+05	2026-04-09 12:12:29.008+05	\N
5431	461	8086	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.011+05	2026-04-09 12:12:29.011+05	\N
5432	461	8087	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.013+05	2026-04-09 12:12:29.013+05	\N
5433	461	8088	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.016+05	2026-04-09 12:12:29.016+05	\N
5434	461	8089	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.018+05	2026-04-09 12:12:29.018+05	\N
5435	461	8090	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.021+05	2026-04-09 12:12:29.021+05	\N
5436	461	8091	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.024+05	2026-04-09 12:12:29.024+05	\N
5437	461	8092	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.026+05	2026-04-09 12:12:29.026+05	\N
5438	461	8093	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.029+05	2026-04-09 12:12:29.029+05	\N
5439	461	8094	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.032+05	2026-04-09 12:12:29.032+05	\N
5440	461	8095	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.035+05	2026-04-09 12:12:29.035+05	\N
5441	461	8096	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.037+05	2026-04-09 12:12:29.037+05	\N
5442	461	8097	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.04+05	2026-04-09 12:12:29.04+05	\N
5443	461	8098	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.043+05	2026-04-09 12:12:29.043+05	\N
5444	461	8099	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.046+05	2026-04-09 12:12:29.046+05	\N
5445	461	8100	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.048+05	2026-04-09 12:12:29.048+05	\N
5446	461	8101	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.05+05	2026-04-09 12:12:29.05+05	\N
4421	475	8175	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.278+05	2026-02-25 12:07:58.784885+05	N/A
4426	475	8180	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.287+05	2026-02-25 12:07:58.985306+05	N/A
4431	475	8185	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.297+05	2026-02-25 12:07:59.184713+05	N/A
4436	475	8190	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.306+05	2026-02-25 12:07:59.365158+05	N/A
4441	475	8195	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-02-17 10:36:16.317+05	2026-02-25 12:07:59.556786+05	N/A
4468	464	8141	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.825+05	2026-02-25 12:03:11.109414+05	\N
4469	464	8142	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.833+05	2026-02-25 12:03:11.112036+05	\N
4470	464	8143	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.837+05	2026-02-25 12:03:11.114403+05	\N
4471	464	8144	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.839+05	2026-02-25 12:03:11.116819+05	\N
4472	464	8145	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.842+05	2026-02-25 12:03:11.119257+05	\N
4473	464	8146	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.844+05	2026-02-25 12:03:11.12178+05	\N
4474	464	8147	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.846+05	2026-02-25 12:03:11.124286+05	\N
4475	464	8148	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.848+05	2026-02-25 12:03:11.126829+05	\N
4476	464	8149	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.85+05	2026-02-25 12:03:11.129295+05	\N
4477	464	8150	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.852+05	2026-02-25 12:03:11.131815+05	\N
4478	464	8151	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.854+05	2026-02-25 12:03:11.134193+05	\N
4479	464	8152	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.856+05	2026-02-25 12:03:11.136469+05	\N
4480	464	8153	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.859+05	2026-02-25 12:03:11.139009+05	\N
4481	464	8154	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.861+05	2026-02-25 12:03:11.141466+05	\N
4482	464	8155	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.863+05	2026-02-25 12:03:11.144354+05	\N
4483	464	8156	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.865+05	2026-02-25 12:03:11.147118+05	\N
5447	461	8102	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.053+05	2026-04-09 12:12:29.053+05	\N
4488	453	8077	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.382+05	2026-02-25 12:03:34.21081+05	\N
4489	453	8078	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.384+05	2026-02-25 12:03:34.213015+05	\N
4490	453	8079	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.386+05	2026-02-25 12:03:34.215085+05	\N
4491	453	8080	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.388+05	2026-02-25 12:03:34.217048+05	\N
4492	453	8081	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.39+05	2026-02-25 12:03:34.219+05	\N
4493	453	8082	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.392+05	2026-02-25 12:03:34.221027+05	\N
4494	453	8083	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.395+05	2026-02-25 12:03:34.22309+05	\N
4495	453	8084	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.404+05	2026-02-25 12:03:34.225071+05	\N
4496	453	8085	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.406+05	2026-02-25 12:03:34.227104+05	\N
4497	453	8086	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.408+05	2026-02-25 12:03:34.229216+05	\N
4498	453	8087	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.41+05	2026-02-25 12:03:34.231137+05	\N
4499	453	8088	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.415+05	2026-02-25 12:03:34.233399+05	\N
4500	453	8089	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.417+05	2026-02-25 12:03:34.235398+05	\N
4501	453	8090	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.419+05	2026-02-25 12:03:34.237167+05	\N
4502	453	8091	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.421+05	2026-02-25 12:03:34.239087+05	\N
4503	453	8092	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.423+05	2026-02-25 12:03:34.241488+05	\N
4504	453	8093	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.424+05	2026-02-25 12:03:34.243638+05	\N
4505	453	8094	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.426+05	2026-02-25 12:03:34.245721+05	\N
4506	453	8095	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.428+05	2026-02-25 12:03:34.24769+05	\N
4507	453	8096	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.43+05	2026-02-25 12:03:34.249535+05	\N
4508	453	8097	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.432+05	2026-02-25 12:03:34.251537+05	\N
4509	453	8098	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.434+05	2026-02-25 12:03:34.253582+05	\N
4510	453	8099	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.436+05	2026-02-25 12:03:34.255585+05	\N
4511	453	8100	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.438+05	2026-02-25 12:03:34.257875+05	\N
4512	453	8101	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.44+05	2026-02-25 12:03:34.260092+05	\N
4513	453	8102	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.442+05	2026-02-25 12:03:34.26244+05	\N
4514	453	8103	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.444+05	2026-02-25 12:03:34.264653+05	\N
4515	453	8104	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.446+05	2026-02-25 12:03:34.266837+05	\N
4516	453	8105	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.448+05	2026-02-25 12:03:34.268823+05	\N
4517	453	8106	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.45+05	2026-02-25 12:03:34.270928+05	\N
4518	453	8107	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.452+05	2026-02-25 12:03:34.273173+05	\N
4519	453	8108	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.453+05	2026-02-25 12:03:34.275645+05	\N
4520	453	8109	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.455+05	2026-02-25 12:03:34.278738+05	\N
4521	453	8110	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.458+05	2026-02-25 12:03:34.280836+05	\N
4522	453	8111	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.46+05	2026-02-25 12:03:34.283086+05	\N
4523	453	8112	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:21.462+05	2026-02-25 12:03:34.285145+05	\N
4524	453	8113	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	60	2026-02-17 10:39:21.464+05	2026-02-25 12:03:34.287124+05	N/A
4525	453	8114	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	60	2026-02-17 10:39:21.466+05	2026-02-25 12:03:34.289199+05	N/A
5448	461	8103	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.056+05	2026-04-09 12:12:29.056+05	\N
5449	461	8104	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.059+05	2026-04-09 12:12:29.059+05	\N
5450	461	8105	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.061+05	2026-04-09 12:12:29.061+05	\N
5451	461	8106	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.064+05	2026-04-09 12:12:29.064+05	\N
5452	461	8107	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.067+05	2026-04-09 12:12:29.067+05	\N
5453	461	8108	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.07+05	2026-04-09 12:12:29.07+05	\N
5454	461	8109	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.072+05	2026-04-09 12:12:29.072+05	\N
5455	461	8110	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.075+05	2026-04-09 12:12:29.075+05	\N
5456	461	8111	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.078+05	2026-04-09 12:12:29.078+05	\N
5457	461	8112	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.081+05	2026-04-09 12:12:29.081+05	\N
5458	461	8113	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.085+05	2026-04-09 12:12:29.085+05	\N
5459	461	8114	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:12:29.088+05	2026-04-09 12:12:29.088+05	\N
4568	534	8238	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.98+05	2026-02-23 10:01:09.98+05	\N
4569	534	8239	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.983+05	2026-02-23 10:01:09.983+05	\N
4570	534	8240	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.984+05	2026-02-23 10:01:09.984+05	\N
4571	534	8241	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.986+05	2026-02-23 10:01:09.986+05	\N
4572	534	8242	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.989+05	2026-02-23 10:01:09.989+05	\N
4573	534	8243	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.991+05	2026-02-23 10:01:09.991+05	\N
4574	534	8244	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.993+05	2026-02-23 10:01:09.993+05	\N
4575	534	8245	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.994+05	2026-02-23 10:01:09.994+05	\N
4576	534	8246	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.996+05	2026-02-23 10:01:09.996+05	\N
4577	534	8247	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.997+05	2026-02-23 10:01:09.997+05	\N
4578	534	8248	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:09.999+05	2026-02-23 10:01:09.999+05	\N
4579	534	8249	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.001+05	2026-02-23 10:01:10.001+05	\N
4580	534	8250	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.002+05	2026-02-23 10:01:10.002+05	\N
4581	534	8251	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.004+05	2026-02-23 10:01:10.004+05	\N
4582	534	8252	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.005+05	2026-02-23 10:01:10.005+05	\N
4583	534	8253	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.007+05	2026-02-23 10:01:10.007+05	\N
4584	534	8254	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.009+05	2026-02-23 10:01:10.009+05	\N
4585	534	8255	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.01+05	2026-02-23 10:01:10.01+05	\N
4586	534	8256	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.012+05	2026-02-23 10:01:10.012+05	\N
4587	534	8257	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.013+05	2026-02-23 10:01:10.013+05	\N
4588	534	8258	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.014+05	2026-02-23 10:01:10.014+05	\N
4589	534	8259	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.016+05	2026-02-23 10:01:10.016+05	\N
4590	534	8260	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.017+05	2026-02-23 10:01:10.017+05	\N
4591	534	8261	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.018+05	2026-02-23 10:01:10.018+05	\N
4592	534	8262	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.02+05	2026-02-23 10:01:10.02+05	\N
4593	534	8263	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.022+05	2026-02-23 10:01:10.022+05	\N
4594	534	8264	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.024+05	2026-02-23 10:01:10.024+05	\N
4595	534	8265	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.025+05	2026-02-23 10:01:10.025+05	\N
4596	534	8266	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.026+05	2026-02-23 10:01:10.026+05	\N
4597	534	8267	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.028+05	2026-02-23 10:01:10.028+05	\N
4598	534	8268	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.03+05	2026-02-23 10:01:10.03+05	\N
4599	534	8269	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.031+05	2026-02-23 10:01:10.031+05	\N
4600	534	8270	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.033+05	2026-02-23 10:01:10.033+05	\N
4601	534	8271	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.035+05	2026-02-23 10:01:10.035+05	\N
4602	534	8272	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-23 10:01:10.037+05	2026-02-23 10:01:10.037+05	\N
4603	528	8238	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:10.998+05	2026-02-23 10:12:10.77833+05	\N
4604	528	8239	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.001+05	2026-02-23 10:12:10.782266+05	\N
4605	528	8240	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.003+05	2026-02-23 10:12:10.785667+05	\N
4606	528	8241	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.005+05	2026-02-23 10:12:10.789534+05	\N
4607	528	8242	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.008+05	2026-02-23 10:12:10.793296+05	\N
4608	528	8243	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.01+05	2026-02-23 10:12:10.797123+05	\N
4609	528	8244	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.012+05	2026-02-23 10:12:10.800257+05	\N
4610	528	8245	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.014+05	2026-02-23 10:12:10.803341+05	\N
4611	528	8246	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.016+05	2026-02-23 10:12:10.806143+05	\N
4612	528	8247	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.018+05	2026-02-23 10:12:10.808946+05	\N
4613	528	8248	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.021+05	2026-02-23 10:12:10.811404+05	\N
4614	528	8249	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.023+05	2026-02-23 10:12:10.814067+05	\N
4615	528	8250	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.025+05	2026-02-23 10:12:10.817413+05	\N
4616	528	8251	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.027+05	2026-02-23 10:12:10.820023+05	\N
4617	528	8252	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.029+05	2026-02-23 10:12:10.822788+05	\N
4618	528	8253	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.032+05	2026-02-23 10:12:10.827095+05	\N
4619	528	8254	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.034+05	2026-02-23 10:12:10.830089+05	\N
4620	528	8255	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.036+05	2026-02-23 10:12:10.834297+05	\N
4621	528	8256	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.038+05	2026-02-23 10:12:10.837126+05	\N
4622	528	8257	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.041+05	2026-02-23 10:12:10.840126+05	\N
4623	528	8258	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.043+05	2026-02-23 10:12:10.844205+05	\N
4624	528	8259	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.045+05	2026-02-23 10:12:10.847387+05	\N
4625	528	8260	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.047+05	2026-02-23 10:12:10.850559+05	\N
4626	528	8261	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.05+05	2026-02-23 10:12:10.853955+05	\N
4627	528	8262	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.052+05	2026-02-23 10:12:10.856698+05	\N
4628	528	8263	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.054+05	2026-02-23 10:12:10.85999+05	\N
4629	528	8264	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.058+05	2026-02-23 10:12:10.86283+05	\N
4630	528	8265	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.06+05	2026-02-23 10:12:10.866811+05	\N
4631	528	8266	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.063+05	2026-02-23 10:12:10.870324+05	\N
4632	528	8267	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.066+05	2026-02-23 10:12:10.872819+05	\N
4633	528	8268	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.068+05	2026-02-23 10:12:10.875571+05	\N
4634	528	8269	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.07+05	2026-02-23 10:12:10.878207+05	\N
4635	528	8270	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.072+05	2026-02-23 10:12:10.881058+05	\N
4636	528	8271	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.074+05	2026-02-23 10:12:10.884503+05	\N
4637	528	8272	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-02-23 10:04:11.076+05	2026-02-23 10:12:10.888767+05	\N
4638	530	8238	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.929+05	2026-02-25 12:02:34.463624+05	\N
4639	530	8239	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.933+05	2026-02-25 12:02:34.466775+05	\N
4640	530	8240	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.936+05	2026-02-25 12:02:34.469875+05	\N
4641	530	8241	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.938+05	2026-02-25 12:02:34.472637+05	\N
4642	530	8242	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.94+05	2026-02-25 12:02:34.475516+05	\N
4643	530	8243	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.942+05	2026-02-25 12:02:34.47808+05	\N
4644	530	8244	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.944+05	2026-02-25 12:02:34.480393+05	\N
4645	530	8245	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.946+05	2026-02-25 12:02:34.482936+05	\N
4646	530	8246	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.948+05	2026-02-25 12:02:34.485262+05	\N
4647	530	8247	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.95+05	2026-02-25 12:02:34.487732+05	\N
4648	530	8248	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.952+05	2026-02-25 12:02:34.490137+05	\N
4649	530	8249	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.955+05	2026-02-25 12:02:34.492949+05	\N
4650	530	8250	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.956+05	2026-02-25 12:02:34.495328+05	\N
4651	530	8251	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.958+05	2026-02-25 12:02:34.497479+05	\N
4652	530	8252	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.961+05	2026-02-25 12:02:34.499901+05	\N
4653	530	8253	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.962+05	2026-02-25 12:02:34.502234+05	\N
4654	530	8254	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.964+05	2026-02-25 12:02:34.504832+05	\N
4655	530	8255	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.966+05	2026-02-25 12:02:34.507034+05	\N
4656	530	8256	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.968+05	2026-02-25 12:02:34.509336+05	\N
4657	530	8257	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.97+05	2026-02-25 12:02:34.511782+05	\N
4658	530	8258	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.972+05	2026-02-25 12:02:34.514268+05	\N
4659	530	8259	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.974+05	2026-02-25 12:02:34.516658+05	\N
4660	530	8260	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.976+05	2026-02-25 12:02:34.5193+05	\N
4661	530	8261	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.978+05	2026-02-25 12:02:34.521832+05	\N
4662	530	8262	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.98+05	2026-02-25 12:02:34.524239+05	\N
4663	530	8263	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.982+05	2026-02-25 12:02:34.526494+05	\N
4664	530	8264	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.984+05	2026-02-25 12:02:34.528845+05	\N
4665	530	8265	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.986+05	2026-02-25 12:02:34.531202+05	\N
4666	530	8266	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.988+05	2026-02-25 12:02:34.53385+05	\N
4667	530	8267	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.99+05	2026-02-25 12:02:34.536347+05	\N
4668	530	8268	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.993+05	2026-02-25 12:02:34.539077+05	\N
4669	530	8269	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.995+05	2026-02-25 12:02:34.541699+05	\N
4670	530	8270	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:24.997+05	2026-02-25 12:02:34.544335+05	\N
4671	530	8271	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:25+05	2026-02-25 12:02:34.546869+05	\N
4672	530	8272	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-25 12:02:25.002+05	2026-02-25 12:02:34.549428+05	\N
4464	464	8137	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-02-17 10:39:05.818+05	2026-02-25 12:03:11.098361+05	\N
4682	533	8247	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.898+05	2026-02-25 12:32:11.288765+05	\N
4683	533	8248	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.899+05	2026-02-25 12:32:11.29115+05	\N
4684	533	8249	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.901+05	2026-02-25 12:32:11.293666+05	\N
4685	533	8250	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.903+05	2026-02-25 12:32:11.296382+05	\N
4686	533	8251	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.905+05	2026-02-25 12:32:11.298987+05	\N
4687	533	8252	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.906+05	2026-02-25 12:32:11.301391+05	\N
4688	533	8253	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.908+05	2026-02-25 12:32:11.304204+05	\N
4689	533	8254	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.91+05	2026-02-25 12:32:11.307639+05	\N
4690	533	8255	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.912+05	2026-02-25 12:32:11.310809+05	\N
4691	533	8256	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.913+05	2026-02-25 12:32:11.313974+05	\N
4704	533	8269	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.938+05	2026-02-25 12:32:11.34744+05	\N
4705	533	8270	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.94+05	2026-02-25 12:32:11.350151+05	\N
4706	533	8271	New	Not Started	Y	2026-02-24	\N	\N	\N	Y	N	\N	\N	\N	56	2026-02-25 12:17:45.942+05	2026-02-25 12:32:11.352529+05	BQPS-2
4692	533	8257	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.915+05	2026-02-25 12:32:11.31701+05	\N
4707	533	8272	New	Not Started	Y	2026-02-24	\N	\N	\N	Y	N	\N	\N	\N	56	2026-02-25 12:17:45.944+05	2026-02-25 12:32:11.355109+05	BQPS-2
4708	535	8238	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.728+05	2026-02-26 08:19:27.797112+05	\N
4709	535	8239	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.732+05	2026-02-26 08:19:27.800522+05	\N
4710	535	8240	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.734+05	2026-02-26 08:19:27.803147+05	\N
4711	535	8241	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.735+05	2026-02-26 08:19:27.80599+05	\N
4673	533	8238	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.879+05	2026-02-25 12:32:11.266667+05	\N
4674	533	8239	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.881+05	2026-02-25 12:32:11.269018+05	\N
4675	533	8240	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.883+05	2026-02-25 12:32:11.271107+05	\N
4676	533	8241	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.885+05	2026-02-25 12:32:11.273467+05	\N
4677	533	8242	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.887+05	2026-02-25 12:32:11.276023+05	\N
4678	533	8243	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.889+05	2026-02-25 12:32:11.278298+05	\N
4679	533	8244	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.891+05	2026-02-25 12:32:11.280863+05	\N
4680	533	8245	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.893+05	2026-02-25 12:32:11.283444+05	\N
4681	533	8246	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.895+05	2026-02-25 12:32:11.286181+05	\N
4693	533	8258	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.917+05	2026-02-25 12:32:11.319602+05	\N
4694	533	8259	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.919+05	2026-02-25 12:32:11.322201+05	\N
4695	533	8260	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.921+05	2026-02-25 12:32:11.324665+05	\N
4696	533	8261	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.922+05	2026-02-25 12:32:11.327324+05	\N
4697	533	8262	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.924+05	2026-02-25 12:32:11.32992+05	\N
4698	533	8263	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.926+05	2026-02-25 12:32:11.33218+05	\N
4699	533	8264	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.928+05	2026-02-25 12:32:11.334434+05	\N
4700	533	8265	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.93+05	2026-02-25 12:32:11.336958+05	\N
4701	533	8266	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.932+05	2026-02-25 12:32:11.339378+05	\N
4702	533	8267	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.934+05	2026-02-25 12:32:11.342078+05	\N
4703	533	8268	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-02-25 12:17:45.936+05	2026-02-25 12:32:11.34484+05	\N
4712	535	8242	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.737+05	2026-02-26 08:19:27.808793+05	\N
4713	535	8243	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.738+05	2026-02-26 08:19:27.811344+05	\N
4714	535	8244	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.74+05	2026-02-26 08:19:27.813634+05	\N
4715	535	8245	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.741+05	2026-02-26 08:19:27.815574+05	\N
4716	535	8246	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.742+05	2026-02-26 08:19:27.817524+05	\N
4717	535	8247	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.744+05	2026-02-26 08:19:27.819573+05	\N
4718	535	8248	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.745+05	2026-02-26 08:19:27.821432+05	\N
4719	535	8249	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.747+05	2026-02-26 08:19:27.823254+05	\N
4720	535	8250	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.748+05	2026-02-26 08:19:27.825336+05	\N
4721	535	8251	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.75+05	2026-02-26 08:19:27.82754+05	\N
4722	535	8252	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.752+05	2026-02-26 08:19:27.829604+05	\N
4723	535	8253	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.753+05	2026-02-26 08:19:27.831526+05	\N
4724	535	8254	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.755+05	2026-02-26 08:19:27.833317+05	\N
4725	535	8255	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.756+05	2026-02-26 08:19:27.835484+05	\N
4726	535	8256	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.758+05	2026-02-26 08:19:27.837581+05	\N
4727	535	8257	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.76+05	2026-02-26 08:19:27.839598+05	\N
4728	535	8258	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.761+05	2026-02-26 08:19:27.841947+05	\N
4729	535	8259	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.763+05	2026-02-26 08:19:27.844332+05	\N
4730	535	8260	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.765+05	2026-02-26 08:19:27.8468+05	\N
4731	535	8261	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.767+05	2026-02-26 08:19:27.8492+05	\N
4732	535	8262	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.769+05	2026-02-26 08:19:27.851573+05	\N
4733	535	8263	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.771+05	2026-02-26 08:19:27.85422+05	\N
4734	535	8264	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.773+05	2026-02-26 08:19:27.85678+05	\N
5460	637	8514	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.273+05	2026-04-09 12:13:41.273+05	\N
5461	637	8515	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.275+05	2026-04-09 12:13:41.275+05	\N
5462	637	8516	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.278+05	2026-04-09 12:13:41.278+05	\N
5463	637	8517	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.28+05	2026-04-09 12:13:41.28+05	\N
4735	535	8265	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.775+05	2026-02-26 08:19:27.859687+05	\N
4736	535	8266	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.778+05	2026-02-26 08:19:27.862244+05	\N
4737	535	8267	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.78+05	2026-02-26 08:19:27.864621+05	\N
4738	535	8268	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.782+05	2026-02-26 08:19:27.867062+05	\N
4739	535	8269	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.784+05	2026-02-26 08:19:27.869656+05	\N
4740	535	8270	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.786+05	2026-02-26 08:19:27.872282+05	\N
4741	535	8271	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.788+05	2026-02-26 08:19:27.874893+05	\N
4742	535	8272	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-02-26 08:17:16.791+05	2026-02-26 08:19:27.877086+05	\N
4743	536	8238	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.065+05	2026-02-26 10:28:01.065+05	\N
4744	536	8239	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.067+05	2026-02-26 10:28:01.067+05	\N
4745	536	8240	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.069+05	2026-02-26 10:28:01.069+05	\N
4746	536	8241	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.071+05	2026-02-26 10:28:01.071+05	\N
4747	536	8242	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.073+05	2026-02-26 10:28:01.073+05	\N
4748	536	8243	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.075+05	2026-02-26 10:28:01.075+05	\N
4749	536	8244	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.077+05	2026-02-26 10:28:01.077+05	\N
4750	536	8245	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.079+05	2026-02-26 10:28:01.079+05	\N
4751	536	8246	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.081+05	2026-02-26 10:28:01.081+05	\N
4752	536	8247	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.082+05	2026-02-26 10:28:01.082+05	\N
4753	536	8248	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.084+05	2026-02-26 10:28:01.084+05	\N
4754	536	8249	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.085+05	2026-02-26 10:28:01.085+05	\N
4755	536	8250	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.089+05	2026-02-26 10:28:01.089+05	\N
4756	536	8251	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.092+05	2026-02-26 10:28:01.092+05	\N
4757	536	8252	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.093+05	2026-02-26 10:28:01.093+05	\N
4758	536	8253	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.096+05	2026-02-26 10:28:01.096+05	\N
4759	536	8254	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.098+05	2026-02-26 10:28:01.098+05	\N
4760	536	8255	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.101+05	2026-02-26 10:28:01.101+05	\N
4761	536	8256	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.104+05	2026-02-26 10:28:01.104+05	\N
4762	536	8257	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.106+05	2026-02-26 10:28:01.106+05	\N
4763	536	8258	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.108+05	2026-02-26 10:28:01.108+05	\N
4764	536	8259	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.11+05	2026-02-26 10:28:01.11+05	\N
4765	536	8260	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.112+05	2026-02-26 10:28:01.112+05	\N
4766	536	8261	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.114+05	2026-02-26 10:28:01.114+05	\N
4767	536	8262	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.116+05	2026-02-26 10:28:01.116+05	\N
4768	536	8263	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.118+05	2026-02-26 10:28:01.118+05	\N
4769	536	8264	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.119+05	2026-02-26 10:28:01.119+05	\N
4770	536	8265	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.121+05	2026-02-26 10:28:01.121+05	\N
4771	536	8266	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.123+05	2026-02-26 10:28:01.123+05	\N
4772	536	8267	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.124+05	2026-02-26 10:28:01.124+05	\N
4773	536	8268	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.126+05	2026-02-26 10:28:01.126+05	\N
4774	536	8269	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.127+05	2026-02-26 10:28:01.127+05	\N
4775	536	8270	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.129+05	2026-02-26 10:28:01.129+05	\N
4776	536	8271	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.13+05	2026-02-26 10:28:01.13+05	\N
4777	536	8272	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:28:01.132+05	2026-02-26 10:28:01.132+05	\N
4778	537	8238	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.508+05	2026-02-26 10:54:22.508+05	\N
4779	537	8239	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.512+05	2026-02-26 10:54:22.512+05	\N
4780	537	8240	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.514+05	2026-02-26 10:54:22.514+05	\N
4781	537	8241	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.515+05	2026-02-26 10:54:22.515+05	\N
4782	537	8242	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.517+05	2026-02-26 10:54:22.517+05	\N
4783	537	8243	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.519+05	2026-02-26 10:54:22.519+05	\N
4784	537	8244	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.521+05	2026-02-26 10:54:22.521+05	\N
4785	537	8245	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.522+05	2026-02-26 10:54:22.522+05	\N
4786	537	8246	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.523+05	2026-02-26 10:54:22.523+05	\N
4787	537	8247	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.525+05	2026-02-26 10:54:22.525+05	\N
4788	537	8248	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.527+05	2026-02-26 10:54:22.527+05	\N
4789	537	8249	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.528+05	2026-02-26 10:54:22.528+05	\N
4790	537	8250	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.53+05	2026-02-26 10:54:22.53+05	\N
4791	537	8251	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.531+05	2026-02-26 10:54:22.531+05	\N
4792	537	8252	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.533+05	2026-02-26 10:54:22.533+05	\N
4793	537	8253	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.535+05	2026-02-26 10:54:22.535+05	\N
4794	537	8254	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.536+05	2026-02-26 10:54:22.536+05	\N
4795	537	8255	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.538+05	2026-02-26 10:54:22.538+05	\N
4796	537	8256	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.541+05	2026-02-26 10:54:22.541+05	\N
4797	537	8257	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.543+05	2026-02-26 10:54:22.543+05	\N
4798	537	8258	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.545+05	2026-02-26 10:54:22.545+05	\N
4799	537	8259	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.547+05	2026-02-26 10:54:22.547+05	\N
4800	537	8260	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.549+05	2026-02-26 10:54:22.549+05	\N
4801	537	8261	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.551+05	2026-02-26 10:54:22.551+05	\N
4802	537	8262	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.553+05	2026-02-26 10:54:22.553+05	\N
4803	537	8263	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.556+05	2026-02-26 10:54:22.556+05	\N
4804	537	8264	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.558+05	2026-02-26 10:54:22.558+05	\N
4805	537	8265	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.56+05	2026-02-26 10:54:22.56+05	\N
4806	537	8266	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.563+05	2026-02-26 10:54:22.563+05	\N
4807	537	8267	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.565+05	2026-02-26 10:54:22.565+05	\N
4808	537	8268	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.568+05	2026-02-26 10:54:22.568+05	\N
4809	537	8269	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.57+05	2026-02-26 10:54:22.57+05	\N
4810	537	8270	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.572+05	2026-02-26 10:54:22.572+05	\N
4811	537	8271	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.574+05	2026-02-26 10:54:22.574+05	\N
4812	537	8272	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:22.576+05	2026-02-26 10:54:22.576+05	\N
4813	460	8073	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.082+05	2026-02-26 10:54:37.082+05	\N
4814	460	8074	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.085+05	2026-02-26 10:54:37.085+05	\N
4815	460	8075	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.087+05	2026-02-26 10:54:37.087+05	\N
4816	460	8076	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.089+05	2026-02-26 10:54:37.089+05	\N
4817	460	8077	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.091+05	2026-02-26 10:54:37.091+05	\N
4818	460	8078	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.092+05	2026-02-26 10:54:37.092+05	\N
4819	460	8079	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.094+05	2026-02-26 10:54:37.094+05	\N
4820	460	8080	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.096+05	2026-02-26 10:54:37.096+05	\N
4821	460	8081	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.098+05	2026-02-26 10:54:37.098+05	\N
4822	460	8082	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.099+05	2026-02-26 10:54:37.099+05	\N
4823	460	8083	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.101+05	2026-02-26 10:54:37.101+05	\N
5464	637	8518	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.283+05	2026-04-09 12:13:41.283+05	\N
5465	637	8519	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.285+05	2026-04-09 12:13:41.285+05	\N
5466	637	8520	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.288+05	2026-04-09 12:13:41.288+05	\N
5467	637	8521	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.29+05	2026-04-09 12:13:41.29+05	\N
5468	637	8522	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.292+05	2026-04-09 12:13:41.292+05	\N
5469	637	8523	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.295+05	2026-04-09 12:13:41.295+05	\N
5470	637	8524	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.297+05	2026-04-09 12:13:41.297+05	\N
4824	460	8084	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.102+05	2026-02-26 10:54:37.102+05	\N
4825	460	8085	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.104+05	2026-02-26 10:54:37.104+05	\N
4826	460	8086	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.105+05	2026-02-26 10:54:37.105+05	\N
4827	460	8087	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.107+05	2026-02-26 10:54:37.107+05	\N
4828	460	8088	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.109+05	2026-02-26 10:54:37.109+05	\N
4829	460	8089	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.11+05	2026-02-26 10:54:37.11+05	\N
4830	460	8090	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.112+05	2026-02-26 10:54:37.112+05	\N
4831	460	8091	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.113+05	2026-02-26 10:54:37.113+05	\N
4832	460	8092	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.115+05	2026-02-26 10:54:37.115+05	\N
4833	460	8093	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.116+05	2026-02-26 10:54:37.116+05	\N
4834	460	8094	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.118+05	2026-02-26 10:54:37.118+05	\N
4835	460	8095	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.119+05	2026-02-26 10:54:37.119+05	\N
4836	460	8096	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.121+05	2026-02-26 10:54:37.121+05	\N
4837	460	8097	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.123+05	2026-02-26 10:54:37.123+05	\N
4838	460	8098	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.124+05	2026-02-26 10:54:37.124+05	\N
4839	460	8099	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.126+05	2026-02-26 10:54:37.126+05	\N
4840	460	8100	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.128+05	2026-02-26 10:54:37.128+05	\N
4841	460	8101	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.13+05	2026-02-26 10:54:37.13+05	\N
4842	460	8102	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.131+05	2026-02-26 10:54:37.131+05	\N
4843	460	8103	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.133+05	2026-02-26 10:54:37.133+05	\N
4844	460	8104	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.135+05	2026-02-26 10:54:37.135+05	\N
4845	460	8105	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.137+05	2026-02-26 10:54:37.137+05	\N
4846	460	8106	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.14+05	2026-02-26 10:54:37.14+05	\N
4847	460	8107	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.142+05	2026-02-26 10:54:37.142+05	\N
4848	460	8108	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.144+05	2026-02-26 10:54:37.144+05	\N
4849	460	8109	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.146+05	2026-02-26 10:54:37.146+05	\N
4850	460	8110	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.148+05	2026-02-26 10:54:37.148+05	\N
4851	460	8111	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.15+05	2026-02-26 10:54:37.15+05	\N
4852	460	8112	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.152+05	2026-02-26 10:54:37.152+05	\N
4853	460	8113	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.154+05	2026-02-26 10:54:37.154+05	\N
4854	460	8114	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-02-26 10:54:37.156+05	2026-02-26 10:54:37.156+05	\N
4865	532	8248	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.831+05	2026-02-27 08:55:36.799379+05	\N
4866	532	8249	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.833+05	2026-02-27 08:55:36.80161+05	\N
4867	532	8250	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.835+05	2026-02-27 08:55:36.803621+05	\N
4868	532	8251	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.837+05	2026-02-27 08:55:36.805556+05	\N
4869	532	8252	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.839+05	2026-02-27 08:55:36.807833+05	\N
4870	532	8253	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.841+05	2026-02-27 08:55:36.809768+05	\N
4871	532	8254	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.843+05	2026-02-27 08:55:36.811931+05	\N
4872	532	8255	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.845+05	2026-02-27 08:55:36.814278+05	\N
4873	532	8256	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.847+05	2026-02-27 08:55:36.816285+05	\N
4874	532	8257	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.849+05	2026-02-27 08:55:36.818418+05	\N
4885	532	8268	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.87+05	2026-02-27 08:55:36.841921+05	\N
4886	532	8269	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.871+05	2026-02-27 08:55:36.844188+05	\N
4887	532	8270	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.873+05	2026-02-27 08:55:36.846731+05	\N
4888	532	8271	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.875+05	2026-02-27 08:55:36.849196+05	\N
4889	532	8272	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.876+05	2026-02-27 08:55:36.851889+05	\N
5471	637	8525	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.299+05	2026-04-09 12:13:41.299+05	\N
5472	637	8526	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.301+05	2026-04-09 12:13:41.301+05	\N
5473	637	8527	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.303+05	2026-04-09 12:13:41.303+05	\N
5474	637	8528	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.307+05	2026-04-09 12:13:41.307+05	\N
5475	637	8529	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.309+05	2026-04-09 12:13:41.309+05	\N
5476	637	8530	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.312+05	2026-04-09 12:13:41.312+05	\N
5477	637	8531	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.314+05	2026-04-09 12:13:41.314+05	\N
5478	637	8532	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.316+05	2026-04-09 12:13:41.316+05	\N
5479	637	8533	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.32+05	2026-04-09 12:13:41.32+05	\N
5480	637	8534	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.322+05	2026-04-09 12:13:41.322+05	\N
5481	637	8535	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.325+05	2026-04-09 12:13:41.325+05	\N
5482	637	8536	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.328+05	2026-04-09 12:13:41.328+05	\N
5483	637	8537	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.33+05	2026-04-09 12:13:41.33+05	\N
5484	637	8538	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.332+05	2026-04-09 12:13:41.332+05	\N
5485	637	8539	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.335+05	2026-04-09 12:13:41.335+05	\N
5486	637	8540	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.337+05	2026-04-09 12:13:41.337+05	\N
5487	637	8541	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.339+05	2026-04-09 12:13:41.339+05	\N
5488	637	8542	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.341+05	2026-04-09 12:13:41.341+05	\N
5489	637	8543	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.343+05	2026-04-09 12:13:41.343+05	\N
5490	637	8544	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.345+05	2026-04-09 12:13:41.345+05	\N
4875	532	8258	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.851+05	2026-02-27 08:55:36.820527+05	\N
4876	532	8259	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.853+05	2026-02-27 08:55:36.822583+05	\N
4877	532	8260	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.855+05	2026-02-27 08:55:36.824583+05	\N
4855	532	8238	New	New	Y	\N	\N	\N	\N	N	Y	\N	\N	\N	55	2026-02-27 08:20:38.808+05	2026-02-27 08:55:36.768361+05	BQ1
4856	532	8239	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.811+05	2026-02-27 08:55:36.772195+05	\N
4857	532	8240	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.813+05	2026-02-27 08:55:36.775514+05	\N
4858	532	8241	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.815+05	2026-02-27 08:55:36.778797+05	\N
4878	532	8261	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.858+05	2026-02-27 08:55:36.826531+05	\N
4859	532	8242	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.817+05	2026-02-27 08:55:36.78162+05	\N
4860	532	8243	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.82+05	2026-02-27 08:55:36.78457+05	\N
4861	532	8244	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.822+05	2026-02-27 08:55:36.787279+05	\N
4862	532	8245	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.824+05	2026-02-27 08:55:36.789809+05	\N
4863	532	8246	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.826+05	2026-02-27 08:55:36.792397+05	\N
4864	532	8247	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.828+05	2026-02-27 08:55:36.795459+05	\N
4879	532	8262	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.86+05	2026-02-27 08:55:36.82884+05	\N
4880	532	8263	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.861+05	2026-02-27 08:55:36.831251+05	\N
4881	532	8264	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.863+05	2026-02-27 08:55:36.833702+05	\N
4882	532	8265	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.865+05	2026-02-27 08:55:36.835844+05	\N
4883	532	8266	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.866+05	2026-02-27 08:55:36.837913+05	\N
4884	532	8267	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-02-27 08:20:38.868+05	2026-02-27 08:55:36.839718+05	\N
5491	637	8545	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.347+05	2026-04-09 12:13:41.347+05	\N
5492	637	8546	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.349+05	2026-04-09 12:13:41.349+05	\N
5493	637	8547	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.351+05	2026-04-09 12:13:41.351+05	\N
5494	637	8548	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-09 12:13:41.353+05	2026-04-09 12:13:41.353+05	\N
5496	627	8515	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.563+05	2026-04-09 15:08:45.262336+05	\N
5497	627	8516	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.566+05	2026-04-09 15:08:45.266889+05	\N
4932	581	8315	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.477+05	2026-03-04 12:55:48.477+05	\N
4933	581	8316	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.479+05	2026-03-04 12:55:48.479+05	\N
4934	581	8317	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.481+05	2026-03-04 12:55:48.481+05	\N
4935	581	8318	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.482+05	2026-03-04 12:55:48.482+05	\N
4936	581	8319	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.484+05	2026-03-04 12:55:48.484+05	\N
4937	581	8320	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.485+05	2026-03-04 12:55:48.485+05	\N
4938	581	8321	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.487+05	2026-03-04 12:55:48.487+05	\N
4939	581	8322	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.489+05	2026-03-04 12:55:48.489+05	\N
4940	581	8323	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.49+05	2026-03-04 12:55:48.49+05	\N
4941	581	8324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.492+05	2026-03-04 12:55:48.492+05	\N
4942	581	8325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.493+05	2026-03-04 12:55:48.493+05	\N
4943	581	8326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.495+05	2026-03-04 12:55:48.495+05	\N
4944	581	8327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.496+05	2026-03-04 12:55:48.496+05	\N
4945	581	8328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.498+05	2026-03-04 12:55:48.498+05	\N
4946	581	8329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.5+05	2026-03-04 12:55:48.5+05	\N
4947	581	8330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.501+05	2026-03-04 12:55:48.501+05	\N
4948	581	8331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.503+05	2026-03-04 12:55:48.503+05	\N
4949	581	8332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.506+05	2026-03-04 12:55:48.506+05	\N
4950	581	8333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.509+05	2026-03-04 12:55:48.509+05	\N
4951	581	8334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.512+05	2026-03-04 12:55:48.512+05	\N
4952	581	8335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.515+05	2026-03-04 12:55:48.515+05	\N
4953	581	8336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.52+05	2026-03-04 12:55:48.52+05	\N
4954	581	8337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.523+05	2026-03-04 12:55:48.523+05	\N
4955	581	8338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.528+05	2026-03-04 12:55:48.528+05	\N
4956	581	8339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.532+05	2026-03-04 12:55:48.532+05	\N
4957	581	8340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.535+05	2026-03-04 12:55:48.535+05	\N
4958	581	8341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.539+05	2026-03-04 12:55:48.539+05	\N
4959	581	8342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.543+05	2026-03-04 12:55:48.543+05	\N
4960	581	8343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.546+05	2026-03-04 12:55:48.546+05	\N
4961	581	8344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.549+05	2026-03-04 12:55:48.549+05	\N
4962	581	8345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.552+05	2026-03-04 12:55:48.552+05	\N
4963	581	8346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.556+05	2026-03-04 12:55:48.556+05	\N
4964	581	8347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.558+05	2026-03-04 12:55:48.558+05	\N
4965	581	8348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.561+05	2026-03-04 12:55:48.561+05	\N
4966	581	8349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.564+05	2026-03-04 12:55:48.564+05	\N
4967	581	8350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.566+05	2026-03-04 12:55:48.566+05	\N
4968	581	8351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.569+05	2026-03-04 12:55:48.569+05	\N
4969	581	8352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.571+05	2026-03-04 12:55:48.571+05	\N
4970	581	8353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.573+05	2026-03-04 12:55:48.573+05	\N
4971	581	8354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.575+05	2026-03-04 12:55:48.575+05	\N
4972	581	8355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.578+05	2026-03-04 12:55:48.578+05	\N
4973	581	8356	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-04 12:55:48.58+05	2026-03-04 12:55:48.58+05	\N
4974	572	8315	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.346+05	2026-03-16 14:27:21.485332+05	\N
4975	572	8316	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.349+05	2026-03-16 14:27:21.488558+05	\N
4976	572	8317	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.351+05	2026-03-16 14:27:21.491176+05	\N
4977	572	8318	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.353+05	2026-03-16 14:27:21.493861+05	\N
4978	572	8319	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.356+05	2026-03-16 14:27:21.496583+05	\N
4979	572	8320	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.358+05	2026-03-16 14:27:21.499214+05	\N
4980	572	8321	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.361+05	2026-03-16 14:27:21.502135+05	\N
4981	572	8322	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.363+05	2026-03-16 14:27:21.504524+05	\N
4982	572	8323	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.366+05	2026-03-16 14:27:21.507305+05	\N
4983	572	8324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.369+05	2026-03-16 14:27:21.510013+05	\N
4984	572	8325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.371+05	2026-03-16 14:27:21.512647+05	\N
4985	572	8326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.373+05	2026-03-16 14:27:21.515493+05	\N
4986	572	8327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.375+05	2026-03-16 14:27:21.517867+05	\N
4987	572	8328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.377+05	2026-03-16 14:27:21.520352+05	\N
4988	572	8329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.379+05	2026-03-16 14:27:21.523028+05	\N
4989	572	8330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.382+05	2026-03-16 14:27:21.525417+05	\N
4990	572	8331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.384+05	2026-03-16 14:27:21.528114+05	\N
4991	572	8332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.388+05	2026-03-16 14:27:21.531109+05	\N
4992	572	8333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.39+05	2026-03-16 14:27:21.534355+05	\N
4993	572	8334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.392+05	2026-03-16 14:27:21.537343+05	\N
4994	572	8335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.394+05	2026-03-16 14:27:21.539937+05	\N
4995	572	8336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.396+05	2026-03-16 14:27:21.542805+05	\N
4996	572	8337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.399+05	2026-03-16 14:27:21.545435+05	\N
4997	572	8338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.4+05	2026-03-16 14:27:21.549239+05	\N
4998	572	8339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.402+05	2026-03-16 14:27:21.551593+05	\N
4999	572	8340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.406+05	2026-03-16 14:27:21.55377+05	\N
5000	572	8341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.408+05	2026-03-16 14:27:21.556054+05	\N
5001	572	8342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.412+05	2026-03-16 14:27:21.558178+05	\N
5002	572	8343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.414+05	2026-03-16 14:27:21.560126+05	\N
5003	572	8344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.416+05	2026-03-16 14:27:21.562102+05	\N
5004	572	8345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.418+05	2026-03-16 14:27:21.563908+05	\N
5005	572	8346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.42+05	2026-03-16 14:27:21.566174+05	\N
5006	572	8347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.421+05	2026-03-16 14:27:21.570442+05	\N
5007	572	8348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.424+05	2026-03-16 14:27:21.572848+05	\N
5008	572	8349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.427+05	2026-03-16 14:27:21.574954+05	\N
5009	572	8350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.429+05	2026-03-16 14:27:21.57691+05	\N
5010	572	8351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.431+05	2026-03-16 14:27:21.579149+05	\N
5498	627	8517	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.57+05	2026-04-09 15:08:45.270119+05	\N
5499	627	8518	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.572+05	2026-04-09 15:08:45.272616+05	\N
5500	627	8519	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.575+05	2026-04-09 15:08:45.275176+05	\N
5501	627	8520	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.577+05	2026-04-09 15:08:45.278691+05	\N
5502	627	8521	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.58+05	2026-04-09 15:08:45.281882+05	\N
5503	627	8522	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.583+05	2026-04-09 15:08:45.284521+05	\N
5504	627	8523	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.585+05	2026-04-09 15:08:45.28717+05	\N
5505	627	8524	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.587+05	2026-04-09 15:08:45.289694+05	\N
5507	627	8526	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.59+05	2026-04-09 15:08:45.294283+05	\N
5508	627	8527	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.592+05	2026-04-09 15:08:45.298216+05	\N
5509	627	8528	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.594+05	2026-04-09 15:08:45.300803+05	\N
5510	627	8529	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.596+05	2026-04-09 15:08:45.303217+05	\N
5059	577	8316	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.943+05	2026-03-16 14:18:23.040021+05	\N
5060	577	8317	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.945+05	2026-03-16 14:18:23.043916+05	\N
5061	577	8318	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.948+05	2026-03-16 14:18:23.046908+05	\N
5062	577	8319	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.95+05	2026-03-16 14:18:23.049743+05	\N
5063	577	8320	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.952+05	2026-03-16 14:18:23.052784+05	\N
5064	577	8321	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.954+05	2026-03-16 14:18:23.055431+05	\N
5065	577	8322	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.956+05	2026-03-16 14:18:23.05819+05	\N
5066	577	8323	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.958+05	2026-03-16 14:18:23.061285+05	\N
5067	577	8324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.96+05	2026-03-16 14:18:23.063772+05	\N
5068	577	8325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.963+05	2026-03-16 14:18:23.066592+05	\N
5069	577	8326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.965+05	2026-03-16 14:18:23.069082+05	\N
5070	577	8327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.967+05	2026-03-16 14:18:23.071548+05	\N
5071	577	8328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.969+05	2026-03-16 14:18:23.074252+05	\N
5072	577	8329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.971+05	2026-03-16 14:18:23.07665+05	\N
5073	577	8330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.973+05	2026-03-16 14:18:23.079002+05	\N
5074	577	8331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.975+05	2026-03-16 14:18:23.081319+05	\N
5075	577	8332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.977+05	2026-03-16 14:18:23.083814+05	\N
5076	577	8333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.979+05	2026-03-16 14:18:23.086714+05	\N
5077	577	8334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.981+05	2026-03-16 14:18:23.08959+05	\N
5078	577	8335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.983+05	2026-03-16 14:18:23.091924+05	\N
5079	577	8336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.984+05	2026-03-16 14:18:23.094008+05	\N
5080	577	8337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.986+05	2026-03-16 14:18:23.096009+05	\N
5081	577	8338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.988+05	2026-03-16 14:18:23.098153+05	\N
5082	577	8339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.992+05	2026-03-16 14:18:23.100236+05	\N
5083	577	8340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.994+05	2026-03-16 14:18:23.102476+05	\N
5084	577	8341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.995+05	2026-03-16 14:18:23.104801+05	\N
5085	577	8342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.998+05	2026-03-16 14:18:23.107028+05	\N
5086	577	8343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.999+05	2026-03-16 14:18:23.109235+05	\N
5087	577	8344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.001+05	2026-03-16 14:18:23.111901+05	\N
5088	577	8345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.003+05	2026-03-16 14:18:23.114246+05	\N
5089	577	8346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.005+05	2026-03-16 14:18:23.116341+05	\N
5090	577	8347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.008+05	2026-03-16 14:18:23.118624+05	\N
5091	577	8348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.01+05	2026-03-16 14:18:23.121288+05	\N
5092	577	8349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.011+05	2026-03-16 14:18:23.123568+05	\N
5093	577	8350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.013+05	2026-03-16 14:18:23.126061+05	\N
5094	577	8351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.015+05	2026-03-16 14:18:23.128686+05	\N
5095	577	8352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.016+05	2026-03-16 14:18:23.131047+05	\N
5096	577	8353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.018+05	2026-03-16 14:18:23.134096+05	\N
5097	577	8354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:26.02+05	2026-03-16 14:18:23.136433+05	\N
5098	577	8355	New	Not Started	Y	2026-03-16	\N	\N	\N	Y	N/A	\N	\N	\N	56	2026-03-16 13:42:26.022+05	2026-03-16 14:18:23.138615+05	BQPS-2
5016	576	8315	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.86+05	2026-04-01 08:48:19.733321+05	\N
5058	577	8315	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	56	2026-03-16 13:42:25.929+05	2026-03-16 14:18:23.037076+05	\N
5011	572	8352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.434+05	2026-03-16 14:27:21.581383+05	\N
5012	572	8353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.435+05	2026-03-16 14:27:21.583463+05	\N
5013	572	8354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.437+05	2026-03-16 14:27:21.586729+05	\N
5014	572	8355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-03-05 09:51:45.438+05	2026-03-16 14:27:21.58887+05	\N
5015	572	8356	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	61	2026-03-05 09:51:45.44+05	2026-03-16 14:27:21.591386+05	N/A
5143	579	8316	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.316+05	2026-03-18 09:47:07.748058+05	\N
5144	579	8317	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.318+05	2026-03-18 09:47:07.751159+05	\N
5145	579	8318	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.32+05	2026-03-18 09:47:07.753741+05	\N
5146	579	8319	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.322+05	2026-03-18 09:47:07.756672+05	\N
5017	576	8316	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.862+05	2026-04-01 08:48:19.738318+05	\N
5018	576	8317	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.865+05	2026-04-01 08:48:19.743873+05	\N
5019	576	8318	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.867+05	2026-04-01 08:48:19.747637+05	\N
5020	576	8319	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.869+05	2026-04-01 08:48:19.750674+05	\N
5021	576	8320	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.871+05	2026-04-01 08:48:19.754005+05	\N
5022	576	8321	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.873+05	2026-04-01 08:48:19.757372+05	\N
5023	576	8322	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.875+05	2026-04-01 08:48:19.760867+05	\N
5024	576	8323	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.878+05	2026-04-01 08:48:19.764439+05	\N
5025	576	8324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.88+05	2026-04-01 08:48:19.768364+05	\N
5026	576	8325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.883+05	2026-04-01 08:48:19.77155+05	\N
5027	576	8326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.886+05	2026-04-01 08:48:19.776097+05	\N
5028	576	8327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.887+05	2026-04-01 08:48:19.779904+05	\N
5029	576	8328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.89+05	2026-04-01 08:48:19.786048+05	\N
5030	576	8329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.892+05	2026-04-01 08:48:19.790195+05	\N
5031	576	8330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.894+05	2026-04-01 08:48:19.7944+05	\N
5032	576	8331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.897+05	2026-04-01 08:48:19.7988+05	\N
5033	576	8332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.9+05	2026-04-01 08:48:19.80315+05	\N
5034	576	8333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.901+05	2026-04-01 08:48:19.806968+05	\N
5035	576	8334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.905+05	2026-04-01 08:48:19.811654+05	\N
5036	576	8335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.907+05	2026-04-01 08:48:19.815475+05	\N
5037	576	8336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.91+05	2026-04-01 08:48:19.818066+05	\N
5038	576	8337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.912+05	2026-04-01 08:48:19.821381+05	\N
5039	576	8338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.914+05	2026-04-01 08:48:19.824656+05	\N
5040	576	8339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.916+05	2026-04-01 08:48:19.828239+05	\N
5042	576	8341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.922+05	2026-04-01 08:48:19.834721+05	\N
5043	576	8342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.924+05	2026-04-01 08:48:19.837536+05	\N
5044	576	8343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.926+05	2026-04-01 08:48:19.840586+05	\N
5045	576	8344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.929+05	2026-04-01 08:48:19.844068+05	\N
5046	576	8345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.93+05	2026-04-01 08:48:19.848099+05	\N
5047	576	8346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.932+05	2026-04-01 08:48:19.852347+05	\N
5048	576	8347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.933+05	2026-04-01 08:48:19.856153+05	\N
5049	576	8348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.934+05	2026-04-01 08:48:19.859419+05	\N
5050	576	8349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.936+05	2026-04-01 08:48:19.862596+05	\N
5051	576	8350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.937+05	2026-04-01 08:48:19.866194+05	\N
5052	576	8351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.939+05	2026-04-01 08:48:19.869672+05	\N
5053	576	8352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.941+05	2026-04-01 08:48:19.873317+05	\N
5054	576	8353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.946+05	2026-04-01 08:48:19.877651+05	\N
5055	576	8354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.948+05	2026-04-01 08:48:19.881804+05	\N
5056	576	8355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.95+05	2026-04-01 08:48:19.885909+05	\N
5057	576	8356	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.953+05	2026-04-01 08:48:19.888841+05	\N
5119	574	8334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.145+05	2026-03-18 09:51:17.063626+05	\N
5120	574	8335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.147+05	2026-03-18 09:51:17.067374+05	\N
5121	574	8336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.148+05	2026-03-18 09:51:17.071141+05	\N
5122	574	8337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.15+05	2026-03-18 09:51:17.074818+05	\N
5123	574	8338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.151+05	2026-03-18 09:51:17.077745+05	\N
5124	574	8339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.153+05	2026-03-18 09:51:17.080392+05	\N
5125	574	8340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.155+05	2026-03-18 09:51:17.083005+05	\N
5126	574	8341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.156+05	2026-03-18 09:51:17.085736+05	\N
5127	574	8342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.158+05	2026-03-18 09:51:17.088271+05	\N
5100	574	8315	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.105+05	2026-03-18 09:51:17.007228+05	\N
5101	574	8316	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.109+05	2026-03-18 09:51:17.00992+05	\N
5102	574	8317	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.111+05	2026-03-18 09:51:17.012163+05	\N
5103	574	8318	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.113+05	2026-03-18 09:51:17.014596+05	\N
5104	574	8319	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.115+05	2026-03-18 09:51:17.017012+05	\N
5099	577	8356	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	56	2026-03-16 13:42:26.023+05	2026-03-16 14:18:23.140932+05	N/A
5105	574	8320	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.117+05	2026-03-18 09:51:17.019257+05	\N
5106	574	8321	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.119+05	2026-03-18 09:51:17.021663+05	\N
5107	574	8322	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.122+05	2026-03-18 09:51:17.024674+05	\N
5108	574	8323	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.123+05	2026-03-18 09:51:17.028406+05	\N
5109	574	8324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.125+05	2026-03-18 09:51:17.03185+05	\N
5110	574	8325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.127+05	2026-03-18 09:51:17.034856+05	\N
5111	574	8326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.129+05	2026-03-18 09:51:17.037596+05	\N
5128	574	8343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.161+05	2026-03-18 09:51:17.090705+05	\N
5112	574	8327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.13+05	2026-03-18 09:51:17.040726+05	\N
5113	574	8328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.132+05	2026-03-18 09:51:17.043871+05	\N
5114	574	8329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.134+05	2026-03-18 09:51:17.046839+05	\N
5115	574	8330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.136+05	2026-03-18 09:51:17.049757+05	\N
5116	574	8331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.138+05	2026-03-18 09:51:17.052918+05	\N
5117	574	8332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.14+05	2026-03-18 09:51:17.056154+05	\N
5118	574	8333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.142+05	2026-03-18 09:51:17.059565+05	\N
5129	574	8344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.162+05	2026-03-18 09:51:17.093202+05	\N
5130	574	8345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.164+05	2026-03-18 09:51:17.096342+05	\N
5131	574	8346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.166+05	2026-03-18 09:51:17.099977+05	\N
5132	574	8347	New	Completed	Y	2026-03-13	2025-03-28	2025-03-28	\N	Y	N/A	\N	\N	\N	60	2026-03-17 09:37:21.167+05	2026-03-18 09:51:17.102392+05	Telecom Network
5133	574	8348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.169+05	2026-03-18 09:51:17.104662+05	\N
5134	574	8349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.171+05	2026-03-18 09:51:17.106972+05	\N
5135	574	8350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.173+05	2026-03-18 09:51:17.109449+05	\N
5136	574	8351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.175+05	2026-03-18 09:51:17.112144+05	\N
5137	574	8352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.176+05	2026-03-18 09:51:17.114855+05	\N
5138	574	8353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.178+05	2026-03-18 09:51:17.117868+05	\N
5139	574	8354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.18+05	2026-03-18 09:51:17.120818+05	\N
5140	574	8355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-03-17 09:37:21.182+05	2026-03-18 09:51:17.12681+05	\N
5495	627	8514	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.56+05	2026-04-09 15:08:45.258219+05	\N
5506	627	8525	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.588+05	2026-04-09 15:08:45.291941+05	\N
5511	627	8530	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.598+05	2026-04-09 15:08:45.305788+05	\N
5512	627	8531	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.6+05	2026-04-09 15:08:45.310683+05	\N
5513	627	8532	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.602+05	2026-04-09 15:08:45.314846+05	\N
5514	627	8533	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.604+05	2026-04-09 15:08:45.318372+05	\N
5515	627	8534	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.606+05	2026-04-09 15:08:45.323936+05	\N
5516	627	8535	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.609+05	2026-04-09 15:08:45.327312+05	\N
5517	627	8536	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.613+05	2026-04-09 15:08:45.33261+05	\N
5518	627	8537	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.621+05	2026-04-09 15:08:45.336018+05	\N
5519	627	8538	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.622+05	2026-04-09 15:08:45.339386+05	\N
5520	627	8539	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.625+05	2026-04-09 15:08:45.342365+05	\N
5521	627	8540	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.627+05	2026-04-09 15:08:45.346493+05	\N
5522	627	8541	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.628+05	2026-04-09 15:08:45.349384+05	\N
5523	627	8542	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.63+05	2026-04-09 15:08:45.354178+05	\N
5524	627	8543	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.634+05	2026-04-09 15:08:45.357051+05	\N
5525	627	8544	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.636+05	2026-04-09 15:08:45.360315+05	\N
5526	627	8545	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.64+05	2026-04-09 15:08:45.363017+05	\N
5527	627	8546	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.642+05	2026-04-09 15:08:45.365293+05	\N
5528	627	8547	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.644+05	2026-04-09 15:08:45.367792+05	\N
5529	627	8548	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	61	2026-04-09 15:07:48.645+05	2026-04-09 15:08:45.373156+05	\N
5530	629	8514	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.951+05	2026-04-13 12:05:51.667381+05	\N
5531	629	8515	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.954+05	2026-04-13 12:05:51.671907+05	\N
5532	629	8516	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.957+05	2026-04-13 12:05:51.675223+05	\N
5533	629	8517	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.959+05	2026-04-13 12:05:51.67816+05	\N
5534	629	8518	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.961+05	2026-04-13 12:05:51.682297+05	\N
5535	629	8519	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.964+05	2026-04-13 12:05:51.685861+05	\N
5536	629	8520	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.966+05	2026-04-13 12:05:51.689045+05	\N
5537	629	8521	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.968+05	2026-04-13 12:05:51.692137+05	\N
5538	629	8522	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.971+05	2026-04-13 12:05:51.694999+05	\N
5539	629	8523	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.973+05	2026-04-13 12:05:51.697774+05	\N
5540	629	8524	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.976+05	2026-04-13 12:05:51.700739+05	\N
5541	629	8525	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.978+05	2026-04-13 12:05:51.703244+05	\N
5196	459	8085	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	58	2026-03-30 16:20:57.791+05	2026-03-30 16:34:39.124229+05	\N
5142	579	8315	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.312+05	2026-03-18 09:47:07.744922+05	\N
5147	579	8320	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.324+05	2026-03-18 09:47:07.759142+05	\N
5148	579	8321	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.326+05	2026-03-18 09:47:07.761729+05	\N
5149	579	8322	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.328+05	2026-03-18 09:47:07.764095+05	\N
5150	579	8323	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.33+05	2026-03-18 09:47:07.766516+05	\N
5151	579	8324	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.332+05	2026-03-18 09:47:07.768824+05	\N
5152	579	8325	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.334+05	2026-03-18 09:47:07.771302+05	\N
5153	579	8326	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.336+05	2026-03-18 09:47:07.773646+05	\N
5154	579	8327	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.338+05	2026-03-18 09:47:07.776328+05	\N
5155	579	8328	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.339+05	2026-03-18 09:47:07.779123+05	\N
5156	579	8329	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.341+05	2026-03-18 09:47:07.781625+05	\N
5157	579	8330	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.343+05	2026-03-18 09:47:07.784281+05	\N
5158	579	8331	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.344+05	2026-03-18 09:47:07.788189+05	\N
5159	579	8332	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.347+05	2026-03-18 09:47:07.791781+05	\N
5160	579	8333	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.348+05	2026-03-18 09:47:07.79582+05	\N
5161	579	8334	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.35+05	2026-03-18 09:47:07.799055+05	\N
5162	579	8335	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.352+05	2026-03-18 09:47:07.803274+05	\N
5163	579	8336	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.354+05	2026-03-18 09:47:07.806372+05	\N
5164	579	8337	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.356+05	2026-03-18 09:47:07.809349+05	\N
5165	579	8338	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.358+05	2026-03-18 09:47:07.81273+05	\N
5166	579	8339	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.36+05	2026-03-18 09:47:07.815643+05	\N
5167	579	8340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.362+05	2026-03-18 09:47:07.818524+05	\N
5168	579	8341	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.364+05	2026-03-18 09:47:07.821485+05	\N
5169	579	8342	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.365+05	2026-03-18 09:47:07.824447+05	\N
5170	579	8343	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.367+05	2026-03-18 09:47:07.827439+05	\N
5171	579	8344	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.369+05	2026-03-18 09:47:07.83029+05	\N
5172	579	8345	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.372+05	2026-03-18 09:47:07.833038+05	\N
5173	579	8346	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.373+05	2026-03-18 09:47:07.836573+05	\N
5174	579	8347	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.375+05	2026-03-18 09:47:07.83993+05	\N
5175	579	8348	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.377+05	2026-03-18 09:47:07.846896+05	\N
5176	579	8349	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.379+05	2026-03-18 09:47:07.851951+05	\N
5177	579	8350	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.381+05	2026-03-18 09:47:07.856402+05	\N
5178	579	8351	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.382+05	2026-03-18 09:47:07.860868+05	\N
5179	579	8352	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.384+05	2026-03-18 09:47:07.864803+05	\N
5180	579	8353	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.386+05	2026-03-18 09:47:07.868143+05	\N
5181	579	8354	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.389+05	2026-03-18 09:47:07.872295+05	\N
5182	579	8355	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	54	2026-03-18 09:42:45.39+05	2026-03-18 09:47:07.876169+05	\N
5183	579	8356	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	N/A	54	2026-03-18 09:42:45.392+05	2026-03-18 09:47:07.880168+05	N/A
5141	574	8356	New	N/A	N	\N	\N	\N	\N	N/A	N/A	\N	N/A	\N	60	2026-03-17 09:37:21.183+05	2026-03-18 09:51:17.13008+05	N/A
5184	459	8073	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.771+05	2026-03-30 16:20:57.771+05	\N
5185	459	8074	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.774+05	2026-03-30 16:20:57.774+05	\N
5186	459	8075	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.775+05	2026-03-30 16:20:57.775+05	\N
5187	459	8076	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.777+05	2026-03-30 16:20:57.777+05	\N
5188	459	8077	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.779+05	2026-03-30 16:20:57.779+05	\N
5189	459	8078	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.78+05	2026-03-30 16:20:57.78+05	\N
5190	459	8079	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.782+05	2026-03-30 16:20:57.782+05	\N
5191	459	8080	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.784+05	2026-03-30 16:20:57.784+05	\N
5192	459	8081	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.785+05	2026-03-30 16:20:57.785+05	\N
5193	459	8082	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.787+05	2026-03-30 16:20:57.787+05	\N
5194	459	8083	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.788+05	2026-03-30 16:20:57.788+05	\N
5195	459	8084	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.79+05	2026-03-30 16:20:57.79+05	\N
5197	459	8086	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.792+05	2026-03-30 16:20:57.792+05	\N
5198	459	8087	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.794+05	2026-03-30 16:20:57.794+05	\N
5199	459	8088	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.795+05	2026-03-30 16:20:57.795+05	\N
5200	459	8089	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.796+05	2026-03-30 16:20:57.796+05	\N
5542	629	8526	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.98+05	2026-04-13 12:05:51.705864+05	\N
5543	629	8527	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.984+05	2026-04-13 12:05:51.708227+05	\N
5544	629	8528	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.987+05	2026-04-13 12:05:51.710892+05	\N
5545	629	8529	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.989+05	2026-04-13 12:05:51.713181+05	\N
5546	629	8530	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.991+05	2026-04-13 12:05:51.715752+05	\N
5547	629	8531	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.994+05	2026-04-13 12:05:51.718126+05	\N
5548	629	8532	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.996+05	2026-04-13 12:05:51.720229+05	\N
5549	629	8533	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:50.998+05	2026-04-13 12:05:51.722393+05	\N
5550	629	8534	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.001+05	2026-04-13 12:05:51.724444+05	\N
5551	629	8535	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.003+05	2026-04-13 12:05:51.726911+05	\N
5552	629	8536	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.005+05	2026-04-13 12:05:51.729182+05	\N
5553	629	8537	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.008+05	2026-04-13 12:05:51.732264+05	\N
5554	629	8538	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.01+05	2026-04-13 12:05:51.735567+05	\N
5555	629	8539	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.012+05	2026-04-13 12:05:51.738466+05	\N
5556	629	8540	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.014+05	2026-04-13 12:05:51.741849+05	\N
5557	629	8541	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.017+05	2026-04-13 12:05:51.74505+05	\N
5558	629	8542	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.019+05	2026-04-13 12:05:51.748394+05	\N
5559	629	8543	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.021+05	2026-04-13 12:05:51.75179+05	\N
5560	629	8544	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.023+05	2026-04-13 12:05:51.754824+05	\N
5561	629	8545	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.025+05	2026-04-13 12:05:51.75882+05	\N
5562	629	8546	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.027+05	2026-04-13 12:05:51.761803+05	\N
5563	629	8547	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.03+05	2026-04-13 12:05:51.764945+05	\N
5564	629	8548	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	60	2026-04-13 12:04:51.033+05	2026-04-13 12:05:51.768251+05	\N
5201	459	8090	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.797+05	2026-03-30 16:20:57.797+05	\N
5202	459	8091	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.799+05	2026-03-30 16:20:57.799+05	\N
5204	459	8093	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.802+05	2026-03-30 16:20:57.802+05	\N
5205	459	8094	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.804+05	2026-03-30 16:20:57.804+05	\N
5206	459	8095	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.805+05	2026-03-30 16:20:57.805+05	\N
5207	459	8096	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.806+05	2026-03-30 16:20:57.806+05	\N
5208	459	8097	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.808+05	2026-03-30 16:20:57.808+05	\N
5209	459	8098	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.809+05	2026-03-30 16:20:57.809+05	\N
5210	459	8099	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.81+05	2026-03-30 16:20:57.81+05	\N
5211	459	8100	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.812+05	2026-03-30 16:20:57.812+05	\N
5212	459	8101	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.813+05	2026-03-30 16:20:57.813+05	\N
5213	459	8102	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.814+05	2026-03-30 16:20:57.814+05	\N
5214	459	8103	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.815+05	2026-03-30 16:20:57.815+05	\N
5215	459	8104	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.816+05	2026-03-30 16:20:57.816+05	\N
5216	459	8105	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.817+05	2026-03-30 16:20:57.817+05	\N
5217	459	8106	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.818+05	2026-03-30 16:20:57.818+05	\N
5218	459	8107	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.819+05	2026-03-30 16:20:57.819+05	\N
5219	459	8108	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.82+05	2026-03-30 16:20:57.82+05	\N
5220	459	8109	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.821+05	2026-03-30 16:20:57.821+05	\N
5221	459	8110	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.822+05	2026-03-30 16:20:57.822+05	\N
5222	459	8111	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.824+05	2026-03-30 16:20:57.824+05	\N
5223	459	8112	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.825+05	2026-03-30 16:20:57.825+05	\N
5224	459	8113	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.826+05	2026-03-30 16:20:57.826+05	\N
5225	459	8114	New	New	Unknown	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-03-30 16:20:57.827+05	2026-03-30 16:20:57.827+05	\N
5203	459	8092	New	New	Y	\N	\N	\N	\N	N	N	\N	\N	\N	58	2026-03-30 16:20:57.8+05	2026-03-30 16:34:56.393911+05	\N
5041	576	8340	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	55	2026-03-05 09:52:00.919+05	2026-04-01 08:48:19.831538+05	\N
5565	638	8514	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.965+05	2026-04-13 15:43:38.965+05	\N
5566	638	8515	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.969+05	2026-04-13 15:43:38.969+05	\N
5567	638	8516	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.971+05	2026-04-13 15:43:38.971+05	\N
5568	638	8517	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.972+05	2026-04-13 15:43:38.972+05	\N
5569	638	8518	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.974+05	2026-04-13 15:43:38.974+05	\N
5570	638	8519	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.976+05	2026-04-13 15:43:38.976+05	\N
5571	638	8520	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.977+05	2026-04-13 15:43:38.977+05	\N
5572	638	8521	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.979+05	2026-04-13 15:43:38.979+05	\N
5573	638	8522	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.981+05	2026-04-13 15:43:38.981+05	\N
5574	638	8523	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.982+05	2026-04-13 15:43:38.982+05	\N
5575	638	8524	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.984+05	2026-04-13 15:43:38.984+05	\N
5576	638	8525	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.985+05	2026-04-13 15:43:38.985+05	\N
5577	638	8526	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.986+05	2026-04-13 15:43:38.986+05	\N
5578	638	8527	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.988+05	2026-04-13 15:43:38.988+05	\N
5579	638	8528	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.99+05	2026-04-13 15:43:38.99+05	\N
5580	638	8529	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.992+05	2026-04-13 15:43:38.992+05	\N
5581	638	8530	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.993+05	2026-04-13 15:43:38.993+05	\N
5582	638	8531	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.995+05	2026-04-13 15:43:38.995+05	\N
5583	638	8532	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:38.997+05	2026-04-13 15:43:38.997+05	\N
5584	638	8533	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39+05	2026-04-13 15:43:39+05	\N
5585	638	8534	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.002+05	2026-04-13 15:43:39.002+05	\N
5586	638	8535	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.003+05	2026-04-13 15:43:39.003+05	\N
5587	638	8536	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.005+05	2026-04-13 15:43:39.005+05	\N
5588	638	8537	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.008+05	2026-04-13 15:43:39.008+05	\N
5589	638	8538	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.01+05	2026-04-13 15:43:39.01+05	\N
5590	638	8539	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.012+05	2026-04-13 15:43:39.012+05	\N
5591	638	8540	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.015+05	2026-04-13 15:43:39.015+05	\N
5592	638	8541	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.017+05	2026-04-13 15:43:39.017+05	\N
5593	638	8542	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.019+05	2026-04-13 15:43:39.019+05	\N
5594	638	8543	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.022+05	2026-04-13 15:43:39.022+05	\N
5595	638	8544	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.025+05	2026-04-13 15:43:39.025+05	\N
5596	638	8545	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.027+05	2026-04-13 15:43:39.027+05	\N
5597	638	8546	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.031+05	2026-04-13 15:43:39.031+05	\N
5598	638	8547	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.034+05	2026-04-13 15:43:39.034+05	\N
5599	638	8548	New	New	N	\N	\N	\N	\N	N	N	\N	\N	\N	\N	2026-04-13 15:43:39.037+05	2026-04-13 15:43:39.037+05	\N
\.


--
-- Data for Name: sheets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sheets (id, title, description, file_name, file_path, month_year, uploaded_by, status, distributed_at, created_at, updated_at, distributed_to_teams) FROM stdin;
111	Monthly Advisory Report - 2025-October	Uploaded sheet for 2025-October	CISA_Advisories_October_2025.xlsx	/home/mustafa/Projects/backend/uploads/2026-01/1769408717374_CISA_Advisories_October_2025.xlsx	2025-10-01	1	distributed	2026-01-26 11:25:17.488+05	2026-01-26 11:25:17.401324+05	2026-01-26 11:25:17.401324+05	\N
112	Monthly Advisory Report - 2025-November	Uploaded sheet for 2025-November	CISA_Advisories_November_2025.xlsx	/home/mustafa/Projects/backend/uploads/2026-01/1769408728551_CISA_Advisories_November_2025.xlsx	2025-11-01	1	distributed	2026-01-26 11:25:28.665+05	2026-01-26 11:25:28.569442+05	2026-01-26 11:25:28.569442+05	\N
113	Monthly Advisory Report - 2025-December	Uploaded sheet for 2025-December	CISA_Advisories_December_2025.xlsx	/home/mustafa/Projects/backend/uploads/2026-01/1769408743540_CISA_Advisories_December_2025.xlsx	2025-12-01	1	distributed	2026-01-26 11:25:43.635+05	2026-01-26 11:25:43.558878+05	2026-01-26 11:25:43.558878+05	\N
122	Monthly Advisory Report - 2026-February	Uploaded sheet for 2026-February	KE-CS-OT-Advisory_05032026_v1.1.xlsx	/home/mustafa/Projects/backend/uploads/2026-03/1772610935693_KE-CS-OT-Advisory_05032026_v1.1.xlsx	2026-02-01	1	distributed	2026-03-04 12:55:35.808+05	2026-03-04 12:55:35.710648+05	2026-03-04 12:55:35.710648+05	\N
118	Monthly Advisory Report - 2026-January	Uploaded sheet for 2026-January	CISA_Advisories_January_2026.xlsx	/home/mustafa/Projects/backend/uploads/2026-02/1771822854030_CISA_Advisories_January_2026.xlsx	2026-01-01	1	distributed	2026-02-23 10:00:54.138+05	2026-02-23 10:00:54.047323+05	2026-02-23 10:00:54.047323+05	\N
127	Monthly Advisory Report - 2026-March	Uploaded sheet for 2026-March	CISA_Advisories_March_2026.xlsx	/home/mustafa/Projects/backend/uploads/2026-04/1775651883288_CISA_Advisories_March_2026.xlsx	2026-03-01	1	distributed	2026-04-08 17:38:03.427+05	2026-04-08 17:38:03.31955+05	2026-04-08 17:38:03.31955+05	\N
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
533	118	47	completed	2026-02-23 10:00:54.124+05	2026-02-25 12:32:11.358481+05	2026-02-23 10:00:54.125066+05	2026-02-23 10:00:54.125066+05	1	56	56	2026-02-25 12:17:35.701+05
528	118	41	completed	2026-02-23 10:00:54.113+05	2026-02-23 10:12:10.892613+05	2026-02-23 10:00:54.113576+05	2026-02-23 10:00:54.113576+05	1	61	61	2026-02-23 10:04:08.561+05
632	127	47	assigned	2026-04-08 17:38:03.41+05	\N	2026-04-08 17:38:03.41117+05	2026-04-08 17:38:03.41117+05	1	\N	\N	\N
628	127	42	assigned	2026-04-08 17:38:03.398+05	\N	2026-04-08 17:38:03.398467+05	2026-04-08 17:38:03.398467+05	1	\N	\N	\N
630	127	45	assigned	2026-04-08 17:38:03.403+05	\N	2026-04-08 17:38:03.404236+05	2026-04-08 17:38:03.404236+05	1	\N	\N	\N
631	127	46	assigned	2026-04-08 17:38:03.407+05	\N	2026-04-08 17:38:03.407657+05	2026-04-08 17:38:03.407657+05	1	\N	\N	\N
634	127	49	assigned	2026-04-08 17:38:03.418+05	\N	2026-04-08 17:38:03.418422+05	2026-04-08 17:38:03.418422+05	1	\N	\N	\N
635	127	50	assigned	2026-04-08 17:38:03.421+05	\N	2026-04-08 17:38:03.421459+05	2026-04-08 17:38:03.421459+05	1	\N	\N	\N
478	113	47	completed	2026-01-26 11:25:43.624+05	2026-02-04 15:50:13.398511+05	2026-01-26 11:25:43.624821+05	2026-01-26 11:25:43.624821+05	1	56	56	2026-02-04 15:14:38.631+05
636	127	51	assigned	2026-04-08 17:38:03.423+05	\N	2026-04-08 17:38:03.423857+05	2026-04-08 17:38:03.423857+05	1	\N	\N	\N
637	127	52	assigned	2026-04-08 17:38:03.426+05	\N	2026-04-08 17:38:03.426319+05	2026-04-08 17:38:03.426319+05	1	\N	\N	\N
633	127	48	in_progress	2026-04-08 17:38:03.414+05	\N	2026-04-08 17:38:03.415324+05	2026-04-08 17:38:03.415324+05	1	57	\N	2026-04-08 17:38:13.299+05
627	127	41	completed	2026-04-08 17:38:03.395+05	2026-04-09 15:08:45.377597+05	2026-04-08 17:38:03.395255+05	2026-04-08 17:38:03.395255+05	1	61	61	2026-04-09 15:07:43.255+05
629	127	44	completed	2026-04-08 17:38:03.4+05	2026-04-13 12:05:51.772064+05	2026-04-08 17:38:03.400682+05	2026-04-08 17:38:03.400682+05	1	\N	60	\N
638	127	53	assigned	2026-04-13 15:43:11.439+05	\N	2026-04-13 15:43:11.439+05	2026-04-13 15:43:11.439+05	\N	\N	\N	\N
639	118	53	assigned	2026-04-14 11:06:48.75+05	\N	2026-04-14 11:06:48.75+05	2026-04-14 11:06:48.75+05	\N	\N	\N	\N
467	112	47	completed	2026-01-26 11:25:28.651+05	2026-02-04 15:50:23.828877+05	2026-01-26 11:25:28.651944+05	2026-01-26 11:25:28.651944+05	1	56	56	2026-02-04 15:22:38.608+05
456	111	47	completed	2026-01-26 11:25:17.474+05	2026-02-04 15:50:30.212489+05	2026-01-26 11:25:17.474966+05	2026-01-26 11:25:17.474966+05	1	56	56	2026-02-04 15:23:43.129+05
477	113	46	completed	2026-01-26 11:25:43.623+05	2026-02-06 12:27:48.106694+05	2026-01-26 11:25:43.623207+05	2026-01-26 11:25:43.623207+05	1	55	55	2026-02-04 09:28:05.903+05
452	111	42	assigned	2026-01-26 11:25:17.465+05	\N	2026-01-26 11:25:17.465516+05	2026-01-26 11:25:17.465516+05	1	\N	\N	\N
454	111	45	assigned	2026-01-26 11:25:17.47+05	\N	2026-01-26 11:25:17.470613+05	2026-01-26 11:25:17.470613+05	1	\N	\N	\N
457	111	48	assigned	2026-01-26 11:25:17.476+05	\N	2026-01-26 11:25:17.477246+05	2026-01-26 11:25:17.477246+05	1	\N	\N	\N
460	111	51	assigned	2026-01-26 11:25:17.484+05	\N	2026-01-26 11:25:17.484465+05	2026-01-26 11:25:17.484465+05	1	\N	\N	\N
461	111	52	assigned	2026-01-26 11:25:17.486+05	\N	2026-01-26 11:25:17.487042+05	2026-01-26 11:25:17.487042+05	1	\N	\N	\N
463	112	42	assigned	2026-01-26 11:25:28.643+05	\N	2026-01-26 11:25:28.643638+05	2026-01-26 11:25:28.643638+05	1	\N	\N	\N
465	112	45	assigned	2026-01-26 11:25:28.647+05	\N	2026-01-26 11:25:28.647428+05	2026-01-26 11:25:28.647428+05	1	\N	\N	\N
468	112	48	assigned	2026-01-26 11:25:28.654+05	\N	2026-01-26 11:25:28.654299+05	2026-01-26 11:25:28.654299+05	1	\N	\N	\N
470	112	50	assigned	2026-01-26 11:25:28.658+05	\N	2026-01-26 11:25:28.658999+05	2026-01-26 11:25:28.658999+05	1	\N	\N	\N
471	112	51	assigned	2026-01-26 11:25:28.661+05	\N	2026-01-26 11:25:28.661262+05	2026-01-26 11:25:28.661262+05	1	\N	\N	\N
472	112	52	assigned	2026-01-26 11:25:28.663+05	\N	2026-01-26 11:25:28.663384+05	2026-01-26 11:25:28.663384+05	1	\N	\N	\N
474	113	42	assigned	2026-01-26 11:25:43.617+05	\N	2026-01-26 11:25:43.617915+05	2026-01-26 11:25:43.617915+05	1	\N	\N	\N
476	113	45	assigned	2026-01-26 11:25:43.621+05	\N	2026-01-26 11:25:43.621665+05	2026-01-26 11:25:43.621665+05	1	\N	\N	\N
479	113	48	assigned	2026-01-26 11:25:43.626+05	\N	2026-01-26 11:25:43.626315+05	2026-01-26 11:25:43.626315+05	1	\N	\N	\N
482	113	51	assigned	2026-01-26 11:25:43.631+05	\N	2026-01-26 11:25:43.631906+05	2026-01-26 11:25:43.631906+05	1	\N	\N	\N
483	113	52	assigned	2026-01-26 11:25:43.633+05	\N	2026-01-26 11:25:43.633476+05	2026-01-26 11:25:43.633476+05	1	\N	\N	\N
466	112	46	completed	2026-01-26 11:25:28.649+05	2026-02-06 12:28:24.669602+05	2026-01-26 11:25:28.649814+05	2026-01-26 11:25:28.649814+05	1	55	55	2026-02-04 10:11:35.672466+05
455	111	46	completed	2026-01-26 11:25:17.472+05	2026-02-06 12:33:09.878247+05	2026-01-26 11:25:17.472897+05	2026-01-26 11:25:17.472897+05	1	55	55	2026-02-04 10:12:56.328+05
535	118	49	completed	2026-02-23 10:00:54.129+05	2026-02-26 08:19:27.880039+05	2026-02-23 10:00:54.129395+05	2026-02-23 10:00:54.129395+05	1	\N	54	\N
462	112	41	completed	2026-01-26 11:25:28.641+05	2026-02-02 16:43:43.352117+05	2026-01-26 11:25:28.641698+05	2026-01-26 11:25:28.641698+05	1	61	61	2026-01-26 12:33:46.697448+05
530	118	44	completed	2026-02-23 10:00:54.118+05	2026-02-25 12:02:34.55246+05	2026-02-23 10:00:54.118843+05	2026-02-23 10:00:54.118843+05	1	60	60	2026-02-25 12:02:22.016+05
451	111	41	completed	2026-01-26 11:25:17.463+05	2026-02-02 16:45:42.569416+05	2026-01-26 11:25:17.463221+05	2026-01-26 11:25:17.463221+05	1	61	61	2026-02-02 16:44:02.769973+05
475	113	44	completed	2026-01-26 11:25:43.619+05	2026-02-25 12:03:00.524829+05	2026-01-26 11:25:43.619872+05	2026-01-26 11:25:43.619872+05	1	60	60	2026-02-17 10:36:25.951111+05
473	113	41	completed	2026-01-26 11:25:43.615+05	2026-02-02 16:47:49.895067+05	2026-01-26 11:25:43.615949+05	2026-01-26 11:25:43.615949+05	1	61	61	2026-02-02 16:46:02.937366+05
480	113	49	completed	2026-01-26 11:25:43.628+05	2026-02-03 16:07:12.150749+05	2026-01-26 11:25:43.628497+05	2026-01-26 11:25:43.628497+05	1	54	54	2026-01-26 16:46:46.957816+05
469	112	49	completed	2026-01-26 11:25:28.656+05	2026-02-03 16:07:57.203114+05	2026-01-26 11:25:28.656545+05	2026-01-26 11:25:28.656545+05	1	\N	54	\N
458	111	49	completed	2026-01-26 11:25:17.479+05	2026-02-03 16:11:14.241457+05	2026-01-26 11:25:17.479762+05	2026-01-26 11:25:17.479762+05	1	\N	54	\N
464	112	44	completed	2026-01-26 11:25:28.645+05	2026-02-25 12:03:11.150115+05	2026-01-26 11:25:28.645686+05	2026-01-26 11:25:28.645686+05	1	\N	60	\N
453	111	44	completed	2026-01-26 11:25:17.467+05	2026-02-25 12:03:34.291578+05	2026-01-26 11:25:17.467908+05	2026-01-26 11:25:17.467908+05	1	60	60	2026-02-25 12:03:15.27+05
532	118	46	completed	2026-02-23 10:00:54.122+05	2026-02-27 08:55:36.85537+05	2026-02-23 10:00:54.123021+05	2026-02-23 10:00:54.123021+05	1	55	55	2026-02-27 08:33:33.267704+05
481	113	50	in_progress	2026-01-26 11:25:43.63+05	\N	2026-01-26 11:25:43.630134+05	2026-01-26 11:25:43.630134+05	1	58	\N	2026-02-12 12:48:06.341801+05
573	122	42	assigned	2026-03-04 12:55:35.781+05	\N	2026-03-04 12:55:35.781538+05	2026-03-04 12:55:35.781538+05	1	\N	\N	\N
575	122	45	assigned	2026-03-04 12:55:35.787+05	\N	2026-03-04 12:55:35.78722+05	2026-03-04 12:55:35.78722+05	1	\N	\N	\N
578	122	48	assigned	2026-03-04 12:55:35.794+05	\N	2026-03-04 12:55:35.79466+05	2026-03-04 12:55:35.79466+05	1	\N	\N	\N
580	122	50	assigned	2026-03-04 12:55:35.8+05	\N	2026-03-04 12:55:35.800611+05	2026-03-04 12:55:35.800611+05	1	\N	\N	\N
581	122	51	assigned	2026-03-04 12:55:35.802+05	\N	2026-03-04 12:55:35.803187+05	2026-03-04 12:55:35.803187+05	1	\N	\N	\N
582	122	52	assigned	2026-03-04 12:55:35.806+05	\N	2026-03-04 12:55:35.806784+05	2026-03-04 12:55:35.806784+05	1	\N	\N	\N
579	122	49	completed	2026-03-04 12:55:35.797+05	2026-03-18 09:47:07.884627+05	2026-03-04 12:55:35.79737+05	2026-03-04 12:55:35.79737+05	1	54	54	2026-03-18 09:45:59.5496+05
574	122	44	completed	2026-03-04 12:55:35.784+05	2026-03-18 09:51:17.136071+05	2026-03-04 12:55:35.784618+05	2026-03-04 12:55:35.784618+05	1	60	60	2026-03-17 09:37:31.826226+05
577	122	47	completed	2026-03-04 12:55:35.791+05	2026-03-16 14:18:23.144172+05	2026-03-04 12:55:35.79151+05	2026-03-04 12:55:35.79151+05	1	56	56	2026-03-16 13:42:18.436+05
572	122	41	completed	2026-03-04 12:55:35.778+05	2026-03-16 14:27:21.593654+05	2026-03-04 12:55:35.779083+05	2026-03-04 12:55:35.779083+05	1	61	61	2026-03-09 10:28:33.43+05
459	111	50	in_progress	2026-01-26 11:25:17.482+05	\N	2026-01-26 11:25:17.482255+05	2026-01-26 11:25:17.482255+05	1	58	\N	2026-03-30 16:34:39.129442+05
576	122	46	completed	2026-03-04 12:55:35.789+05	2026-04-01 08:48:19.892833+05	2026-03-04 12:55:35.789457+05	2026-03-04 12:55:35.789457+05	1	55	55	2026-04-01 08:44:31.63+05
529	118	42	assigned	2026-02-23 10:00:54.116+05	\N	2026-02-23 10:00:54.116751+05	2026-02-23 10:00:54.116751+05	1	\N	\N	\N
531	118	45	assigned	2026-02-23 10:00:54.12+05	\N	2026-02-23 10:00:54.120777+05	2026-02-23 10:00:54.120777+05	1	\N	\N	\N
536	118	50	assigned	2026-02-23 10:00:54.131+05	\N	2026-02-23 10:00:54.13167+05	2026-02-23 10:00:54.13167+05	1	\N	\N	\N
537	118	51	assigned	2026-02-23 10:00:54.133+05	\N	2026-02-23 10:00:54.134018+05	2026-02-23 10:00:54.134018+05	1	\N	\N	\N
538	118	52	assigned	2026-02-23 10:00:54.136+05	\N	2026-02-23 10:00:54.136254+05	2026-02-23 10:00:54.136254+05	1	\N	\N	\N
534	118	48	in_progress	2026-02-23 10:00:54.127+05	\N	2026-02-23 10:00:54.12725+05	2026-02-23 10:00:54.12725+05	1	57	\N	2026-02-23 10:01:08.473+05
\.


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teams (id, name, description, is_active, created_at, updated_at) FROM stdin;
41	Distribution	Distribution team responsible for power distribution networks	t	2025-08-06 12:03:17.942214+05	2025-08-06 12:03:17.942214+05
42	Transmission	Transmission team responsible for power transmission infrastructure	t	2025-08-06 12:03:17.942214+05	2025-08-06 12:03:17.942214+05
44	Generation	Generation team responsible for power generation facilities and responses	t	2025-08-06 12:05:07.413894+05	2025-08-06 12:05:07.413894+05
45	Administrator	Administrative team with full system access and privileges	t	2025-08-13 16:20:00.617+05	2025-08-13 16:20:00.617+05
46	BQPS1	BQPS-I Plant	t	2026-01-12 12:42:29.153455+05	2026-01-12 12:42:29.153455+05
47	BQPS2	BQPS-II Plant	t	2026-01-12 12:42:48.715671+05	2026-01-12 12:42:48.715671+05
48	BQPS3	BQPS-III Plant	t	2026-01-12 12:42:55.689081+05	2026-01-12 12:42:55.689081+05
49	KPC	Korangi Power Complex	t	2026-01-12 12:43:13.380462+05	2026-01-12 12:43:13.380462+05
50	SCADA	Transmission	t	2026-01-12 15:10:16.48298+05	2026-01-12 15:10:16.48298+05
51	TELECOM	Transmission	t	2026-01-12 16:41:06.312017+05	2026-01-12 16:41:06.312017+05
52	GSMP	Transmission	t	2026-01-12 17:11:55.249208+05	2026-01-12 17:11:55.249208+05
53	AMI	Distribution Sub-Department	t	2026-04-09 10:41:51.358999+05	2026-04-09 10:41:51.358999+05
54	Cybersecurity	For Testing	t	2026-04-09 10:42:31.945948+05	2026-04-09 10:42:31.945948+05
\.


--
-- Data for Name: user_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_permissions (id, user_id, permission, created_at) FROM stdin;
1	1	create_users	2025-07-29 12:59:53.432476+05
2	1	edit_users	2025-07-29 12:59:53.432476+05
3	1	delete_users	2025-07-29 12:59:53.432476+05
4	1	manage_permissions	2025-07-29 12:59:53.432476+05
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, email, password_hash, first_name, last_name, role_id, team_id, is_active, last_login, created_at, updated_at, site) FROM stdin;
54	KPC	KPC@email.com	$2b$10$mPU0hz1kmp1yRp2jpdXKHeloqJWXypDwV/1yB80Eu3i.v2IqCPcmO	KPC	team	33	49	t	\N	2026-01-16 12:20:52.69+05	2026-01-16 12:20:52.69+05	\N
57	bqps3	bqps3@email.com	$2b$10$L7neP7ik2Wyd0exrytJvzeTwI.UD/mf2JtSf6sZ/eC1DzM.Ijh3b2	bqps	3	33	48	t	\N	2026-01-19 12:52:37.209+05	2026-01-19 12:52:37.209+05	\N
58	SCADA	scada@email.com	$2b$10$KvRgRPcq0X86oGcYta4euuutTHl.jGWUtuJKqtcPcKim3IUe8nAMW	SCADA	Team	33	50	t	\N	2026-01-19 12:54:19.647+05	2026-01-19 12:54:19.647+05	\N
59	gsmp	gsmp@email.com	$2b$10$KQmk7zr9tQo5AKmS3B37QuOkk1a/Ck5uH2sZ.VlZY4cWGiDSS495e	GSMP	Team	33	52	t	\N	2026-01-19 12:55:24.334+05	2026-01-19 12:55:24.334+05	\N
1	admin	admin@advisorytracker.com	$2b$10$w9W.uV9VvruU0b1btFe65.F1LEjTwGydifxES726QY2yQKQlAP8Dq	System	Administrator	31	45	t	\N	2025-07-28 16:33:22.91657+05	2026-02-03 11:19:50.445+05	\N
61	distribution	distri@email.com	$2b$10$fDLgToADxxGvjkAIAS34NeNZtV6bmlvHm5hLniDl5K0k93A3lbhCe	Distribution	Team	33	41	t	\N	2026-01-19 13:47:27.613+05	2026-02-04 11:10:38.306+05	\N
56	bqps2	bqps2@email.com	$2b$10$XHUOwqkvBW0fFq5eHtuu0Od2AHiPJSW/AAC9vvUGMrdotvfvFEg7i	bqps	2	33	47	t	\N	2026-01-19 12:51:59.48+05	2026-02-04 15:09:45.812+05	\N
60	Telecom	telecom@email.com	$2b$10$j0qRFqPfCMGT8SV5.FF4Te.swhrmGV1oLSNeCvFZsYEMHZR4iQag.	Telecom	Team	33	44	t	\N	2026-01-19 12:56:19.193+05	2026-02-17 10:32:59.729+05	\N
55	bqps1	bqps1@email.com	$2b$10$d2W9EBcjafApjkAwkUP27e7fdfaSP5yJxvQ6sOJBCVIzpoSIA5IMW	bqps	1	33	46	t	\N	2026-01-19 12:49:54.595+05	2026-02-27 08:17:15.087+05	\N
62	Muhib	Muhib@email.com	$2b$10$/bySRbgmQhRBoOSyJM97d.t4GFdido75lGTBZie3w6Tl4yDV4pWKC	Muhinullah	Mir	31	\N	t	\N	2026-03-04 14:31:45.882+05	2026-03-04 14:38:55.969+05	\N
67	AMI	AMI@email.com	$2b$10$holCTgXkL5kuMU0JMeUVme.C6jZw2PsWYm.ibkzgrzCAUl2ttmXRa	AMI	Distri	33	53	t	\N	2026-04-09 12:16:46.218+05	2026-04-09 12:16:46.218+05	\N
\.


--
-- Data for Name: vendors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vendors (id, name, created_at, updated_at) FROM stdin;
1	Kenya Power & Lighting Company	2025-08-06 12:03:18.035759+05	2025-08-06 12:03:18.035759+05
2	Schneider Electric Kenya	2025-08-06 12:03:18.035759+05	2025-08-06 12:03:18.035759+05
3	Siemens Kenya	2025-08-06 12:03:18.035759+05	2025-08-06 12:03:18.035759+05
4	ABB Kenya	2025-08-06 12:03:18.035759+05	2025-08-06 12:03:18.035759+05
5	GE Kenya	2025-08-06 12:03:18.035759+05	2025-08-06 12:03:18.035759+05
\.


--
-- Name: edited_entries_tracking_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.edited_entries_tracking_id_seq', 843, true);


--
-- Name: knex_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.knex_migrations_id_seq', 30, true);


--
-- Name: knex_migrations_lock_index_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.knex_migrations_lock_index_seq', 3, true);


--
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.notifications_id_seq', 4426, true);


--
-- Name: permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.permissions_id_seq', 247, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 6, true);


--
-- Name: role_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_permissions_id_seq', 414, true);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 33, true);


--
-- Name: sheet_entries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sheet_entries_id_seq', 8548, true);


--
-- Name: sheet_responses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sheet_responses_id_seq', 5634, true);


--
-- Name: sheets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sheets_id_seq', 127, true);


--
-- Name: team_sheet_responses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.team_sheet_responses_id_seq', 11, true);


--
-- Name: team_sheets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.team_sheets_id_seq', 639, true);


--
-- Name: teams_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teams_id_seq', 54, true);


--
-- Name: user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_permissions_id_seq', 4, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 69, true);


--
-- Name: vendors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vendors_id_seq', 48, true);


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

\unrestrict m6UIaKjJ4QPoZw6ZeevcB7tKGxECggoeco2YuhOuLWbDVTj4P1WuKPj5C2AT82v

