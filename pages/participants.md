```sql actor_list
select a.actor_id, a.name, ad.province, e.name as entity_name
from actors a
left join public.addresses ad ON a.address = ad.address_id
left join entity e ON a.entity_type = e.entity_id
order by a.name
```

{% table data="actor_list" %}
  {% dimension
    value="name"
    link="concat('/actor-detail?actor=', actor_id)"
  /%}
  {% dimension value="province" /%}
  {% dimension value="entity_name" /%}
{% /table %}

