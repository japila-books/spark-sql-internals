# Metric Views

[Apache Spark 4.2.0](https://issues.apache.org/jira/browse/SPARK-54119) introduced support for **metric views** to define a semantic layer over raw data by declaring **dimensions** (_grouping columns_) and **measures** (_pre-aggregated metrics_).

Per the [SPIP](https://docs.google.com/document/d/1xVTLijvDTJ90lZ_ujwzf9HvBJgWg0mY6cYM44Fcghl0/edit?tab=t.0#heading=h.5fdy0uyv19hp), Spark users can define business metrics (e.g., "active users", "revenue", or "revenue per customer") once and then ask for those metrics by dimension (date, country, product).

Metric Views are [MetricView](MetricView.md)s defined in [YAML format](MetricViewFactory.md#fromYAML) (with the fixed `0.1` version).

Metric views use dimensions and measures for proper aggregation semantics. Measures are pre-defined aggregations that can be read using [`measure` aggregate function](#measure-aggregate-function).

Metric views are resolved by [ResolveMetricView](ResolveMetricView.md) logical resolution rule at read and write (create) execution paths.

## CREATE VIEW WITH METRICS SQL Statement

Metric views are created using [CREATE VIEW WITH METRICS](../sql/SparkSqlAstBuilder.md#visitCreateMetricView) SQL statement.

```sql
CREATE OR REPLACE VIEW transactions_metrics
WITH METRICS
LANGUAGE YAML
AS $$
version: "0.1"
source: transactions
dimensions:
  - name: customer_id
    expr: customer_id
measures:
  - name: total_revenue
    expr: SUM(revenue)
  - name: transaction_count
    expr: COUNT(*)
$$
```

## Metric Views are Permanent Views

Metric views are registered as (permanent) views in the table catalogs:

Table Catalog | Table Type | Operator
-|-|-
`spark_catalog` session catalog | [`METRIC_VIEW` table type](ViewHelper.md#prepareTable) | [CreateMetricViewCommand](CreateMetricViewCommand.md) logical command
Non-session V2 catalog | [`METRIC_VIEW` table type](../connector/catalog/TableSummary.md#METRIC_VIEW_TABLE_TYPE) | [CreateV2MetricViewExec](CreateV2MetricViewExec.md) physical operator

## `measure` Aggregate Function

`measure` aggregate function is used to calculate a measure defined in a metric view.

```text
spark-sql (default)> DESCRIBE FUNCTION measure;
Function: measure
Class: org.apache.spark.sql.catalyst.expressions.aggregate.Measure
Usage: measure(expr) - this function is used and can only be used to calculate a measure defined in a metric view.
```

`measure` function is represented by [Measure](Measure.md) unary expression in a logical query plan.

```scala
sql("SELECT measure(total_revenue) FROM metric_view").explain(extended=true)
```

=== "Output"
    ```text
    == Parsed Logical Plan ==
    'Project [unresolvedalias('measure('total_revenue))]
    +- 'UnresolvedRelation [metric_view], [], false

    == Analyzed Logical Plan ==
    measure(total_revenue): bigint
    Aggregate [sum(revenue#35) AS measure(total_revenue)#34L]
    +- ResolvedMetricView `spark_catalog`.`default`.`metric_view`
      +- Project [revenue#14 AS revenue#35, cast(customer_id#13 as int) AS customer_id#30]
          +- SubqueryAlias spark_catalog.default.transactions
            +- Relation spark_catalog.default.transactions[customer_id#13,revenue#14] parquet

    == Optimized Logical Plan ==
    Aggregate [sum(revenue#14) AS measure(total_revenue)#34L]
    +- Project [revenue#14]
      +- Relation spark_catalog.default.transactions[customer_id#13,revenue#14] parquet

    == Physical Plan ==
    AdaptiveSparkPlan isFinalPlan=false
    +- HashAggregate(keys=[], functions=[sum(revenue#14)], output=[measure(total_revenue)#34L])
      +- Exchange SinglePartition, ENSURE_REQUIREMENTS, [plan_id=50]
          +- HashAggregate(keys=[], functions=[partial_sum(revenue#14)], output=[sum#38L])
            +- FileScan parquet spark_catalog.default.transactions[revenue#14] Batched: true, DataFilters: [], Format: Parquet, Location: InMemoryFileIndex(1 paths)[file:/Users/jacek/oss/spark/spark-warehouse/transactions], PartitionFilters: [], PushedFilters: [], ReadSchema: struct<revenue:int>
    ```

## Examples

### Metric View With Multiple Dimensions And Measures

??? note "MetricViewFactorySuite"
    The following sample metric view definition was borrowed from [MetricViewFactorySuite]({{ spark.github }}/sql/catalyst/src/test/scala/org/apache/spark/sql/metricview/serde/MetricViewFactorySuite.scala#L99-L115).

```yaml
version: "0.1"
source: transactions
dimensions:
  - name: customer_id
    expr: customer_id
  - name: product_id
    expr: product_id
  - name: region
    expr: region
measures:
  - name: total_revenue
    expr: SUM(revenue)
  - name: avg_revenue
    expr: AVG(revenue)
  - name: transaction_count
    expr: COUNT(*)
```

### Complex SQL Expressions In Measures

??? note "MetricViewFactorySuite"
    The following sample metric view definition was borrowed from [MetricViewFactorySuite]({{ spark.github }}/sql/catalyst/src/test/scala/org/apache/spark/sql/metricview/serde/MetricViewFactorySuite.scala).

```yaml
version: "0.1"
source: SELECT * FROM transactions WHERE year >= 2020
filter: status = 'active'
dimensions:
  - name: date
    expr: DATE(timestamp)
measures:
  - name: sales
    expr: SUM(amount)
  - name: weighted_avg
    expr: SUM(amount * weight) / SUM(weight)
  - name: distinct_customers
    expr: COUNT(DISTINCT customer_id)
  - name: "revenue_$"
    expr: "SUM(`revenue_$`)"
```

## How Metric Views Are Tested

```console
./build/sbt "catalyst/testOnly org.apache.spark.sql.metricview.serde.MetricViewFactorySuite"
```

```text
[info] MetricViewFactorySuite:
[info] - fromYAML - parse basic metric view with asset source (281 milliseconds)
[info] - fromYAML - parse metric view with SQL source (73 milliseconds)
[info] - fromYAML - parse metric view with filter clause (5 milliseconds)
[info] - fromYAML - parse metric view with multiple dimensions and measures (10 milliseconds)
[info] - fromYAML - invalid YAML version (3 milliseconds)
[info] - fromYAML - malformed YAML (2 milliseconds)
[info] - toYAML - serialize basic metric view (16 milliseconds)
[info] - toYAML - serialize metric view with SQL source (3 milliseconds)
[info] - toYAML - serialize metric view with filter clause (6 milliseconds)
[info] - roundtrip - fromYAML and toYAML preserve data (9 milliseconds)
[info] - roundtrip - SQL source preservation (9 milliseconds)
[info] - column ordinals are preserved (3 milliseconds)
[info] - column metadata extraction (3 milliseconds)
[info] - empty source validation (3 milliseconds)
[info] - complex SQL expressions in measures (2 milliseconds)
[info] - special characters in column names and expressions (3 milliseconds)
[info] Run completed in 1 second, 79 milliseconds.
[info] Total number of tests run: 16
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 16, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
```

## Learn More

1. [Introducing Apache Spark 4.2](https://www.databricks.com/blog/introducing-apache-spark-42)
1. [Why do we need Unity Catalog Metric Views?](https://medium.com/@cheegodchang/why-do-we-need-unity-catalog-metric-views-455ce259519e?sharedUserId=jaceklaskowski)