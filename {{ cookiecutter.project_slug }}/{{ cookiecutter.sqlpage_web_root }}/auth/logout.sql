--
-- We delete the session's token
--
DELETE FROM app.auth_sessions WHERE 
    session_token = sqlpage.cookie('padmin_token');

--
-- Send HTTP header to delete the cookie padmin_token
-- (FYI just send a new cookie with now as expiration date)
--
SELECT
    'cookie' AS component,
    'padmin_token' AS name,
    TRUE AS remove;

SELECT
    'cookie' AS component,
    'padmin_username' AS name,
    TRUE AS remove;

--
-- send cookie and redirect to the root page
--
SELECT
    'redirect' AS component,
    '/' AS link;
