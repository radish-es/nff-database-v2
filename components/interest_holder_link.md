---
type: component
attributes:
  data:
    type: query
    required: true
---

{% html variables={ query_name=$data } %}
<style>
  html,
  body,
  #interest-holder-links {
    margin-bottom: 0px;
    margin-top: 5px;
    padding-bottom: 0;
  }
</style>

<h2 id="interest-holder-links">Land Title: </h2>

<script>
  const { query_name } = evidence.variables;
  const rows = await evidence.query(query_name);
  const links = document.getElementById("interest-holder-links");

  if (rows.length === 0) {
    links.textContent = "No interest holders found";
  } else {
    rows.forEach((row, index) => {
      if (index > 0) {
        links.append(document.createTextNode(", "));
      }

      const link = document.createElement("a");
      link.href = `/actor-detail?actor=${encodeURIComponent(String(row.actor_id))}`;
      link.textContent = String(row.interest_holder ?? "");
      links.append(link);
    });
  }

  evidence.ready();
</script>
{% /html %}
