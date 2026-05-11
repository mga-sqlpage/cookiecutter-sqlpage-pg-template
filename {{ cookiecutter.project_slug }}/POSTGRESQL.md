# PostgreSQL Command

This file contains the PostgreSQL instructions to execute before launching the SQLPage program

This file contains sensitive elements that must remain confidential (e.g. password), it was added to the .gitignore file to avoid being versioned, if the repository were to be distributed publicly

## Create the user

If our PostgreSQL user does not exist in our database, we will need to create it

```sql
CREATE ROLE {{ cookiecutter.postgresql_user }} WITH LOGIN PASSWORD '{{ cookiecutter.postgresql_pass }}' NOSUPERUSER NOCREATEDB NOCREATEROLE;
```

Next time if we use the same user we will not need to run this command

## Create the database

If the database does not exists, we nee to create it

```sql
CREATE DATABASE {{ cookiecutter.postgresql_name }} OWNER {{ cookiecutter.postgresql_user }} ENCODING UTF8 TEMPLATE template0;
```

and now connect to the database and grant create and usage on public schema

## Create application schema

Our template use schema app, we need to create it and assign the rights to our {{ cookiecutter.postgresql_user }} user

Now connect to the database and drop public schema (like [PostgreSQL recommandation](https://wiki.postgresql.org/wiki/A_Guide_to_CVE-2018-1058%3A_Protect_Your_Search_Path#Next_Steps:_How_Can_I_Protect_My_Databases.3F))

SQLPage use SQLx to apply database migration, by default it use public schema, we need to force to use another schema (e.g. sqlx)

```sql
-- First we remove the public schema
DROP SCHEMA IF EXISTS public;
-- We create a new schema and give rights to new object on it
CREATE SCHEMA IF NOT EXISTS app;
GRANT CREATE, USAGE ON SCHEMA app TO {{ cookiecutter.postgresql_user }};
-- SQLx cannot add the migration table on public schema anymore, we need to create a specific schema
CREATE SCHEMA IF NOT EXISTS sqlx;
GRANT CREATE, USAGE ON SCHEMA sqlx TO {{ cookiecutter.postgresql_user }};
-- for my PG user in this database we need to defined a default search path 
ALTER ROLE {{ cookiecutter.postgresql_user }} IN DATABASE {{ cookiecutter.postgresql_name }} SET search_path TO sqlx;
```

We use the timestamptz type, in order to avoid different date manipulation, we can set the timezone to UTC (see this [blog article](https://justatheory.com/2012/04/postgres-use-timestamptz/) for explanation)

We can choose global parameter for the database or only for {{ cookiecutter.postgresql_user }} user

```sql
-- Global parameter for all users
ALTER DATABASE {{ cookiecutter.postgresql_name }} SET TIMEZONE TO 'UTC';

-- UTC only for user {{ cookiecutter.postgresql_user }}
ALTER ROLE {{ cookiecutter.postgresql_user }} IN DATABASE {{ cookiecutter.postgresql_name }} SET TIMEZONE TO 'UTC';
```

Now the user and database have been created (we can verify with an SQL Editor)

