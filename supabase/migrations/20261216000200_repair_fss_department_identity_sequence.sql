DO $$
DECLARE
  department_sequence text;
  max_department_id bigint;
  sequence_last_value bigint;
  sequence_is_called boolean;
BEGIN
  LOCK TABLE fss.fss_departments IN ACCESS EXCLUSIVE MODE;

  department_sequence := pg_get_serial_sequence('fss.fss_departments', 'id');
  IF department_sequence IS NULL THEN
    RAISE EXCEPTION 'No identity sequence found for fss.fss_departments.id';
  END IF;

  SELECT COALESCE(MAX(id), 0)
    INTO max_department_id
    FROM fss.fss_departments;

  EXECUTE format(
    'SELECT last_value, is_called FROM %s',
    department_sequence::regclass
  )
    INTO sequence_last_value, sequence_is_called;

  IF max_department_id > sequence_last_value THEN
    PERFORM setval(department_sequence::regclass, max_department_id, true);
  ELSIF sequence_is_called THEN
    PERFORM setval(department_sequence::regclass, sequence_last_value, true);
  ELSE
    PERFORM setval(department_sequence::regclass, sequence_last_value, false);
  END IF;
END
$$;
