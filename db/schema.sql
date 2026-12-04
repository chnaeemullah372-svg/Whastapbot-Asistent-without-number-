--
-- PostgreSQL database dump
--

\restrict 0NLe8NVY2QxwiDEgjVUr5Tsi4GtN0vYSJ7BOv1f4vOiBOadlD5v6GZqeIzJuToJ

-- Dumped from database version 15.18
-- Dumped by pg_dump version 15.18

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
-- Name: admin_users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.admin_users (
    id integer NOT NULL,
    username text NOT NULL,
    password_hash text NOT NULL,
    whatsapp_number text,
    wa_mode text DEFAULT 'number'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: admin_users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.admin_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: admin_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.admin_users_id_seq OWNED BY public.admin_users.id;


--
-- Name: app_backups; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.app_backups (
    id integer NOT NULL,
    filename text NOT NULL,
    size_bytes integer DEFAULT 0 NOT NULL,
    chat_count integer DEFAULT 0 NOT NULL,
    message_count integer DEFAULT 0 NOT NULL,
    payload text NOT NULL,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: app_backups_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.app_backups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: app_backups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.app_backups_id_seq OWNED BY public.app_backups.id;


--
-- Name: app_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.app_logs (
    id integer NOT NULL,
    level text DEFAULT 'info'::text NOT NULL,
    source text DEFAULT 'system'::text NOT NULL,
    message text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: app_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.app_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: app_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.app_logs_id_seq OWNED BY public.app_logs.id;


--
-- Name: app_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.app_settings (
    id integer DEFAULT 1 NOT NULL,
    notifications boolean DEFAULT true NOT NULL,
    auto_backup boolean DEFAULT false NOT NULL,
    backup_schedule text DEFAULT 'daily'::text NOT NULL,
    theme text DEFAULT 'dark'::text NOT NULL,
    language text DEFAULT 'English'::text NOT NULL,
    pairing_brand_code text DEFAULT 'HASANALI'::text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: articles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.articles (
    id integer NOT NULL,
    title text NOT NULL,
    summary text NOT NULL,
    content text,
    category text NOT NULL,
    image_url text,
    published_at timestamp with time zone DEFAULT now() NOT NULL,
    is_featured boolean DEFAULT false NOT NULL,
    is_trending boolean DEFAULT false NOT NULL,
    view_count integer DEFAULT 0 NOT NULL
);


--
-- Name: articles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.articles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: articles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.articles_id_seq OWNED BY public.articles.id;


--
-- Name: chat_messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chat_messages (
    id integer NOT NULL,
    session_id text NOT NULL,
    content text NOT NULL,
    sender text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    is_read boolean DEFAULT false NOT NULL,
    wa_message_id text,
    wa_status smallint DEFAULT 0 NOT NULL,
    quoted_message_id integer,
    quoted_text text,
    quoted_wa_id text
);


--
-- Name: chat_messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.chat_messages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: chat_messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.chat_messages_id_seq OWNED BY public.chat_messages.id;


--
-- Name: chat_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chat_sessions (
    id text NOT NULL,
    user_name text NOT NULL,
    user_phone text,
    status text DEFAULT 'open'::text NOT NULL,
    owner_user_id integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_message text,
    unread_count integer DEFAULT 0 NOT NULL
);


--
-- Name: media_files; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.media_files (
    id integer NOT NULL,
    filename text NOT NULL,
    original_name text NOT NULL,
    mime_type text NOT NULL,
    size text NOT NULL,
    url text NOT NULL,
    uploaded_by integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: media_files_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.media_files_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: media_files_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.media_files_id_seq OWNED BY public.media_files.id;


--
-- Name: media_files_uploaded_by_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.media_files_uploaded_by_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: media_files_uploaded_by_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.media_files_uploaded_by_seq OWNED BY public.media_files.uploaded_by;


--
-- Name: panel_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.panel_user (
    id integer NOT NULL,
    username text NOT NULL,
    password_hash text NOT NULL,
    password_plain text NOT NULL,
    approved boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    approved_at timestamp with time zone
);


--
-- Name: panel_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.panel_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: panel_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.panel_user_id_seq OWNED BY public.panel_user.id;


--
-- Name: wa_accounts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wa_accounts (
    phone text NOT NULL,
    name text,
    first_connected_at timestamp with time zone DEFAULT now() NOT NULL,
    last_connected_at timestamp with time zone DEFAULT now() NOT NULL,
    connect_count integer DEFAULT 1 NOT NULL,
    id integer NOT NULL,
    user_id integer DEFAULT 1 NOT NULL
);


--
-- Name: wa_accounts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wa_accounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: wa_accounts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wa_accounts_id_seq OWNED BY public.wa_accounts.id;


--
-- Name: wa_call_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wa_call_logs (
    id integer NOT NULL,
    call_id text NOT NULL,
    jid text NOT NULL,
    phone text NOT NULL,
    name text,
    account_phone text,
    outgoing boolean DEFAULT false NOT NULL,
    is_video boolean DEFAULT false NOT NULL,
    is_group boolean DEFAULT false NOT NULL,
    outcome text DEFAULT 'incoming'::text NOT NULL,
    raw_status text,
    ts bigint DEFAULT 0 NOT NULL,
    duration_sec integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    user_id integer DEFAULT 1 NOT NULL,
    session_id integer
);


--
-- Name: wa_call_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wa_call_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: wa_call_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wa_call_logs_id_seq OWNED BY public.wa_call_logs.id;


--
-- Name: wa_chats; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wa_chats (
    jid text NOT NULL,
    phone text NOT NULL,
    name text,
    last_msg text DEFAULT ''::text NOT NULL,
    last_msg_ts bigint DEFAULT 0 NOT NULL,
    unread integer DEFAULT 0 NOT NULL,
    account_phone text,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id integer NOT NULL,
    user_id integer DEFAULT 1 NOT NULL,
    avatar_url text,
    pinned boolean DEFAULT false NOT NULL,
    muted boolean DEFAULT false NOT NULL,
    archived boolean DEFAULT false NOT NULL,
    deleted_for_me boolean DEFAULT false NOT NULL
);


--
-- Name: wa_chats_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wa_chats_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: wa_chats_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wa_chats_id_seq OWNED BY public.wa_chats.id;


--
-- Name: wa_message_reactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wa_message_reactions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    wa_message_id text NOT NULL,
    reactor_jid text NOT NULL,
    emoji text DEFAULT ''::text NOT NULL,
    ts bigint DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: wa_message_reactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wa_message_reactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: wa_message_reactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wa_message_reactions_id_seq OWNED BY public.wa_message_reactions.id;


--
-- Name: wa_messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wa_messages (
    id integer NOT NULL,
    wa_message_id text NOT NULL,
    jid text NOT NULL,
    text text DEFAULT ''::text NOT NULL,
    from_me boolean DEFAULT false NOT NULL,
    ts bigint DEFAULT 0 NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    deleted boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    quoted_text text,
    quoted_id text,
    media text,
    media_mime text,
    media_kind text,
    file_name text,
    participant text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_id integer DEFAULT 1 NOT NULL,
    edited boolean DEFAULT false NOT NULL,
    starred boolean DEFAULT false NOT NULL,
    hidden_for_me boolean DEFAULT false NOT NULL,
    view_once boolean DEFAULT false NOT NULL,
    link_preview_url text,
    link_preview_title text,
    link_preview_description text,
    link_preview_thumb text,
    ephemeral boolean DEFAULT false NOT NULL,
    session_id integer
);


--
-- Name: wa_messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wa_messages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: wa_messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wa_messages_id_seq OWNED BY public.wa_messages.id;


--
-- Name: wa_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wa_sessions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    phone text NOT NULL,
    connected_at timestamp with time zone DEFAULT now() NOT NULL,
    disconnected_at timestamp with time zone
);


--
-- Name: wa_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wa_sessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: wa_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wa_sessions_id_seq OWNED BY public.wa_sessions.id;


--
-- Name: admin_users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admin_users ALTER COLUMN id SET DEFAULT nextval('public.admin_users_id_seq'::regclass);


--
-- Name: app_backups id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_backups ALTER COLUMN id SET DEFAULT nextval('public.app_backups_id_seq'::regclass);


--
-- Name: app_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_logs ALTER COLUMN id SET DEFAULT nextval('public.app_logs_id_seq'::regclass);


--
-- Name: articles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.articles ALTER COLUMN id SET DEFAULT nextval('public.articles_id_seq'::regclass);


--
-- Name: chat_messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_messages ALTER COLUMN id SET DEFAULT nextval('public.chat_messages_id_seq'::regclass);


--
-- Name: media_files id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.media_files ALTER COLUMN id SET DEFAULT nextval('public.media_files_id_seq'::regclass);


--
-- Name: media_files uploaded_by; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.media_files ALTER COLUMN uploaded_by SET DEFAULT nextval('public.media_files_uploaded_by_seq'::regclass);


--
-- Name: panel_user id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.panel_user ALTER COLUMN id SET DEFAULT nextval('public.panel_user_id_seq'::regclass);


--
-- Name: wa_accounts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_accounts ALTER COLUMN id SET DEFAULT nextval('public.wa_accounts_id_seq'::regclass);


--
-- Name: wa_call_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_call_logs ALTER COLUMN id SET DEFAULT nextval('public.wa_call_logs_id_seq'::regclass);


--
-- Name: wa_chats id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_chats ALTER COLUMN id SET DEFAULT nextval('public.wa_chats_id_seq'::regclass);


--
-- Name: wa_message_reactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_message_reactions ALTER COLUMN id SET DEFAULT nextval('public.wa_message_reactions_id_seq'::regclass);


--
-- Name: wa_messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_messages ALTER COLUMN id SET DEFAULT nextval('public.wa_messages_id_seq'::regclass);


--
-- Name: wa_sessions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_sessions ALTER COLUMN id SET DEFAULT nextval('public.wa_sessions_id_seq'::regclass);


--
-- Name: admin_users admin_users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_pkey PRIMARY KEY (id);


--
-- Name: admin_users admin_users_username_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_username_unique UNIQUE (username);


--
-- Name: app_backups app_backups_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_backups
    ADD CONSTRAINT app_backups_pkey PRIMARY KEY (id);


--
-- Name: app_logs app_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_logs
    ADD CONSTRAINT app_logs_pkey PRIMARY KEY (id);


--
-- Name: app_settings app_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_settings
    ADD CONSTRAINT app_settings_pkey PRIMARY KEY (id);


--
-- Name: articles articles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.articles
    ADD CONSTRAINT articles_pkey PRIMARY KEY (id);


--
-- Name: chat_messages chat_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_messages
    ADD CONSTRAINT chat_messages_pkey PRIMARY KEY (id);


--
-- Name: chat_sessions chat_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_sessions
    ADD CONSTRAINT chat_sessions_pkey PRIMARY KEY (id);


--
-- Name: media_files media_files_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.media_files
    ADD CONSTRAINT media_files_pkey PRIMARY KEY (id);


--
-- Name: panel_user panel_user_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.panel_user
    ADD CONSTRAINT panel_user_pkey PRIMARY KEY (id);


--
-- Name: panel_user panel_user_username_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.panel_user
    ADD CONSTRAINT panel_user_username_unique UNIQUE (username);


--
-- Name: wa_accounts wa_accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_accounts
    ADD CONSTRAINT wa_accounts_pkey PRIMARY KEY (id);


--
-- Name: wa_call_logs wa_call_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_call_logs
    ADD CONSTRAINT wa_call_logs_pkey PRIMARY KEY (id);


--
-- Name: wa_chats wa_chats_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_chats
    ADD CONSTRAINT wa_chats_pkey PRIMARY KEY (id);


--
-- Name: wa_message_reactions wa_message_reactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_message_reactions
    ADD CONSTRAINT wa_message_reactions_pkey PRIMARY KEY (id);


--
-- Name: wa_messages wa_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_messages
    ADD CONSTRAINT wa_messages_pkey PRIMARY KEY (id);


--
-- Name: wa_sessions wa_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wa_sessions
    ADD CONSTRAINT wa_sessions_pkey PRIMARY KEY (id);


--
-- Name: wa_accounts_user_phone_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX wa_accounts_user_phone_uq ON public.wa_accounts USING btree (user_id, phone);


--
-- Name: wa_call_logs_user_call_id_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX wa_call_logs_user_call_id_uq ON public.wa_call_logs USING btree (user_id, call_id);


--
-- Name: wa_chats_user_jid_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX wa_chats_user_jid_uq ON public.wa_chats USING btree (user_id, jid);


--
-- Name: wa_messages_user_msgid_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX wa_messages_user_msgid_uq ON public.wa_messages USING btree (user_id, wa_message_id);


--
-- Name: wa_msg_reaction_uq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX wa_msg_reaction_uq ON public.wa_message_reactions USING btree (user_id, wa_message_id, reactor_jid);


--
-- Name: chat_messages chat_messages_session_id_chat_sessions_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_messages
    ADD CONSTRAINT chat_messages_session_id_chat_sessions_id_fk FOREIGN KEY (session_id) REFERENCES public.chat_sessions(id);


--
-- Name: chat_sessions chat_sessions_owner_user_id_admin_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_sessions
    ADD CONSTRAINT chat_sessions_owner_user_id_admin_users_id_fk FOREIGN KEY (owner_user_id) REFERENCES public.admin_users(id);


--
-- PostgreSQL database dump complete
--

\unrestrict 0NLe8NVY2QxwiDEgjVUr5Tsi4GtN0vYSJ7BOv1f4vOiBOadlD5v6GZqeIzJuToJ

