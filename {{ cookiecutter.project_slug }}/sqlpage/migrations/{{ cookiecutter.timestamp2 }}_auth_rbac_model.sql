-- Generate user, group and permission model inspired from Django

--
-- Per application (blog, article, backet, etc.) we have one or more table
-- 
CREATE TABLE app.content_type (
	id bigserial NOT NULL,
	app_name varchar(100) NOT NULL,
	app_table varchar(128) NOT NULL,
	CONSTRAINT auth_content_type_pkey PRIMARY KEY (id)
);
CREATE UNIQUE INDEX content_type_uniq ON app.content_type USING btree (app_name, app_table);

--
-- Define one or more permissions per application
--
CREATE TABLE app.auth_permission (
	id bigserial NOT NULL,
	"name" varchar(255) NOT NULL,
	codename varchar(100) NOT NULL,
	content_type_id bigserial NOT NULL,
	CONSTRAINT auth_permission_codename_key UNIQUE (codename),
	CONSTRAINT auth_permission_pkey PRIMARY KEY (id),
	CONSTRAINT auth_permission_content_type_id_fkey FOREIGN KEY (content_type_id) REFERENCES app.content_type(id)
);
CREATE INDEX auth_permission_codename_idx ON app.auth_permission (codename);
CREATE INDEX auth_permission_content_type_id_idx ON app.auth_permission (content_type_id);

--
-- Create the application user table
--
CREATE TABLE app.auth_user (
	id bigserial NOT NULL,
	username varchar(150) NOT NULL,
	first_name varchar(150) NULL,
	last_name varchar(150) NULL,
	email varchar(254) NOT NULL,
    user_password varchar(128) NULL,
    temp_password bool DEFAULT false NOT NULL,
	is_staff bool DEFAULT false NOT NULL,
	is_active bool DEFAULT true NOT NULL,
	date_joined timestamptz DEFAULT timezone('UTC', now()) NOT NULL,
	is_superuser bool DEFAULT false NOT NULL,
    last_login timestamptz NULL,
	CONSTRAINT auth_user_email_key UNIQUE (email),
	CONSTRAINT auth_user_pkey PRIMARY KEY (id),
	CONSTRAINT auth_user_username_key UNIQUE (username)
);
CREATE INDEX auth_user_username_idx ON app.auth_user (username);
CREATE INDEX auth_user_email_idx ON app.auth_user (email);
CREATE INDEX auth_user_user_password_idx ON app.auth_user (user_password);

