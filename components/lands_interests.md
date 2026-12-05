---
type: component
attributes:
  data:
    type: query
    required: true
---

{% html variables={ query_name=$data } %}
<div id="lands-interests"></div>

<style>
  #lands-interests {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 0.75rem;
    margin-top: 10px;
  }
  @media (max-width: 700px) {
    #lands-interests {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }
  @media (max-width: 480px) {
    #lands-interests {
      grid-template-columns: 1fr;
    }
  }
  .land-interest {
    padding: 0.75rem;
    border: 1px solid var(--evidence-border);
    border-radius: 0.5rem;
  }
</style>

<script>
  const { query_name } = evidence.variables;
  const rows = await evidence.query(query_name);
  const container = document.getElementById("lands-interests");

  if (rows.length === 0) {
    container.textContent = "No land interests found";
  } else {
    rows.forEach((row) => {
      const interest = document.createElement("div");
      interest.className = "land-interest";

      const relation = document.createElement("div");
      const relationText = document.createElement("strong");
      relationText.textContent = String(row.relation ?? "");
      relation.append(relationText);
      interest.append(relation);

      [
        ["Transferor", row.transferor, row.tfor_id, false],
        ["Transferee", row.transferee, row.tfee_id, false],
        ["Duration", row.duration, null, true],
        ["Transfer date", row.transfer_date, null, true],
        ["Terms", row.terms, null, true]
      ].forEach(([label, value, actorId, optional]) => {
        if (optional && (value == null || String(value).trim() === "")) {
          return;
        }

        const field = document.createElement("div");
        field.append(document.createTextNode(`${label}: `));

        if (actorId != null && value != null) {
          const link = document.createElement("a");
          link.href = `/actor-detail?actor=${encodeURIComponent(String(actorId))}`;
          link.textContent = String(value);
          field.append(link);
        } else {
          field.append(document.createTextNode(String(value ?? "")));
        }

        interest.append(field);
      });

      container.append(interest);
    });
  }

  evidence.ready();
</script>
{% /html %}
