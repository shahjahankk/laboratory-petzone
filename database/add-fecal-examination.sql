INSERT INTO lab_test_panels (code, name, description, display_order, is_active)
VALUES ('FECAL_EXAMINATION', 'FECAL EXAMINATION REPORT', 'Structured fecal examination — macroscopic, microscopic and final report', 15, 1)
ON DUPLICATE KEY UPDATE
  name = VALUES(name),
  description = VALUES(description),
  display_order = VALUES(display_order),
  is_active = 1;

INSERT INTO lab_test_parameters (panel_id, code, name, unit, reference_range_dog, reference_range_cat, reference_range, display_order, is_active)
SELECT p.id, 'NOTES', 'Notes', '', '—', '—', '—', 1, 1
FROM lab_test_panels p
WHERE p.code = 'FECAL_EXAMINATION'
  AND NOT EXISTS (
    SELECT 1 FROM lab_test_parameters tp WHERE tp.panel_id = p.id AND tp.code = 'NOTES'
  );
