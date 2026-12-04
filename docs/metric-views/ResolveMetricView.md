---
title: ResolveMetricView
---

# ResolveMetricView Extended Logical Resolution Rule

`ResolveMetricView` is a logical resolution rule ([Rule[LogicalPlan]](../catalyst/Rule.md)) that [resolves `MetricViewPlaceholder`s in a logical query plan](#apply).

`ResolveMetricView` is one of the [extended resolution rules](../Analyzer.md#extendedResolutionRules) of the [Logical Analyzer](../Analyzer.md)s of [HiveSessionStateBuilder](../hive/HiveSessionStateBuilder.md) and [BaseSessionStateBuilder](../BaseSessionStateBuilder.md).

## Creating Instance

`ResolveMetricView` takes the following to be created:

* <span id="session"> [SparkSession](../SparkSession.md)

`ResolveMetricView` is created when:

* `HiveSessionStateBuilder` is requested for the [extendedResolutionRules](../hive/HiveSessionStateBuilder.md#extendedResolutionRules)
* `BaseSessionStateBuilder` is requested for the [Analyzer](../BaseSessionStateBuilder.md#analyzer) (and the [extendedResolutionRules](../BaseSessionStateBuilder.md#extendedResolutionRules))

## Execute Rule { #apply }

??? note "Rule"

    ```scala
    apply(
      plan: LogicalPlan): LogicalPlan
    ```

    `apply` is part of the [Rule](../catalyst/Rule.md#apply) abstraction.

??? note "METRIC_VIEW_PLACEHOLDER Tree Pattern Only"
    `apply` handles [LogicalPlan](../logical-operators/LogicalPlan.md)s with [METRIC_VIEW_PLACEHOLDER](../catalyst/TreePattern.md#METRIC_VIEW_PLACEHOLDER) tree pattern.

`apply` traverses the given [LogicalPlan](../logical-operators/LogicalPlan.md) to resolve [MetricViewPlaceholder](MetricViewPlaceholder.md)s.

For **CREATE PATH** ([MetricViewPlaceholder](MetricViewPlaceholder.md)s with [isCreate](MetricViewPlaceholder.md#isCreate) flag enabled), `apply` creates an [Aggregate](../logical-operators/Aggregate.md) logical operator as follows:

Aggregate's Properties | Metric View's Properties
-|-
[Grouping Expressions](../logical-operators/Aggregate.md#groupingExpressions) | dimensions
[Aggregate Expressions](../logical-operators/Aggregate.md#aggregateExpressions) | dimensions and measures
[Child Logical Operator](../logical-operators/Aggregate.md#child) | source (with the filter if defined)

For **SELECT PATH**, `apply`...FIXME
