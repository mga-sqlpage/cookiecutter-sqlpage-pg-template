-- The authentication component will stop the execution of the page and redirect the user to the login page if
-- the password is incorrect or if the user does not exist.
SELECT 'authentication' AS component,
    'signin.sql?error' AS link,
    (select user_password from app.auth_user where (username = :username or email = :username) AND is_active = true) AS password_hash,
    :password AS password;

-- lazy detection for https, do not use this with reverse proxy
SET _secure = (SELECT CASE WHEN sqlpage.protocol() = 'https' THEN '1' ELSE '0' END);

-- Uncommand this if you use reverse proxy in production
-- SET _secure = true;

INSERT INTO app.auth_sessions
    (user_id, date_creation, browser_agent, client_ip, session_token)
SELECT 
    id, timezone('UTC', now()), sqlpage.header('user-agent'), 
    coalesce(
        sqlpage.header('x-forwarded-for'),
        sqlpage.header('x-real-ip'),
        sqlpage.client_ip()
    ), sqlpage.random_string(42) 
FROM app.auth_user 
WHERE (username = :username or email = :username)
RETURNING 
    'cookie' AS component,
    'padmin_token' AS name,
    session_token AS value,
    ($_secure)::bool AS secure;

SELECT 
    'cookie' AS component,
    'padmin_username' AS name,
    username AS value,
    ($_secure)::bool AS secure
FROM app.auth_user 
WHERE (username = :username or email = :username);

-- Redirect the user to the root page.
SELECT 'redirect' AS component, '/' AS link;