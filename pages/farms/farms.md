---
title: ALTS Farms
sidebar_position: 0
---

# ALTS Farms

```sql province_options
SELECT '__all__' AS province, 'All provinces/territories' AS label, 0 AS sort_order
UNION ALL
SELECT DISTINCT ad.province AS province, ad.province AS label, 1 AS sort_order
FROM public.addresses ad
WHERE ad.province IS NOT NULL AND BTRIM(ad.province) <> ''
ORDER BY sort_order, label
```

{% dropdown
    id="province"
    data="province_options"
    value_column="province"
    label_column="label"
    order="sort_order, label"
    select_first=true
    title="Province/Territory"
/%}


```sql land_list
select e.name as entity_type, l.land_id as land_id, l.name as name, l.url, l.hectares_total, l.verified as verified, ad.province as province
from land l
inner join title t on l.land_id = t.land_id
inner join actors a on a.actor_id = t.actor_id 
left join entity e ON a.entity_type = e.entity_id
left join public.addresses ad ON l.address=ad.address_id
WHERE TRUE
[[ AND ({{ province }} = '__all__' OR ad.province = {{ province }}) ]]
ORDER BY l.name
```

```sql land_geo
select l.land_id, l.name, a.longitude as lng, a.latitude as lat
from land l
inner join addresses a on a.address_id = l.address
where a.longitude IS NOT NULL
```

{% tabs %}
	{% tab title="Blocks" icon="info" %}

    {% land_links data="land_list" display_column="name" id_column="land_id" hectares_column="hectares_total" province_column="province" page_size=21 /%}

    {% /tab %}
	{% tab title="Table" icon="menu" %}

		{% table
            data="land_list" page_size=25
        %}
            {% dimension
                value="name"
                sort="asc"
                link="concat('/farms/item-detail?item=', land_id)"
            /%}
            {% dimension
                value="hectares_total"
            /%}
            {% dimension
                value="province"
            /%}
        {% /table %}


	{% /tab %}
    {% tab title="Map" icon="map" %}

    {% custom_map height=700 %}
      const mapLibreModule = await import('https://cdn.jsdelivr.net/npm/maplibre-gl@4.7.1/+esm');
      const maplibregl = mapLibreModule.default ?? mapLibreModule;
      const mapStyle = document.createElement('link');
      mapStyle.rel = 'stylesheet';
      mapStyle.href = 'https://cdn.jsdelivr.net/npm/maplibre-gl@4.7.1/dist/maplibre-gl.css';
      document.head.append(mapStyle);

      const styleFor = (mode) => mode === 'dark'
        ? 'https://tiles.openfreemap.org/styles/dark'
        : 'https://tiles.openfreemap.org/styles/positron';
      const map = new maplibregl.Map({
        container,
        center: [-100, 56],
        zoom: 3,
        style: styleFor(evidence.theme.mode)
      });

      let farms = [];
      const farmFeatures = () => farms.map((row) => ({
        type: 'Feature',
        geometry: {
          type: 'Point',
          coordinates: [Number(row.lng), Number(row.lat)]
        },
        properties: row
      }));
      const openFarmPopup = (event) => {
        const farm = event.features?.[0]?.properties;
        if (!farm) return;

        const link = document.createElement('button');
        link.type = 'button';
        link.textContent = String(farm.name);
        link.addEventListener('click', () => {
          evidence.filters.set('selected_farm', farm.land_id);
        });

        new maplibregl.Popup()
          .setLngLat(event.lngLat)
          .setDOMContent(link)
          .addTo(map);
      };
      const addFarmLayer = () => {
        const data = { type: 'FeatureCollection', features: farmFeatures() };
        const source = map.getSource('farms');
        if (source) {
          source.setData(data);
        } else {
          map.addSource('farms', { type: 'geojson', data });
        }

        if (!map.getLayer('farms')) {
          map.addLayer({
            id: 'farms',
            type: 'circle',
            source: 'farms',
            paint: {
              'circle-radius': 6,
              'circle-color': evidence.theme.mode === 'dark' ? '#fbbf24' : '#2563eb'
            }
          });
        }

        map.off('click', 'farms', openFarmPopup);
        map.on('click', 'farms', openFarmPopup);

        if (evidence.theme.mode === 'dark') {
          for (const layer of map.getStyle().layers) {
            if (layer.type === 'symbol' && layer.id.startsWith('place_')) {
              map.setPaintProperty(layer.id, 'text-color', '#f3f4f6');
              map.setPaintProperty(layer.id, 'text-halo-color', '#141414');
              map.setPaintProperty(layer.id, 'text-halo-width', 1.25);
            }
          }
        }
      };

      map.on('load', async () => {
        farms = await evidence.query('land_geo');
        addFarmLayer();
      });
      evidence.onThemeChange(({ mode }) => {
        map.once('style.load', addFarmLayer);
        map.setStyle(styleFor(mode));
      });

      evidence.onResize(() => map.resize());
      map.on('idle', () => evidence.ready());
    {% /custom_map %}

    {% html %}
    <script>
      evidence.filters.create('selected_farm', null);
      evidence.filters.subscribe(() => {
        const farmId = evidence.filters.get().selected_farm;
        if (farmId !== null && farmId !== undefined && farmId !== '') {
          evidence.navigate(`/farms/item-detail?item=${encodeURIComponent(String(farmId))}`);
        }
      });
      evidence.ready();
    </script>
    {% /html %}

    {% /tab %}
{% /tabs %}