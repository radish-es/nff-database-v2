```sql test
SELECT * from land
```

{% dropdown id="item" data="test" value_column="land_id" /%}

```sql farm_name
SELECT *
FROM land
WHERE land_id = {{ item }}
```

# {% value data="farm_name" value="name" /%}

{% value data="farm_name" value="description" /%}

