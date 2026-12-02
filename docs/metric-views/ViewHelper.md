# ViewHelper

## Prepare Catalog View Definition { #prepareTable }

```scala
prepareTable(
  session: SparkSession,
  name: TableIdentifier,
  originalText: Option[String],
  analyzedPlan: LogicalPlan,
  userSpecifiedColumns: Seq[(String, Option[String])],
  properties: Map[String, String],
  viewSchemaMode: ViewSchemaMode,
  comment: Option[String],
  collation: Option[String],
  isMetricView: Boolean = false): CatalogTable
```

`prepareTable` creates a [CatalogTable](../CatalogTable.md) with the [tableType](../CatalogTable.md#tableType) being `METRIC_VIEW` for `isMetricView` enabled and `VIEW` otherwise.

---

`prepareTable` is used when:

* [CreateMetricViewCommand](CreateMetricViewCommand.md) logical command is executed (to register a [metric view](index.md))
* [CreateViewCommand](../logical-operators/CreateViewCommand.md) logical command is executed
