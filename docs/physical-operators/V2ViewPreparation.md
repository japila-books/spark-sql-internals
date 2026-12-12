---
title: V2ViewPreparation
---

# V2ViewPreparation Physical Operators

`V2ViewPreparation` is an [extension](#contract) of the `LeafV2CommandExec` abstraction for [leaf physical commands](#implementations) for v2 `CREATE VIEW`s SQL commands with optional [view dependencies](#viewDependencies).

## Contract (Subset)

### View Dependencies { #viewDependencies }

```scala
viewDependencies: Option[DependencyList]
```

Optional [view dependencies](../connector/catalog/DependencyList.md)

See:

* [CreateV2MetricViewExec](../metric-views/CreateV2MetricViewExec.md#viewDependencies)

## Implementations

* [V2AlterViewPreparation](V2AlterViewPreparation.md)
* [V2CreateViewPreparation](V2CreateViewPreparation.md)
