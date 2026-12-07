---
type: component
attributes:
  data:
    type: query
    required: true
---

{% image
  data=$data
  column="img"
  description_column="name"
  where="img is not null and trim(img) <> ''"
  max_width=200
  align="left"
/%}
