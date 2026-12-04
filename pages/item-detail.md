---
title: "Farms"
---

```sql test
SELECT * from land
ORDER BY name
```

{% dropdown id="item" data="test" value_column="land_id" label_column="name" initial_value=96 /%}

```sql farm_name
SELECT *
FROM land
WHERE land_id = {{ item }}
```

# {% value data="farm_name" value="name" /%}

{% value data="farm_name" value="description" /%}

