---
title: DimensionExpression
---

# DimensionExpression Expression

`DimensionExpression` is an [Expression](Expression.md) for scalar values (_dimensions_) in [Metric Views](index.md).

`DimensionExpression` is one of the [two expression types supported in the Metrics View YAML Specification Version 0.1](ColumnV01.md#fromCanonical).

## Creating Instance

`DimensionExpression` takes the following to be created:

* <span id="expr"> Dimension Expression

`DimensionExpression` is created when:

* `ColumnBase` is requested to [toCanonical](ColumnBase.md#toCanonical)
