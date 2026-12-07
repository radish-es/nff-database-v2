---
title: ALTS Farms
---

# Alternative Land Tenure Systems Knowledge Base

```sql land_list
select e.name as entity_type, l.land_id as land_id, l.name as name, l.url, l.hectares_total, l.verified, ad.province as province, '/alts/farmland/' || l.land_id as link
from land l
inner join title t on l.land_id = t.land_id
inner join actors a on a.actor_id = t.actor_id 
left join entity e ON a.entity_type = e.entity_id
left join public.addresses ad ON l.address=ad.address_id
ORDER BY l.name
```

{% land_links data="land_list" display_column="name" id_column="land_id" hectares_column="hectares_total" province_column="province" page_size=21 /%}

