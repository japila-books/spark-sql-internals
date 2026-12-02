---
title: CreateMetricViewCommand
---

# CreateMetricViewCommand Logical Command

`CreateMetricViewCommand` is a [UnaryRunnableCommand](../logical-operators/UnaryRunnableCommand.md) to [create a metric view in the session catalog](#run).

`CreateMetricViewCommand` represents a [CreateMetricView](CreateMetricView.md) on the [session catalog](../connector/catalog/CatalogV2Util.md#isSessionCatalog) at execution.

??? note "CreateMetricViews on Non-Session V2 Catalogs"
    `CreateMetricView`s on non-session v2 catalogs become [CreateV2MetricViewExec](CreateV2MetricViewExec.md) leaf physical commands when [DataSourceV2Strategy](../execution-planning-strategies/DataSourceV2Strategy.md) is executed.

## Creating Instance

`CreateMetricViewCommand` takes the following to be created:

* <span id="child"> Child [logical plan](../logical-operators/LogicalPlan.md)
* <span id="userSpecifiedColumns"> User-specified columns
* <span id="comment"> Comment (optional)
* <span id="properties"> Properties
* <span id="originalText"> Original SQL Text
* <span id="allowExisting"> `allowExisting` flag
* <span id="replace"> `replace` flag

`CreateMetricViewCommand` is created when:

* `ResolveSessionCatalog` logical resolution rule is [executed](../logical-analysis-rules/ResolveSessionCatalog.md#apply) (with a [logical plan](../logical-operators/LogicalPlan.md) with [CreateMetricView](CreateMetricView.md)s with the [session catalog](../connector/catalog/CatalogV2Util.md#isSessionCatalog))

## Execute Command { #run }

??? note "RunnableCommand"

    ```scala
    run(
      sparkSession: SparkSession): Seq[Row]
    ```

    `run` is part of the [RunnableCommand](../logical-operators/RunnableCommand.md#run) abstraction.

`run` [registers a metric view in the session catalog](#createMetricViewInSessionCatalog) when the catalog of this [child logical operator](#child) is the [`spark_catalog` session catalog](../connector/catalog/CatalogV2Util.md#isSessionCatalog).

??? note "SparkException"
    `run` throws a `SparkException` for non-session catalogs:

    ```text
    Failed to resolve identifier for creating metric view
    ```

### Register Metric View in Session Catalog { #createMetricViewInSessionCatalog }

```scala
createMetricViewInSessionCatalog(
  sparkSession: SparkSession,
  resolved: ResolvedIdentifier): Seq[Row]
```

`createMetricViewInSessionCatalog` [prepares a catalog view definition](ViewHelper.md#prepareTable) (as `METRIC_VIEW`) and requests the session catalog to [register it](../SessionCatalog.md#createTable).
