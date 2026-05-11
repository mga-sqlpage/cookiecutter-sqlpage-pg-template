SELECT 'shell' AS component,
    'PostgreSQL love SQLPage' AS title,
    'database' AS icon,
    '/' AS link,
    CASE COALESCE(sqlpage.cookie('padmin_token'), '-')
        WHEN '-' THEN '{"icon": "user", "submenu": [{"title": "Signin", "link": "auth/signin.sql", "icon": "login-2"}, {"title": "Signup", "link": "auth/signup.sql", "icon": "user-plus"}]}'::json
        ELSE '{"icon": "user-circle", "submenu": [{"title": "Logout", "link": "auth/logout.sql", "icon": "logout"}]}'::json
    END AS menu_item,
    'Build with [SQLPage](https://sql-pages.com) and [PostgreSQL](https://postgresql.org) by [Mirounga](https://mirounga.fr)' as footer;

select 
    'hero'    as component,
    'Welcome' as title,
    'Cookiecutter template for SQLPage and PostgreSQL.' as description,
    'https://www.postgresql.org/media/img/misc/banner.jpg' as image,
    'https://github.com/mga-sqlpage/cookiecutter-sqlpage-pg-template' as link,
    'Read Documentation' as link_text;

/*
select
    'card' as component,
    2 as columns;

SELECT 
    'SQLPage' as title,
*/
