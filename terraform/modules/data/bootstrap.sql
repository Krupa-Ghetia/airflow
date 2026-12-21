DO
$$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = :'app_username') THEN
        EXECUTE format('CREATE ROLE %I LOGIN PASSWORD %L', :'app_username', :'app_password');
    ELSE
        EXECUTE format('ALTER ROLE %I LOGIN PASSWORD %L', :'app_username', :'app_password');
    END IF;
END
$$;

GRANT CONNECT ON DATABASE airflow TO :'app_username';
GRANT USAGE, CREATE ON SCHEMA public TO :'app_username';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO :'app_username';
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO :'app_username';

ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT ALL PRIVILEGES ON TABLES TO :'app_username';
ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT ALL PRIVILEGES ON SEQUENCES TO :'app_username';