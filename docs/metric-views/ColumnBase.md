# ColumnBase

`ColumnBase` is an [abstraction](#contract) of [columns](#implementations) for metric dimensions and measures that can be [converted to canonical format](#toCanonical).

## Contract

### Name

```scala
name: String
```

### Expression { #expr }

```scala
expr: String
```

## Implementations

* [ColumnV01](ColumnV01.md)

## toCanonical { #toCanonical }

```scala
toCanonical(
  ordinal: Int,
  isDimension: Boolean): Column
```

`toCanonical`...FIXME

---

`toCanonical` is used when:

* `MetricViewBase` is requested to [toCanonical](MetricViewBase.md#toCanonical)
