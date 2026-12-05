---
title: "Farms"
---

```sql test
SELECT * from land
ORDER BY name
```

{% dropdown id="item" data="test" value_column="land_id" label_column="name" order="name" initial_value=96 /%}

```sql farm_get
SELECT *
FROM land
WHERE land_id = {{ item }}
```

# {% value data="farm_get" value="name" /%}

{% value data="farm_get" value="description" /%}

## Farm Characteristics

```sql farm_characteristics
SELECT
  a.town,
  a.province,
  l.hectares_total,
  l.hectares_cultivated,
  l.url
FROM land l
LEFT JOIN public.addresses a ON l.address = a.address_id
WHERE l.land_id = {{ item }}
```

```sql land_uses
select STRING_AGG(u.use, ', ') as "uses"
  from landuses u
  inner join landuse_assign la on u.landuse_id = la.landuse_id
  inner join land l on la.land_id = l.land_id
  where l.land_id = {{ item }}
```

|  |  |
| --- | --- |
| Town | {% value data="farm_characteristics" value="town" /%} |
| Province | {% value data="farm_characteristics" value="province" /%} |
| Total hectares | {% value data="farm_characteristics" value="max(hectares_total)" /%} |
| Cultivated hectares | {% value data="farm_characteristics" value="max(hectares_cultivated)" /%} |
| Land uses | {% value data="land_uses" value="uses" /%} |
| URL | {% value data="farm_characteristics" value="url" /%} |

```sql landstitle
  select a.name as interest_holder, a.actor_id as actor_id, t.estate as title_type, COALESCE(to_char(t.transfer_date, 'YYYY'), '') as transfer_date, e.name as entity_type
  from title t
  inner join land l ON t.land_id = l.land_id
  inner join actors a ON t.actor_id = a.actor_id
  left join entity e ON a.entity_type = e.entity_id
  where l.land_id = {{ item }}
```

{% interest_holder_link data="landstitle" /%}

|  |  |
| --- | --- |
| Entity type | {% value data="landstitle" value="entity_type" /%} |
| Title type| {% value data="landstitle" value="title_type" /%} |
| Title acquired| {% value data="landstitle" value="transfer_date" /%} |

```sql landsinterests
  select tfor.name as transferor, tfee.name as transferee, u.relation, u.duration, COALESCE(to_char(u.transfer_date, 'YYYY'), '') as transfer_date, u.terms, e.name as entity_type, u.transferor as tfor_id, u.transferee as tfee_id
  from uses u
  left join actors tfor on u.transferor = tfor.actor_id
  left join actors tfee on u.transferee = tfee.actor_id
  left join entity e on tfee.entity_type = e.entity_id
  where u.land_id = {{ item }}
```

## Land Interests

{% lands_interests data="landsinterests" /%}

