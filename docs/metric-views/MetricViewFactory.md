# MetricViewFactory

`MetricViewFactory` is used to [serialize](#toYAML) and [deserialize](#fromYAML) [MetricView](MetricView.md)s from and to YAML format.

## Deserialize MetricView { #fromYAML }

```scala
fromYAML(
  yamlContent: String): MetricView
```

`fromYAML`...FIXME

---

`fromYAML` is used when:

* `MetricViewPlanner` is requested to [parseYAML](MetricViewPlanner.md#parseYAML)

## Serialize MetricView { #toYAML }

```scala
toYAML(
  metricView: MetricView): String
```

`toYAML`...FIXME
