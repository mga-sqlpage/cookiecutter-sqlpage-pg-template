# Cookiecutter SQLPage template

Powered by [Cookiecutter](https://github.com/cookiecutter/cookiecutter), Cookiecutter SQLPage is a template for jumpstarting
production-ready SQLPage projects quickly with PostgreSQL as database.

The rights system is inspired from django project.

## Features

- Designed for [PostgreSQL](https://www.postgresql.org/)
- Support PostgreSQL versions 13, 14, 15, 16, 17

## Installation

To use this template you need to install [cookiecutter](https://cookiecutter.readthedocs.io/en/stable/index.html)

I recommand to use [uv](https://docs.astral.sh/uv) to install cookiecutter as tool, cookiecutter is available on PATH

```shell
uv tool install cookiecutter
```

Now cookiecutter is available on the shell

```shell
cookiecutter --version
```

## Development

In order to improve this cookiecutter repository, first please create an issue an explain 
your improvement or feature (Be careful, only relate with SQLPage and PostgreSQL database)

And after you can submit a Pull Request, 

## Template variables

# Documentation of the `cookiecutter.json` file keys

## `project_name`
- **Description**: The name of the project.
- **Default value**: "My SQLPage Project"

## `project_slug`
- **Description**: Use to create the root folder, by default it use the project name.
- **Calculated value**: `{{ cookiecutter.project_name.lower()|replace(' ', '_')|replace('-', '_')|replace('.', '_')|trim() }}`

## `description`
- **Description**: A short description of the project.
- **Default value**: "Behold My SQLPage Project!"

## `author_name`
- **Description**: The name of the author of the project.
- **Default value**: "Anonymous"

## `domain_name`
- **Description**: The domain name of the project.
- **Default value**: "example.com"

## `email`
- **Description**: The email address of the author of the project.
- **Calculated value**: `{{ cookiecutter.author_name.lower() | trim() |replace(' ', '-') }}@{{ cookiecutter.domain_name.lower() | trim() }}`

## `version`
- **Description**: The version of the project.
- **Default value**: "0.1.0"

## `open_source_license`
- **Description**: The open source license of the project.
- **Possible values**:
  - "MIT"
  - "BSD"
  - "GPLv3"
  - "Apache Software License 2.0"
  - "Not open source"

## `timezone`
- **Description**: The timezone of the project.
- **Default value**: "UTC"

## `postgresql_host`
- **Description**: The host of the PostgreSQL database.
- **Default value**: "127.0.0.1"

## `postgresql_port`
- **Description**: The port of the PostgreSQL database.
- **Default value**: "5432"

## `postgresql_name`
- **Description**: The name of the PostgreSQL database.
- **Calculated value**: `{{ cookiecutter.project_slug }}`

## `postgresql_user`
- **Description**: The user of the PostgreSQL database.
- **Calculated value**: `{{ cookiecutter.author_name.lower() | trim() |replace(' ', '-') }}`

## `postgresql_pass`
- **Description**: The password of the PostgreSQL database.
- **Calculated value**: `{{ cookiecutter.author_name.lower() | trim() |replace(' ', '-') }}2025`

## `sqlpage_listen_on`
- **Description**: The address and port on which SQLPage will listen.
- **Default value**: "localhost:8080"

## `sqlpage_web_root`
- **Description**: The web root of SQLPage.
- **Default value**: "www"

