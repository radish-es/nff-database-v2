# Welcome to ALTS

```sql test
SELECT
  land_id,
  name,
  hectares_total
FROM land
ORDER BY name
```

{% land_links data="test" display_column="name" id_column="land_id" hectares_column="hectares_total" page_size=20 /%}
