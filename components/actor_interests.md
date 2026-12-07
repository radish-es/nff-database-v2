---
type: component
attributes:
  data:
    type: query
    required: true
---

{% html variables={ query_name=$data } %}
<div id="actor-interests"></div>

<style>
  #actor-interests {
    display: grid;
    grid-template-columns: repeat(1, minmax(0, 1fr));
    gap: 0.75rem;
    margin-top: 10px;
  }
  @media (max-width: 700px) {
    #actor-interests {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }
  @media (max-width: 480px) {
    #actor-interests {
      grid-template-columns: 1fr;
    }
  }
  .actor-interest {
    padding: 0.75rem;
    border: 1px solid var(--evidence-border);
    border-radius: 0.5rem;
  }
</style>

<script>
  const container = document.getElementById("actor-interests");

  async function render() {
    const rows = await evidence.query(evidence.variables.query_name);
    container.replaceChildren();

    if (rows.length === 0) {
      container.textContent = "No land interests found";
    } else {
      rows.forEach((row) => {
        const interest = document.createElement("div");
        interest.className = "actor-interest";

        const interestType = document.createElement("div");
        const interestTypeValue = document.createElement("strong");
        interestTypeValue.textContent = String(row.interest_type ?? "");
        interestType.append(interestTypeValue);
        interest.append(interestType);

        const farm = document.createElement("div");
        farm.append(document.createTextNode("Farm: "));
        if (row.land_id != null) {
          const link = document.createElement("a");
          link.href = `/farms/item-detail?item=${encodeURIComponent(String(row.land_id))}`;
          link.textContent = String(row.farm_name ?? "");
          farm.append(link);
        } else {
          farm.append(document.createTextNode(String(row.farm_name ?? "")));
        }
        interest.append(farm);

        [
          ["Transfer date", row.transfer_date],
          ["Duration", row.duration],
          ["Terms", row.terms]
        ].forEach(([label, value]) => {
          if (value == null || String(value).trim() === "") {
            return;
          }

          const field = document.createElement("div");
          field.append(document.createTextNode(`${label}: ${String(value)}`));
          interest.append(field);
        });

        container.append(interest);
      });
    }
  }

  evidence.subscribe(render);
  await render();
  evidence.ready();
</script>
{% /html %}
