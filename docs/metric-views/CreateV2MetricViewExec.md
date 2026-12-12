---
title: CreateV2MetricViewExec
---

# CreateV2MetricViewExec Leaf Physical Command

`CreateV2MetricViewExec` is a [V2CreateViewPreparation](../physical-operators/V2CreateViewPreparation.md) leaf physical command.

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
* <span id="deps"><span id="viewDependencies"> [Optional view dependencies](../physical-operators/V2ViewPreparation.md#viewDependencies)

`CreateV2MetricViewExec` is created when:

* [DataSourceV2Strategy](../execution-planning-strategies/DataSourceV2Strategy.md) execution planning strategy is executed (for a [CreateMetricView](CreateMetricView.md) with a [non-session V2 catalog](../connector/catalog/CatalogV2Util.md#isSessionCatalog))
