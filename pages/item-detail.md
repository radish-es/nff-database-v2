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

