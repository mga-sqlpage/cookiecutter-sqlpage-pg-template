# {{ cookiecutter.project_slug }}

This project have been generate with the [Cookiecutter template for SQLPage and PostgreSQL](https://github.com/mga-sqlpage/cookiecutter-sqlpage-pg-template)

## PostgreSQL

Before run the SQLPage program, we need to create the database (and the user if not exists)

### Create the user

```sql
CREATE ROLE {{ cookiecutter.postgresql_user }} WITH LOGIN PASSWORD '{{ cookiecutter.postgresql_pass }}' NOSUPERUSER NOCREATEDB NOCREATEROLE;
``` 

### Create the database

By default since PostgreSQL version 15, database owner do not have create rights on public schema

PostgreSQL Project recommand to not use public schema anaymore.

```sql
CREATE DATABASE {{ cookiecutter.postgresql_name }} OWNER {{ cookiecutter.postgresql_user }} ENCODING UTF8 TEMPLATE template0;
```

and now connect to the database and grant create and usage on public schema

```sql
-- First we remove the public schema
DROP SCHEMA IF EXISTS public;
-- We create a new schema to add table for this template
CREATE SCHEMA IF NOT EXISTS app;
GRANT CREATE, USAGE ON SCHEMA app TO {{ cookiecutter.postgresql_user }};
-- SQLx cannot add the migration table on public schema anymore, we need to create a specific schema
CREATE SCHEMA IF NOT EXISTS sqlx;
GRANT CREATE, USAGE ON SCHEMA sqlx TO {{ cookiecutter.postgresql_user }};
-- for my PG user in this database we need to defined a default search path 
ALTER ROLE {{ cookiecutter.postgresql_user }} IN DATABASE {{ cookiecutter.postgresql_name }} SET search_path TO sqlx;
```

Now the user and database have been created (we can verify with an SQL Editor)

## SQLPage

To run SQLPage on your project, just run 

```shell
sqlpage -d {{ cookiecutter.project_slug }}/sqlpage
```

