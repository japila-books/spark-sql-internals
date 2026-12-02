---
title: CreateV2MetricViewExec
---

# CreateV2MetricViewExec Physical Operator

`CreateV2MetricViewExec` is a [V2CreateViewPreparation](../physical-operators/V2CreateViewPreparation.md) physical operator.

`CreateV2MetricViewExec` represents a [CreateMetricView](CreateMetricView.md) logical operator at execution time with a [non-session V2 catalog](../connector/catalog/CatalogV2Util.md#isSessionCatalog) (which is a [ViewCatalog](../connector/catalog/ViewCatalog.md)).

## Creating Instance

`CreateV2MetricViewExec` takes the following to be created:

* <span id="catalog"> [ViewCatalog](../connector/catalog/ViewCatalog.md)
* <span id="identifier"> Table Identifier
* <span id="userSpecifiedColumns"> User-Specified Columns
* <span id="comment"> Comment (optional)
* <span id="userProperties"> User Properties
* <span id="originalText"> Original Text
* <span id="query"> Query ([LogicalPlan](../logical-operators/LogicalPlan.md))
* <span id="allowExisting"> `allowExisting` flag
* <span id="replace"> `replace` flag
* <span id="deps"> [DependencyList](../connector/catalog/DependencyList.md) (optional)

`CreateV2MetricViewExec` is created when:

* [DataSourceV2Strategy](../execution-planning-strategies/DataSourceV2Strategy.md) execution planning strategy is executed (for a [CreateMetricView](CreateMetricView.md) with a [non-session V2 catalog](../connector/catalog/CatalogV2Util.md#isSessionCatalog))
