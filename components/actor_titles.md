---
type: component
attributes:
  data:
    type: query
    required: true
---

{% html variables={ query_name=$data } %}
<div id="actor-titles"></div>

<style>
  #actor-titles {
    display: grid;
    grid-template-columns: repeat(1, minmax(0, 1fr));
    gap: 0.75rem;
    margin-top: 10px;
  }
  @media (max-width: 700px) {
    #actor-titles {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }
  @media (max-width: 480px) {
    #actor-titles {
      grid-template-columns: 1fr;
    }
  }
  .actor-title {
    padding: 0.75rem;
    border: 1px solid var(--evidence-border);
    border-radius: 0.5rem;
  }
</style>

<script>
  const container = document.getElementById("actor-titles");

  async function render() {
    const rows = await evidence.query(evidence.variables.query_name);
    container.replaceChildren();

    if (rows.length === 0) {
      container.textContent = "No land titles found";
    } else {
      rows.forEach((row) => {
        const title = document.createElement("div");
        title.className = "actor-title";

        const titleType = document.createElement("div");
        const titleTypeValue = document.createElement("strong");
        titleTypeValue.textContent = String(row.title_type ?? "");
        titleType.append(titleTypeValue);
        title.append(titleType);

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
        title.append(farm);

        const transferDate = row.transfer_date == null ? "" : String(row.transfer_date).trim();
        if (transferDate !== "" && transferDate !== "-") {
          const date = document.createElement("div");
          date.append(document.createTextNode(`Transfer date: ${transferDate}`));
          title.append(date);
        }

        container.append(title);
      });
    }
  }

  evidence.subscribe(render);
  await render();
  evidence.ready();
</script>
{% /html %}
