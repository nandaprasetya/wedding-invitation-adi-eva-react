-- Update footer logo untuk undangan adi-eva menjadi /assets/img/logo-putu-gede.png
UPDATE invitations
SET
  sections_json = (
    SELECT json_group_array(
      CASE
        WHEN json_extract(value, '$.type') = 'footer'
        THEN json_remove(
          json_set(value, '$.data.logoUrl', '/assets/img/logo-putu-gede.png'),
          '$.data.bgUrl'
        )
        ELSE json(value)
      END
    )
    FROM json_each(invitations.sections_json)
  ),
  updated_at = CURRENT_TIMESTAMP
WHERE slug = 'adi-eva'
  AND json_valid(sections_json);
