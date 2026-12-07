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
  province_column:
    type: column
    default: province
  page_size:
    type: number
    default: 20
---

{% html variables={ query_name=$data display_column=$display_column id_column=$id_column hectares_column=$hectares_column province_column=$province_column page_size=$page_size } %}
<div id="links"></div>
<div class="pagination">
  <button id="previous-page" type="button">Previous</button>
  <span id="page-status" aria-live="polite"></span>
  <button id="next-page" type="button">Next</button>
</div>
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
  .pagination {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 0.75rem;
    margin-top: 0.75rem;
  }
  .farm {
    padding: 0.75rem;
    border: 1px solid var(--evidence-border);
    border-radius: 0.5rem;
  }
  .farm-verified {
    width: fit-content;
    background: #93bba1;
    border: 1px solid #166534;
    color: black;
    border-radius: 0.5rem;
    padding: 0.15rem;
    font-size: 0.75rem;
    margin-top: 0.5rem;
  }
  .farm-name a {
    color: var(--evidence-foreground);
    text-decoration: none;
  }
  .farm-hectares {
    color: var(--evidence-muted-foreground);
  }
  .farm-province {
    color: var(--evidence-muted-foreground);
  }
</style>
<script>
  const { query_name, display_column, id_column, hectares_column, province_column, page_size } = evidence.variables;
  const pageSize = Math.max(1, Math.floor(Number(page_size) || 20));
  const links = document.getElementById("links");
  const previousButton = document.getElementById("previous-page");
  const nextButton = document.getElementById("next-page");
  const pageStatus = document.getElementById("page-status");
  let rows = [];
  let currentPage = 0;

  function renderPage() {
    const pageCount = Math.ceil(rows.length / pageSize);
    const pageRows = rows.slice(currentPage * pageSize, (currentPage + 1) * pageSize);

    links.replaceChildren(
      ...pageRows.map((row) => {
        const farm = document.createElement("div");
        farm.className = "farm";

        const name = document.createElement("div");
        name.className = "farm-name";

        const link = document.createElement("a");
        link.href = `/farms/item-detail?item=${encodeURIComponent(row[id_column])}`;
        link.textContent = String(row[display_column] ?? "");
        name.append(link);

        const hectares = document.createElement("div");
        hectares.className = "farm-hectares";
        hectares.textContent = `${row[hectares_column] ?? "—"} ha cultivated`;

        const province = document.createElement("div");
        province.className = "farm-province";
        province.textContent = row[province_column] ?? "Province not listed";

        farm.append(name, hectares, province);

        if (row.verified === true) {
          const verified = document.createElement("div");
          verified.className = "farm-verified";
          verified.textContent = "Verified Data";
          farm.append(verified);
        }

        return farm;
      })
    );

    pageStatus.textContent = rows.length ? `Page ${currentPage + 1} of ${pageCount}` : "No farms found";
    previousButton.disabled = currentPage === 0;
    nextButton.disabled = currentPage >= pageCount - 1;
  }

  previousButton.addEventListener("click", () => {
    if (currentPage > 0) {
      currentPage -= 1;
      renderPage();
    }
  });
  nextButton.addEventListener("click", () => {
    if (currentPage < Math.ceil(rows.length / pageSize) - 1) {
      currentPage += 1;
      renderPage();
    }
  });

  async function render() {
    rows = await evidence.query(query_name);
    currentPage = 0;
    renderPage();
  }

  evidence.subscribe(render);
  await render();
  evidence.ready();
</script>
{% /html %}