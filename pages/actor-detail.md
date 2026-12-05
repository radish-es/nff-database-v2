---
title: "Actor"
---

```sql actor_options
SELECT actor_id, name
FROM actors
ORDER BY name
```

{% dropdown id="actor" data="actor_options" value_column="actor_id" label_column="name" order="name" select_first=true /%}

```sql actor_detail
SELECT a.name, ad.province, e.name AS entity_name
FROM actors a
LEFT JOIN public.addresses ad ON a.address = ad.address_id
LEFT JOIN entity e ON a.entity_type = e.entity_id
WHERE a.actor_id = {{ actor }}
```

## Actor Details

{% table data="actor_detail" %}
  {% dimension value="name" /%}
  {% dimension value="province" /%}
  {% dimension value="entity_name" /%}
{% /table %}
