# MetricView

## Creating Instance

`MetricView` takes the following to be created:

* <span id="version"> Version
* <span id="from"> `FROM` [Source](Source.md)
* <span id="where"> Optional `WHERE` clause
* <span id="select"> `SELECT` columns

`MetricView` is created when:

* `MetricViewBase` is requested to [toCanonical](MetricViewBase.md#toCanonical)

## Table Properties { #getProperties }

```scala
getProperties: Map[String, String]
```

`getProperties` returns the following:

Table Property | Value
-|-
`metric_view.from.type` | [sourceType](Source.md#sourceType) of this [from](MetricView.md#from) source
`metric_view.from.name` | ([AssetSource](AssetSource.md)s only) [Name](AssetSource.md#name)
`metric_view.from.sql` | ([SQLSource](SQLSource.md)s only) [SQL Text](SQLSource.md#sql) (truncated to 1024 characters)
`metric_view.where` | This [where](#where) if defined

---

`getProperties` is used when:

* `CreateMetricViewCommand` is requested to [createMetricViewInSessionCatalog](CreateMetricViewCommand.md#createMetricViewInSessionCatalog)
* `DataSourceV2Strategy` execution planning strategy is requested to [plan a CreateMetricView for execution](../execution-planning-strategies/DataSourceV2Strategy.md#apply)