--
-- Add user's sessions table
--
CREATE TABLE app.auth_sessions (
	id bigserial NOT NULL,
	user_id bigint NOT NULL,
	date_creation timestamptz DEFAULT timezone('UTC', now()) NOT NULL,
    browser_agent text DEFAULT '' NOT NULL,
    client_ip varchar(64) DEFAULT '' NOT NULL,
    session_token varchar(64) NOT NULL,
	CONSTRAINT auth_sessions_pk PRIMARY KEY (id),
    CONSTRAINT auth_sessions_token_uniq UNIQUE (session_token),
	CONSTRAINT auth_sessions_auth_user_fk FOREIGN KEY (user_id) REFERENCES app.auth_user(id) ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE INDEX auth_sessions_date_creation_idx ON app.auth_sessions USING btree (date_creation);
CREATE INDEX auth_sessions_user_id_idx ON app.auth_sessions USING btree (user_id);

--
-- Create the group table
--
CREATE TABLE app.auth_group (
	id bigserial NOT NULL,
	"name" varchar(150) NOT NULL,
    codename varchar(64) NOT NULL,
	CONSTRAINT auth_group_name_key UNIQUE (name),
	CONSTRAINT auth_group_pkey PRIMARY KEY (id)
);
CREATE INDEX auth_group_codename_idx ON app.auth_group (codename);

--
-- Add relation for user and group (Many2Many)
--
CREATE TABLE app.auth_user_group (
	auth_user_id bigint NOT NULL,
	auth_group_id bigint NOT NULL,
	CONSTRAINT auth_user_group_pkey PRIMARY KEY (auth_user_id, auth_group_id),
	CONSTRAINT auth_user_group_group_id_fkey FOREIGN KEY (auth_group_id) REFERENCES app.auth_group(id) ON DELETE CASCADE ON UPDATE CASCADE,
	CONSTRAINT auth_user_group_user_id_fkey FOREIGN KEY (auth_user_id) REFERENCES app.auth_user(id) ON DELETE CASCADE ON UPDATE CASCADE
);

--
-- Add relation between user and permission (Many2Many)
--
CREATE TABLE app.auth_user_perm (
	auth_user_id bigint NOT NULL,
	auth_perm_id bigint NOT NULL,
	CONSTRAINT auth_user_perm_pkey PRIMARY KEY (auth_user_id, auth_perm_id),
	CONSTRAINT auth_user_group_perm_id_fkey FOREIGN KEY (auth_perm_id) REFERENCES app.auth_permission(id) ON DELETE CASCADE ON UPDATE CASCADE,
	CONSTRAINT auth_user_group_user_id_fkey FOREIGN KEY (auth_user_id) REFERENCES app.auth_user(id) ON DELETE CASCADE ON UPDATE CASCADE
);

--
-- Add relation between group and permission
--
CREATE TABLE app.auth_group_perm (
	auth_group_id bigint NOT NULL,
    auth_perm_id bigint NOT NULL,
	CONSTRAINT auth_group_perm_pkey PRIMARY KEY (auth_group_id, auth_perm_id),
	CONSTRAINT auth_group_perm_group_id_fkey FOREIGN KEY (auth_group_id) REFERENCES app.auth_group(id) ON DELETE CASCADE ON UPDATE CASCADE,
	CONSTRAINT auth_group_perm_perm_id_fkey FOREIGN KEY (auth_perm_id) REFERENCES app.auth_permission(id)  ON DELETE CASCADE ON UPDATE CASCADE
);

--
-- Add User Token
--
CREATE TABLE app.auth_user_token (
	id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
	name varchar NOT NULL,
	user_token varchar NOT NULL,
	expired_date timestamptz NULL,
	user_id bigint NOT NULL,
	CONSTRAINT auth_user_token_pk PRIMARY KEY (id),
	CONSTRAINT auth_user_token_auth_user_fk FOREIGN KEY (id) REFERENCES app.auth_user(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED
);

--
-- Add default datas for auth tables 
--
INSERT INTO app.content_type (app_name, app_table) VALUES ('auth', 'content_type'), ('auth', 'auth_permission');

INSERT INTO app.auth_permission ("name", codename, content_type_id)
SELECT 'Can select Content Type', 'can_select_content_type', id FROM app.content_type 
WHERE app_name = 'auth' AND app_table = 'content_type';

INSERT INTO app.auth_permission ("name", codename, content_type_id)
SELECT 'Can insert Content Type', 'can_insert_content_type', id FROM app.content_type 
WHERE app_name = 'auth' AND app_table = 'content_type';

INSERT INTO app.auth_permission ("name", codename, content_type_id)
SELECT 'Can update Content Type', 'can_update_content_type', id FROM app.content_type 
WHERE app_name = 'auth' AND app_table = 'content_type';

INSERT INTO app.auth_permission ("name", codename, content_type_id)
SELECT 'Can delete Content Type', 'can_delete_content_type', id FROM app.content_type 
WHERE app_name = 'auth' AND app_table = 'content_type';

INSERT INTO app.auth_group ("name", codename) VALUES ('Site user', 'site_user'), ('Site Manager', 'site_manager');
INSERT INTO app.auth_group ("name", codename) VALUES ('Content type user', 'content_type_user'), ('Content type Manager', 'content_type_manager');

INSERT INTO app.auth_group_perm (auth_group_id, auth_perm_id)
SELECT g.id, p.id FROM app.auth_group g, app.auth_permission p
WHERE g.codename='site_user' AND p.codename = 'can_select_site';

INSERT INTO app.auth_group_perm (auth_group_id, auth_perm_id)
SELECT g.id, p.id FROM app.auth_group g, app.auth_permission p 
WHERE g.codename='site_manager' AND p.codename in ('can_select_site', 'can_insert_site', 'can_update_site', 'can_delete_site');

INSERT INTO app.auth_group_perm (auth_group_id, auth_perm_id)
SELECT g.id, p.id FROM app.auth_group g, app.auth_permission p
WHERE g.codename='content_type_user' AND p.codename = 'can_select_content_type';

INSERT INTO app.auth_group_perm (auth_group_id, auth_perm_id)
SELECT g.id, p.id FROM app.auth_group g, app.auth_permission p
WHERE g.codename='content_type_manager' AND p.codename in ('can_select_content_type', 'can_insert_content_type', 'can_update_content_type', 'can_delete_content_type');

--
-- Add default datas for site table
--
INSERT INTO app.content_type (app_name, app_table) VALUES ('core', 'site');

INSERT INTO app.auth_permission ("name", codename, content_type_id)
SELECT 'Can select Site', 'can_select_site', id FROM app.content_type 
WHERE app_name = 'core' AND app_table = 'site';

INSERT INTO app.auth_permission ("name", codename, content_type_id)
SELECT 'Can insert Site', 'can_insert_site', id FROM app.content_type 
WHERE app_name = 'core' AND app_table = 'site';

INSERT INTO app.auth_permission ("name", codename, content_type_id)
SELECT 'Can update Site', 'can_update_site', id FROM app.content_type 
WHERE app_name = 'core' AND app_table = 'site';

INSERT INTO app.auth_permission ("name", codename, content_type_id)
SELECT 'Can delete Site', 'can_delete_site', id FROM app.content_type 
WHERE app_name = 'core' AND app_table = 'site';

--
-- Add a default superuser (with default password: admin2025)
-- password have temporary flag, and request to change on the first login
--
INSERT INTO app.auth_user (
    username, first_name, last_name, email,
    user_password,
    temp_password, is_staff, is_active, date_joined, is_superuser)
VALUES(
    '{{ cookiecutter.author_name }}', '', '', '{{ cookiecutter.email }}', 
    '$argon2id$v=19$m=19456,t=2,p=1$HOacUTDNxoVu2LEkG3bGcg$YU5IREuShELDC7efFidl9bj7d3MvmtZRxcNvGPw19pk', 
    true, true, true, now(), true
);