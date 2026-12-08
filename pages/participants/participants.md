---
title: "ALTS Participants"
sidebar_position: 1
---

```sql unique_entities
select name as entity_name
from entity
group by entity_name
```

# ALTS Participants

The table below lists all participants in the database, including private, non-governmental, and governmental entities that hold land title and/or a legal interest in at least one ALTS. Click one or more boxes below to filter the results based on type of entity.

```sql actor_list
select a.actor_id as actor_id, a.name as name, ad.province as province, a.charitable as charitable, e.entity_id as entity_id, e.name as entity_type
from actors a
left join public.addresses ad ON a.address = ad.address_id
left join entity e ON a.entity_type = e.entity_id
WHERE
(
    ({{ coop }} AND e.entity_id IN (3, 4))
    OR
    ({{ nonprofit }} AND e.entity_id IN (1, 2))
    OR
    ({{ private }} AND e.entity_id IN (5, 6, 7, 8, 9))
    OR
    ({{ gov }} AND e.entity_id IN (10, 11, 12, 13))
    OR
    (NOT {{ coop }} AND NOT {{ nonprofit }} AND NOT {{ private }} AND NOT {{ gov }})
)
AND (NOT {{ char }} OR a.charitable = true)
```

{% toggle
    id="coop"
    label="Co-operative organizations"
/%}

{% toggle
    id="nonprofit"
    label="Non-profit organizations"
/%}

{% toggle
    id="private"
    label="Private organizations"
/%}

{% toggle
    id="gov"
    label="Governments"
/%}

{% toggle
    id="char"
    label="Registered charity"
/%}


{% table
    data="actor_list" page_size=25
%}
    {% dimension
        value="name"
        sort="asc"
        link="concat('/participants/actor-detail?actor=', actor_id)"
    /%}
    {% dimension
        value="province"
    /%}
    {% dimension
        value="entity_type"
    /%}
{% /table %}