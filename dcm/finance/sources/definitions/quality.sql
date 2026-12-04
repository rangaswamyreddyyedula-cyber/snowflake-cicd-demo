-- quality.sql: every GL line must have an account code
ATTACH DATA METRIC FUNCTION SNOWFLAKE.CORE.NULL_COUNT
  TO TABLE BUSINESS{{env_suffix}}.{{domain}}.GL_LINES
  ON (ACCOUNT_CODE)
  EXPECTATION {{domain}}_NO_MISSING_ACCOUNT_CODE (VALUE = 0);
