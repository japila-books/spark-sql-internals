---
title: MetricViewPlaceholder
---

# MetricViewPlaceholder Unary Logical Operator

`MetricViewPlaceholder` is a [unary logical operator](../logical-operators/LogicalPlan.md#UnaryNode) that represents a [metric view](index.md) in a logical query plan at read and write execution paths.

`MetricViewPlaceholder` is resolved by [ResolveMetricView](ResolveMetricView.md) logical resolution rule as an [Aggregate](../logical-operators/Aggregate.md) logical operator.

## Creating Instance

`MetricViewPlaceholder` takes the following to be created:

* <span id="metadata"> [CatalogTable](../CatalogTable.md)
* <span id="inputColumns"> `InputColumn`s
* <span id="outputMetrics"> Output Metrics
* <span id="child"> Child [LogicalPlan](../logical-operators/LogicalPlan.md)
* <span id="isCreate"> `isCreate` flag (default: `false`)

`MetricViewPlaceholder` is created when:

* `MetricViewPlanner` is requested to [plan to read a metric view](MetricViewPlanner.md#planRead) and [create a metric view](MetricViewPlanner.md#planWrite)
