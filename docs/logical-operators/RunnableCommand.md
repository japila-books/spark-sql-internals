---
title: RunnableCommand
---

# RunnableCommand Logical Operators

`RunnableCommand` is an [extension](#contract) of the [Command](Command.md) abstraction for [logical commands](#implementations) that can be [executed](#run) for side effects.

## Contract

### Execute Command { #run }

```scala
run(
  sparkSession: SparkSession): Seq[Row]
```

Executes the command for side effects (possibly giving [Row](../Row.md) back with the result)

See:

* [CreateViewCommand](CreateViewCommand.md#run)
* [CreateMetricViewCommand](../metric-views/CreateMetricViewCommand.md#run)

Used when:

* [ExecutedCommandExec](../physical-operators/ExecutedCommandExec.md) leaf physical operator is executed (and [caches the result](../physical-operators/ExecutedCommandExec.md#sideEffectResult))

## Implementations

* `AlterViewAsCommand`
* [CreateViewCommand](CreateViewCommand.md)
* [ExplainCommand](ExplainCommand.md)
* [LeafRunnableCommand](LeafRunnableCommand.md)
* [UnaryRunnableCommand](UnaryRunnableCommand.md)

## Query Planning

`RunnableCommand` logical operators are resolved to [ExecutedCommandExec](../physical-operators/ExecutedCommandExec.md) physical operators in [BasicOperators](../execution-planning-strategies/BasicOperators.md#RunnableCommand) execution planning strategy.

## Performance Metrics { #metrics }

```scala
metrics: Map[String, SQLMetric]
```

[Performance metrics](../SQLMetric.md)

`metrics` is empty by default.

??? note "Lazy Value"
    `metrics` is a Scala **lazy value** to guarantee that the code to initialize it is executed once only (when accessed for the first time) and cached afterwards.

---

`metrics` is used when:

* [ExecutedCommandExec](../physical-operators/ExecutedCommandExec.md) leaf physical operator is executed (and requested for [performance metrics](../physical-operators/ExecutedCommandExec.md#metrics))
