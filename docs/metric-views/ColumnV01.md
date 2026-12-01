# ColumnV01

`ColumnV01` represents [dimensions](MetricViewV01.md#dimensions) and [measures](MetricViewV01.md#measures) in [MetricViewV01](MetricViewV01.md).

`ColumnV01` is a [ColumnBase](ColumnBase.md).

## Creating Instance

`ColumnV01` takes the following to be created:

* <span id="name"> Name
* <span id="expr"> Expression

`ColumnV01` is created when:

* `ColumnV01` is requested to [convert to ColumnV01 from canonical format](#fromCanonical)

## Convert to ColumnV01 from Canonical Format { #fromCanonical }

```scala
fromCanonical(
  canonical: Column): ColumnV01
```

`fromCanonical` creates a new [ColumnV01](#creating-instance) based on the given [Column](Column.md).

`fromCanonical` accepts the followingexpression types:

* [DimensionExpression](DimensionExpression.md)
* [MeasureExpression](MeasureExpression.md)

??? note "IllegalArgumentException"
    `fromCanonical` throws an `IllegalArgumentException` for unsupported expression types:

    ```text
    Unsupported expression type: [className]
    ```

---

`fromCanonical` is used when:

* `MetricViewV01` is requested to [fromCanonical](MetricViewV01.md#fromCanonical)
