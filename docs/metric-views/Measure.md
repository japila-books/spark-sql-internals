---
title: Measure
---

# Measure Unary Expression

`Measure` is a [unary expression](../expressions/Expression.md#UnaryLike) that represents `measure` aggregate function in a logical query plan.

`Measure` is resolved by [ResolveMetricView](ResolveMetricView.md) extended logical resolution rule.

## Creating Instance

`Measure` takes the following to be created:

* <span id="child"> Child [Expression](../expressions/Expression.md)

`Measure` is created when:

* `FunctionRegistry` is requested for the [built-in function expressions](../FunctionRegistry.md#expressions) (and creates `measure` aggregate function)
