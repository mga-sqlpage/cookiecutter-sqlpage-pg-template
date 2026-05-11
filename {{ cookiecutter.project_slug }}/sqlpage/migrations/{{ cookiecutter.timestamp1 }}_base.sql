--
-- PostgreSQL do not recommand to use public schema, create a new one call app
--
CREATE SCHEMA IF NOT EXISTS app;

--
-- Add table to manage site 
--
CREATE TABLE app.site (
	id bigserial NOT NULL,
	site_name varchar(64) NOT NULL,
	domain_name varchar(100) NOT NULL,
	CONSTRAINT site_pkey PRIMARY KEY (id)
);
CREATE UNIQUE INDEX site_uniq ON app.site USING btree (domain_name);

INSERT INTO app.site (site_name, domain_name) VALUES ('{{ cookiecutter.project_name }}', '{{ cookiecutter.domain_name }}');