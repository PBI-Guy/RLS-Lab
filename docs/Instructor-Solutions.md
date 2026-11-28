# RLS Lab: Instructor Solutions

**Instructor / solution copy | 4 December 2026**

Open [Lab Instructions](Lab-Instructions.md) for the complete 60-minute route and copy-ready data. Keep this page separate if you want participants to predict outcomes first.

## Model and measures

**Region[RegionCode] (1) → Sales[RegionCode] (*)**, active, single-direction. UserAccess has **no relationship**.

```dax
Total Sales = COALESCE(SUM('Sales'[SalesAmount]), 0)

Sales Rows = COALESCE(COUNTROWS('Sales'), 0)

Total Units = COALESCE(SUM('Sales'[Units]), 0)

Current User = USERPRINCIPALNAME()
```

## Static role definitions

```dax
StaticNorth / Region: 'Region'[RegionCode] = "N"
StaticNorth / UserAccess: FALSE()

StaticSouth / Region: 'Region'[RegionCode] = "S"
StaticSouth / UserAccess: FALSE()
```

## DynamicRegion: Region filter

```dax
VAR _upn = USERPRINCIPALNAME()
VAR _region = 'Region'[RegionCode]
RETURN
    COUNTROWS(
        FILTER(
            'UserAccess',
            'UserAccess'[UPN] = _upn
                && 'UserAccess'[RegionCode] = _region
        )
    ) > 0
```

## DynamicRegion: UserAccess filter

```dax
'UserAccess'[UPN] = USERPRINCIPALNAME()
```

## Expected results

| Role | Identity | Regions | Rows | Sales |
| --- | --- | --- | --- | --- |
| No role | (not impersonated) | North, South, West | 24 | 12000 |
| StaticNorth | (any) | North | 8 | 2000 |
| StaticSouth | (any) | South | 8 | 4000 |
| StaticNorth + StaticSouth | (any) | North, South | 16 | 6000 |
| DynamicRegion | ana@example.com | North | 8 | 2000 |
| DynamicRegion | ben@example.com | South | 8 | 4000 |
| DynamicRegion | cara@example.com | West | 8 | 6000 |
| DynamicRegion | lead@example.com | North, South | 16 | 6000 |
| DynamicRegion | unknown@example.com | (none) | 0 | 0 |

## Facilitation checkpoints

- **10 minutes:** everyone has 24 rows / 12,000. Pair experienced participants with beginners.

- **25 minutes:** StaticNorth and StaticSouth each work independently. If behind, provide the static filters and continue.

- **45 minutes:** every participant has tested at least Ana and Lead dynamically.

- **55 minutes:** unknown user = 0; two static roles = union, not intersection.

- **60 minutes:** stop. Finish with the security boundary, not another feature demonstration.

## Teaching notes

- RLS removes rows from query results; it is not equivalent to hiding a column, table or report page.

- Filter dimensions and use active relationships. An inactive relationship is not an RLS path, even if a measure uses USERELATIONSHIP.

- Multiple roles are additive. FALSE() in one role is not a universal deny override.

- The access-table filter protects the mapping itself. Hiding it only improves usability.

- Use one role at a time for normal identity tests; multiple-role tests are deliberate exceptions.

- A [completed PBIP project](../solution/RLS-Lab.pbip) is included for comparison; participants build the small model using embedded M or the CSVs. See the [opening instructions](../README.md#open-the-completed-pbip-project) before refreshing the solution. The data and expected results are checked programmatically; rehearse the DAX/View as steps in your installed Desktop version before delivery.

## Optional later-topic demos using this model

**Inactive relationship:** add a Date table; active Date[Date] to Sales[OrderDate], inactive to Sales[ShipDate]. Use a daily date axis (monthly totals are identical in this sample because shipments stay within the same month).

```dax
Shipped Sales =
CALCULATE(
    [Total Sales],
    USERELATIONSHIP('Date'[Date], 'Sales'[ShipDate])
)
```

**Field parameter:** Modeling > New parameter > Fields; select [Total Sales] and [Total Units]. Place it in a chart's Values and use the generated slicer.

**Numeric parameter:** New parameter > Numeric range; Discount, decimal number, 0 to 0.50 in steps of 0.05; add a slicer. Keep the table disconnected. Use the generated [Discount Value] measure:

```dax
Sales after Discount =
[Total Sales] * (1 - [Discount Value])
```

**Agent demonstration:** on a copy of the unsecured lab model, add [Sales per Unit] = DIVIDE([Total Sales], [Total Units]). Baseline is 12,000 / 60 = 200.00. Do not let the agent alter RLS or publish anything.

## References

- [Row-level security with Power BI](https://learn.microsoft.com/en-us/fabric/security/service-admin-row-level-security)

- [RLS design and testing guidance](https://learn.microsoft.com/en-us/power-bi/guidance/rls-guidance)

Checked 2026-11-26.
