---
title: ALTS Farms
sidebar_position: 0
---

# ALTS Farms

```sql province_options
SELECT '__all__' AS province, 'All provinces/territories' AS label, 0 AS sort_order
UNION ALL
SELECT DISTINCT ad.province AS province, ad.province AS label, 1 AS sort_order
FROM public.addresses ad
WHERE ad.province IS NOT NULL AND BTRIM(ad.province) <> ''
ORDER BY sort_order, label
```

{% dropdown
    id="province"
    data="province_options"
    value_column="province"
    label_column="label"
    order="sort_order, label"
    select_first=true
    title="Province/Territory"
/%}

```sql land_list
select e.name as entity_type, l.land_id as land_id, l.name as name, l.url, l.hectares_total, l.verified as verified, ad.province as province
from land l
inner join title t on l.land_id = t.land_id
inner join actors a on a.actor_id = t.actor_id 
left join entity e ON a.entity_type = e.entity_id
left join public.addresses ad ON l.address=ad.address_id
WHERE TRUE
[[ AND ({{ province }} = '__all__' OR ad.province = {{ province }}) ]]
ORDER BY l.name
```

{% land_links data="land_list" display_column="name" id_column="land_id" hectares_column="hectares_total" province_column="province" page_size=21 /%}

