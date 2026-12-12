---
title: V2CreateViewPreparation
---

# V2CreateViewPreparation Leaf Physical Commands

`V2CreateViewPreparation` is an extension of the [V2ViewPreparation](V2ViewPreparation.md) abstraction for [view-create leaf physical commands](#implementations) in the [Connector API](../connector/index.md) (_V2 data sources_) with a [shared `CREATE`-side execution protocol](#run).

## Implementations

* [CreateV2MetricViewExec](../metric-views/CreateV2MetricViewExec.md)
* [CreateV2ViewExec](CreateV2ViewExec.md)

## Execute Command { #run }

??? note "V2CommandExec"

    ```scala
    run(): Seq[InternalRow]
    ```

    `run` is part of the [V2CommandExec](V2CommandExec.md#run) abstraction.

??? note "Final Method"
    `run` is a Scala **final method** and may not be overridden in [subclasses](#implementations).

    Learn more in the [Scala Language Specification]({{ scala.spec }}/05-classes-and-objects.html#final).

`run`...FIXME
