EXECUTE IMMEDIATE $$
DECLARE
  failures INTEGER;
  test_failed EXCEPTION (-20001, 'Unit test failed');
BEGIN
  -- T1: the summary view adds up to the table
  SELECT IFF(
    (SELECT COALESCE(SUM(TOTAL_AMOUNT), 0) FROM BUSINESS_DEV.FINANCE_CI.V_GL_SUMMARY) =
    (SELECT COALESCE(SUM(AMOUNT), 0)       FROM BUSINESS_DEV.FINANCE_CI.GL_LINES), 0, 1)
  INTO :failures;
  IF (failures > 0) THEN RAISE test_failed; END IF;

  -- T2: no duplicate GL line IDs
  SELECT COUNT(*) INTO :failures FROM (
    SELECT GL_LINE_ID FROM BUSINESS_DEV.FINANCE_CI.GL_LINES
    GROUP BY GL_LINE_ID HAVING COUNT(*) > 1);
  IF (failures > 0) THEN RAISE test_failed; END IF;

  -- T3: known answer: account 4000 totals 2050.00 in the test rows
  SELECT IFF(COALESCE(SUM(TOTAL_AMOUNT), 0) = 2050.00, 0, 1) INTO :failures
  FROM BUSINESS_DEV.FINANCE_CI.V_GL_SUMMARY WHERE ACCOUNT_CODE = '4000';
  IF (failures > 0) THEN RAISE test_failed; END IF;

  RETURN 'All unit tests passed';
END;
$$;
