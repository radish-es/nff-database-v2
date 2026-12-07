---
title: "Participant Details"
sidebar_position: 2
---

```sql actor_options
SELECT actor_id, name
FROM actors
ORDER BY name
```

### Choose a Participant to View Details

{% dropdown id="actor" data="actor_options" value_column="actor_id" label_column="name" order="name" select_first=true /%}

```sql actor_detail
select a.name as actor_name, CASE WHEN NULLIF(BTRIM(ad.town), '') IS NOT NULL THEN ad.town || ', ' ELSE '' END as town, ad.province as province, COALESCE(to_char(a.date_established, 'YYYY'), '') as date_established, e.name as entity_type, case when a.charitable then 'Yes' else 'No' end as charitable
from actors a
left join public.addresses ad ON a.address = ad.address_id
left join entity e ON a.entity_type = e.entity_id
where actor_id = {{ actor }}
```

# {% value data="actor_detail" value="actor_name" /%}

|  |  |
| --- | --- |
| Location | {% value data="actor_detail" value="town" /%}{% value data="actor_detail" value="province" /%} |
| Entity type | {% value data="actor_detail" value="entity_type" /%} |
| Year established | {% value data="actor_detail" value="date_established" /%} |
| Charitable organization? | {% value data="actor_detail" value="charitable" /%} |

## Land Titles Held

```sql actor_title
select a.name, t.estate as title_type, COALESCE(to_char(t.transfer_date, 'YYYY-MM-DD'), '') as transfer_date, l.name as farm_name, l.land_id as land_id
  from title t
  inner join actors a ON t.actor_id = a.actor_id
  inner join land l ON t.land_id = l.land_id
  where a.actor_id = {{ actor }}
```

{% actor_titles data="actor_title" /%}

## Interests Held

```sql actor_interests
select a.name as actor_name, u.relation as interest_type, COALESCE(to_char(u.transfer_date, 'YYYY-MM-DD'), '') as transfer_date, u.duration as duration, u.terms as terms, l.name as farm_name, l.land_id as land_id
  from uses u
  inner join actors a ON u.transferee = a.actor_id
  inner join land l ON u.land_id = l.land_id
  where a.actor_id = {{ actor }}
  ```

{% actor_interests data="actor_interests" /%}
