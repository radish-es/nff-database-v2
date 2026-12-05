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

## Land Title

```sql landstitle
  select a.name as title_holder, a.actor_id as actor_id, t.estate as title_type, COALESCE(to_char(t.transfer_date, 'YYYY'), '') as transfer_date, e.name as entity_type
  from title t
  inner join land l ON t.land_id = l.land_id
  inner join actors a ON t.actor_id = a.actor_id
  left join entity e ON a.entity_type = e.entity_id
  where l.land_id = {{ item }}
```

|  |  |
| --- | --- |
| Title holder | {% value data="landstitle" value="title_holder" /%} |
| Title holder entity type | {% value data="landstitle" value="entity_type" /%} |
| Title type| {% value data="landstitle" value="title_type" /%} |
| Title acquired| {% value data="landstitle" value="transfer_date" /%} |

{% html variables={ query_name="landstitle" } %}

<table>
  <tbody>
    <tr>
      <th scope="row">Title holder</th>
      <td id="title-holder"></td>
    </tr>
  </tbody>
</table>

<script>
  const { query_name } = evidence.variables;
  const rows = await evidence.query(query_name);
  const titleHolderCell = document.getElementById("title-holder");

  if (rows.length === 0) {
    titleHolderCell.textContent = "No title holder found";
  } else {
    rows.forEach((row, index) => {
      if (index > 0) {
        titleHolderCell.append(document.createTextNode(", "));
      }

      const link = document.createElement("a");
      link.href = `/actor-detail?actor=${encodeURIComponent(String(row.actor_id))}`;
      link.textContent = String(row.title_holder ?? "");
      titleHolderCell.append(link);
    });
  }

  evidence.ready();
</script>
{% /html %}