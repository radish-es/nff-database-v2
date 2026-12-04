# Welcome to ALTS

```sql test
SELECT 
   *
from land
```
{% table data="test" %}
  {% dimension 
    value="land_id" 
    link="concat('/item-detail?item=', land_id)" 
  /%}
{% /table %}

{% repeat id="item_loop" data="test" column="land_id" %}

{% link_button
  url="/item-detail?item={{ item_loop }}"
  title="View Item Details"
  variant="link"
/%}

{% /repeat %}