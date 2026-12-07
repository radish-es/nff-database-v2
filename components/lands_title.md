---
type: component
attributes:
  data:
    type: query
    required: true
---

{% html variables={ query_name=$data } %}
<div id="lands-title"></div>

<style>
  #lands-title {
    display: grid;
    grid-template-columns: repeat(1, minmax(0, 1fr));
    gap: 0.75rem;
    margin-top: 10px;
  }
  @media (max-width: 700px) {
    #lands-title {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }
  @media (max-width: 480px) {
    #lands-title {
      grid-template-columns: 1fr;
    }
  }
  .land-title {
    padding: 0.75rem;
    border: 1px solid var(--evidence-border);
    border-radius: 0.5rem;
  }
</style>

<script>
  const container = document.getElementById("lands-title");

  async function render() {
    const rows = await evidence.query(evidence.variables.query_name);
    container.replaceChildren();

    if (rows.length === 0) {
      container.textContent = "No land titles found";
    } else {
      rows.forEach((row) => {
        const title = document.createElement("div");
        title.className = "land-title";

        const titleType = document.createElement("div");
        const titleTypeValue = document.createElement("strong");
        titleTypeValue.textContent = String(row.title_type ?? "");
        titleType.append(titleTypeValue);
        title.append(titleType);

        [
          ["Held by", row.interest_holder, row.actor_id, false],
          ["Entity type", row.entity_type, null, true],
          ["Transfer date", row.transfer_date, null, true]
        ].forEach(([label, value, actorId, optional]) => {
          if (optional && (value == null || String(value).trim() === "")) {
            return;
          }

          const field = document.createElement("div");
          field.append(document.createTextNode(`${label}: `));

          if (actorId != null && value != null) {
            const link = document.createElement("a");
            link.href = `/participants/actor-detail?actor=${encodeURIComponent(String(actorId))}`;
            link.textContent = String(value);
            field.append(link);
          } else {
            field.append(document.createTextNode(String(value ?? "")));
          }

          title.append(field);
        });

        container.append(title);
      });
    }
  }

  evidence.subscribe(render);
  await render();
  evidence.ready();
</script>
{% /html %}
