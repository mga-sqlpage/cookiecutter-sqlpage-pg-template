# {{ cookiecutter.project_slug }}

This project have been generate with the [Cookiecutter template for SQLPage and PostgreSQL](https://github.com/mga-sqlpage/cookiecutter-sqlpage-pg-template)

## PostgreSQL

Before run the SQLPage program, we need to create the database (and the user if not exists)

See the [POSTGRESQL](POSTGRESQL) file for the details of commands to execute.

## SQLPage

To run SQLPage on your project, just run 

```shell
sqlpage -d {{ cookiecutter.project_slug }}/sqlpage
```

## Need some help

You can contact the [Mirounga](https://mirounga.fr) Company (The company behind this SQLPage template), we can provide some help to:

- Using SQLPage wit PostgreSQL
- Assist in development (SQL and Templating)
- Production launch
- training user on both part (SQLPage and PostgreSQL)

Assistance can be provide in English or French, use the contact form.