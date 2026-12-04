-- access.sql: the domain's reader role
DEFINE DATABASE ROLE BUSINESS{{env_suffix}}.{{domain}}_READER;
GRANT USAGE ON SCHEMA BUSINESS{{env_suffix}}.{{domain}}
  TO DATABASE ROLE BUSINESS{{env_suffix}}.{{domain}}_READER;
GRANT SELECT ON VIEW BUSINESS{{env_suffix}}.{{domain}}.V_GL_SUMMARY
  TO DATABASE ROLE BUSINESS{{env_suffix}}.{{domain}}_READER;
