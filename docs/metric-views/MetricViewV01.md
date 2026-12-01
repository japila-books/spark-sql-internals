# MetricViewV01

`MetricViewV01` is used by [MetricViewBase](MetricViewBase.md) to create the version-specific [MetricView](MetricView.md)s from [0.1](MetricView.md#version) canonical format.

`MetricViewV01` is a [MetricViewBase](MetricViewBase.md).

## Creating Instance

`MetricViewV01` takes the following to be created:

* <span id="version"> Version
* <span id="source"> `FROM` Source
* <span id="filter"> `WHERE` Filter (optional)
* <span id="dimensions"> `SELECT` Dimensions ([ColumnV01](ColumnV01.md)s) (optional)
* <span id="measures"> `SELECT` Measures ([ColumnV01](ColumnV01.md)s) (optional)

`MetricViewV01` is created when:

* FIXME

## fromCanonical { #fromCanonical }

```scala
fromCanonical(
  canonical: MetricView): MetricViewV01
```

`fromCanonical` creates a [MetricViewV01](#creating-instance) from the given [MetricView](MetricView.md).

`fromCanonical` uses [ColumnV01](ColumnV01.md) to convert [expression](Column.md#expression)s from [canonical format](ColumnV01.md#fromCanonical).

---

`fromCanonical` is used when:

* FIXME
