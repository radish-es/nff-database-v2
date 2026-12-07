---
type: component
attributes:
  name_data:
    type: query
    required: true
  url_data:
    type: query
    required: true
---

{% html variables={ name_query=$name_data url_query=$url_data } %}
<div id="farm-heading"></div>

<style>
  #farm-heading {
    font-family: system-ui, sans-serif;
  }
  #farm-heading h1 {
    margin: 0.67em 0;
    font-size: 3rem;
    font-weight: 600;
    line-height: 1.2;
    margin-bottom: 0px;
  }
  #farm-heading a {
    color: inherit;
    text-decoration: none;
  }
  #farm-heading a:hover {
    text-decoration: underline;
  }
</style>

<script>
  const { name_query, url_query } = evidence.variables;
  const container = document.getElementById("farm-heading");
  let renderVersion = 0;

  async function render() {
    const currentVersion = ++renderVersion;
    const [nameRows, urlRows] = await Promise.all([
      evidence.query(name_query),
      evidence.query(url_query)
    ]);

    if (currentVersion !== renderVersion) {
      return;
    }

    const heading = document.createElement("h1");
    const name = nameRows[0]?.name == null ? "" : String(nameRows[0].name);
    const rawUrl = urlRows[0]?.url == null ? "" : String(urlRows[0].url).trim();
    const url = rawUrl !== "" && URL.canParse(rawUrl) ? new URL(rawUrl) : null;

    if (name !== "" && url && (url.protocol === "http:" || url.protocol === "https:")) {
      const link = document.createElement("a");
      link.href = url.href;
      link.target = "_blank";
      link.rel = "noopener noreferrer";
      link.textContent = name;
      heading.append(link);
    } else {
      heading.textContent = name;
    }

    container.replaceChildren(heading);
  }

  evidence.subscribe(render);
  await render();
  evidence.ready();
</script>
{% /html %}
