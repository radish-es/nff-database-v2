---
type: component
attributes:
  data:
    type: query
    required: true
  display_column:
    type: column
    required: true
  id_column:
    type: column
    default: land_id
  hectares_column:
    type: column
    default: hectares_cultivated
---

{% html variables={ query_name=$data display_column=$display_column id_column=$id_column hectares_column=$hectares_column } %}
<div id="links"></div>
<style>
  #links {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 0.75rem;
  }
  @media (max-width: 700px) {
    #links {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }
  @media (max-width: 480px) {
    #links {
      grid-template-columns: 1fr;
    }
  }
  .farm {
    padding: 0.75rem;
    border: 1px solid var(--evidence-border);
    border-radius: 0.5rem;
  }
  .farm-name a {
    color: var(--evidence-foreground);
    text-decoration: none;
  }
  .farm-hectares {
    color: var(--evidence-muted-foreground);
  }
</style>
<script>
  const { query_name, display_column, id_column, hectares_column } = evidence.variables;
  const rows = await evidence.query(query_name);

  document.getElementById("links").replaceChildren(
    ...rows.map((row) => {
      const farm = document.createElement("div");
      farm.className = "farm";

      const name = document.createElement("div");
      name.className = "farm-name";

      const link = document.createElement("a");
      link.href = `/item-detail?item=${encodeURIComponent(row[id_column])}`;
      link.textContent = String(row[display_column] ?? "");
      name.append(link);

      const hectares = document.createElement("div");
      hectares.className = "farm-hectares";
      hectares.textContent = `${row[hectares_column] ?? "—"} ha cultivated`;

      farm.append(name, hectares);
      return farm;
    })
  );

  evidence.ready();
</script>
{% /html %}