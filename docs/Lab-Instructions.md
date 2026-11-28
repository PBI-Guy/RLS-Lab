# RLS Lab: One Report, Different Views

**Hands-on Power BI Desktop lab | 60 minutes**

> **Business question:** How can regional managers use the same report while seeing only the sales they are allowed to see? All data and identities are synthetic. Power BI Desktop is sufficient; no account, Service access, Azure connection or real email address is required.

## Your route through the lab

| Elapsed time | Task |
| --- | --- |
| 00-10 min | Build a small model and baseline report |
| 10-25 min | Exercise A: static regional roles |
| 25-45 min | Exercise B: dynamic access with a user mapping |
| 45-55 min | Test unknown identities, multiple regions and multiple roles |
| 55-60 min | Compare results with a partner and debrief |

## 1. Setup: 00-10 minutes

1. Open a blank Power BI Desktop report. Save it as **RLS-Lab.pbix** in your own working folder.

2. Download this repository using **Code > Download ZIP** on [GitHub](https://github.com/PBI-Guy/RLS-Lab) and extract it to your own working folder. The **data** folder contains the three CSV files you will connect to below.

3. **Connect to Region** — follow these substeps:

    **a.** Choose **Home > Get data > Text/CSV**.

    **b.** Click **Browse...**, open the **data** folder inside the extracted repository, and select **Region.csv**. Click **Next**.

    **c.** In the preview, select **Comma** as the delimiter if needed. Click the **dropdown arrow beside Load** and select **Transform data**.

    **d.** In Power Query, select **Region**. If the headings are **Column1** and **Column2** and the first row contains **RegionCode** and **Region**, choose **Home > Use First Row as Headers**. If the headings already read **RegionCode** and **Region**, skip this command so you do not remove the North row.

    **e.** Confirm the headings are **RegionCode** and **Region**, with **3 data rows**: **N / North**, **S / South** and **W / West**.

    **f.** Keep the query named **Region**, matching **Region.csv**. All relationships and RLS formulas use this name. Set both columns to **Text**.

    **g.** Select **Close & Apply** to return to the report before connecting to Sales.

4. **Connect to Sales** — follow these substeps:

    **a.** Choose **Home > Get data > Text/CSV**.

    **b.** Click **Browse...**, open the same **data** folder, and select **Sales.csv**. Click **Next**.

    **c.** In the preview, select **Comma** as the delimiter if needed. Check the headings: **SalesId**, **RegionCode**, **Product**, **OrderDate**, **ShipDate**, **SalesAmount** and **Units**.

    **d.** Click **Load**.

5. **Connect to UserAccess** — follow these substeps:

    **a.** Choose **Home > Get data > Text/CSV**.

    **b.** Click **Browse...**, open the same **data** folder, and select **UserAccess.csv**. Click **Next**.

    **c.** In the preview, select **Comma** as the delimiter if needed. Click the **dropdown arrow beside Load** and select **Transform data**.

    **d.** In Power Query, select **UserAccess**. If the headings are **Column1** and **Column2** and the first row contains **UPN** and **RegionCode**, choose **Home > Use First Row as Headers**. If the headings already read **UPN** and **RegionCode**, skip this command so you do not remove Ana's grant.

    **e.** Confirm the headings are **UPN** and **RegionCode**, with **5 data rows**. The first row should contain **ana@example.com** and **N**.

    **f.** Stay in Power Query for the next step.

6. **Check query names and column types**:

    **a.** In Power Query, name the three queries exactly **Region**, **Sales** and **UserAccess**.

    **b.** Check the column types:

    - **Text:** RegionCode, Region, Product and UPN.

    - **Whole number:** SalesId and Units.

    - **Fixed decimal number:** SalesAmount.

    - **Date:** OrderDate and ShipDate.

    **c.** If the dates are not recognised correctly, use **Change Type > Using Locale > Date > English (United States)**.

    **d.** Select **Close & Apply**. No blank query or Advanced Editor is needed for this setup.

7. **Check the model relationship**:

    **a.** In **Model view**, create or confirm **Region[RegionCode] (1) → Sales[RegionCode] (*)**, active, single direction from Region to Sales.

    **b.** Remove any automatically detected relationship involving **UserAccess**: it must remain **disconnected** in this exercise.

8. Create the following measures, one at a time, in the Sales table. Set Total Sales to a currency or numeric format with no decimals.

```dax
Total Sales = COALESCE(SUM('Sales'[SalesAmount]), 0)

Sales Rows = COALESCE(COUNTROWS('Sales'), 0)

Total Units = COALESCE(SUM('Sales'[Units]), 0)

Current User = USERPRINCIPALNAME()
```

9. Add cards for **Total Sales**, **Sales Rows** and **Current User**; add a table with **Region[Region]**, **[Total Sales]** and **[Sales Rows]**. Use the dimension's Region column, not a fact-table field, for grouping.

10. Baseline: you should see **24 sales rows** and **12,000 total sales**. North = 2,000; South = 4,000; West = 6,000. Clear all report filters.

**Checkpoint:** Ask for help now if the baseline is different. Do not continue with a broken relationship.

## 2. Exercise A: static RLS, 10-25 minutes

1. **Create StaticNorth**:

    **a.** Choose **Modeling > Manage roles**.

    **b.** In the Roles pane, click **+ New**.

    **c.** Double-click the new role's name and rename it to **StaticNorth**.

2. **Add the North rule**:

    **a.** With **StaticNorth** selected, select the **Region** table.

    **b.** In the Rules pane, click **+ New**.

    **c.** Set the column to **RegionCode**, the operator to **Equals**, and the value to **N**.

3. **Protect the access mapping**:

    **a.** In the same role, select the **UserAccess** table.

    **b.** Click **Switch to DAX Editor**.

    **c.** Enter `FALSE()` as the table's filter expression. This prevents the disconnected access mapping from being visible to this role. Hiding a table is not security.

4. **Save and test StaticNorth**:

    **a.** Click **Save**, then **Close** to leave the Manage security roles view.

    **b.** Choose **Modeling > View as** and select only **StaticNorth**.

    **c.** Confirm: **North only, 8 rows, 2,000 total sales**.

5. **Try report interactions**:

    **a.** While viewing as the role, try removing report filters or selecting another region.

    **b.** Consider: can a report interaction reveal South or West?

6. **Create StaticSouth**:

    **a.** Stop viewing as the role and reopen **Modeling > Manage roles**.

    **b.** Click **+ New** in the Roles pane and double-click the new role's name to rename it to **StaticSouth**.

    **c.** Select **Region**, click **+ New** in the Rules pane, and set **RegionCode Equals S**.

    **d.** Select **UserAccess**, click **Switch to DAX Editor**, and enter `FALSE()`.

    **e.** Click **Save**, then **Close**.

7. **Test StaticSouth**:

    **a.** Choose **Modeling > View as** and select only **StaticSouth**.

    **b.** Record the row count and total.

    **c.** Stop viewing as a role.

**Explain to a partner:** Why is a report slicer not an alternative to RLS?

## 3. Exercise B: dynamic RLS, 25-45 minutes

New requirement: one role must serve many people, including a lead who can see more than one region.

1. **Inspect UserAccess**:

    **a.** Make sure you have stopped viewing as a role.

    **b.** Select **Table view** using the table icon on the left, then select **UserAccess** in the Data pane. This is the easiest way to inspect its rows.

    **c.** Each row grants one identity access to one region. Find the two rows for **lead@example.com**: one grants **N** and the other **S**.

2. **Create DynamicRegion**:

    **a.** Switch back to **Report view** using the report icon on the left.

    **b.** Choose **Modeling > Manage roles**.

    **c.** In the Roles pane, click **+ New**.

    **d.** Double-click the new role's name and rename it to **DynamicRegion**. Leave this role selected; do not modify **StaticNorth** or **StaticSouth**.

3. **Add the dynamic Region rule**:

    **a.** With **DynamicRegion** selected, select the **Region** table.

    **b.** Click **Switch to DAX Editor**.

    **c.** Enter the allow-list expression below.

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

4. **Protect the mapping table itself**:

    **a.** In the same **DynamicRegion** role, select **UserAccess**.

    **b.** Click **Switch to DAX Editor**.

    **c.** Enter the filter below.

```dax
'UserAccess'[UPN] = USERPRINCIPALNAME()
```

5. **Save and test Ana**:

    **a.** Click **Save**, then **Close**.

    **b.** Choose **Modeling > View as** and select **only DynamicRegion**.

    **c.** Also select **Other user** and enter **ana@example.com**.

    **d.** Verify the Current User card and visible sales.

6. **Test the other identities**:

    **a.** Repeat for **ben@example.com**, **cara@example.com** and **lead@example.com**. Stop viewing as a role between tests if needed.

    **b.** For the lead, confirm that **North and South are visible, but West is not**: **16 sales rows and 6,000 total sales**.

7. **Compare the results**:

    **a.** Verify that changing identity changes the allowed regions **without changing the role definition**.

> **Why is UserAccess disconnected?** This small lab uses an explicit allow-list check on Region so security flows through the normal active Region-to-Sales relationship. It deliberately avoids bidirectional security relationships. This is a readable teaching pattern, not a blanket recommendation for large enterprise models.

## 4. Test like an owner: 45-55 minutes

1. **Test an unknown identity**:

    **a.** Test **DynamicRegion + Other user = unknown@example.com**.

    **b.** Confirm **0 sales rows and 0 total sales**. No matching grant must not mean unrestricted access.

2. **Test multiple roles together**:

    **a.** Stop viewing as a role.

    **b.** Select **StaticNorth and StaticSouth together**, with no dynamic role.

    **c.** Predict the result before selecting OK. Does Power BI intersect the permissions or combine them?

3. **Optional: inspect the protected mapping**:

    **a.** Add a temporary table visual with **UserAccess[UPN]** and **UserAccess[RegionCode]**.

    **b.** Under **DynamicRegion + ana@example.com**, confirm it shows only Ana's grant.

    **c.** Under a static role, confirm it shows no grants.

    **d.** Delete the temporary visual afterwards.

4. **Finish the tests**:

    **a.** Stop viewing as a role and save.

    **b.** Do not mix the static and dynamic roles in the identity tests.

## 5. Debrief: 55-60 minutes

- Where is the security rule applied, and how does it reach Sales?

- What is the difference between selecting a slicer value and viewing as a role?

- Why does an unknown identity return no data?

- Why should multiple-role membership be tested explicitly?

## Optional: test with your own UPN (outside the 60-minute lab)

1. **Find your UPN**:

    **a.** Stop viewing as a role.

    **b.** In Report view, read the **Current User** card. Use the exact value returned by `USERPRINCIPALNAME()`; your sign-in UPN can differ from your email alias.

2. **Update your local access mapping**:

    **a.** Make a backup of your local **UserAccess.csv**. Open the CSV you connected to in a text editor.

    **b.** Keep the header **UPN,RegionCode**.

    **c.** Either replace **ana@example.com** with your own UPN while keeping **N**, or add a new line containing **your UPN,N**.

    **d.** To grant yourself North and South, add one row with **N** and one with **S**. Use your actual UPN, not the literal text "your UPN".

    **e.** Save the CSV.

3. **Refresh and check the mapping**:

    **a.** In Power BI Desktop, choose **Home > Refresh**.

    **b.** Open **Table view** and inspect **UserAccess** to confirm your new or replaced rows were loaded.

    **c.** Editing the displayed Table view does not update a CSV source; change the file and refresh.

4. **Test your own identity**:

    **a.** Return to **Report view**.

    **b.** Choose **Modeling > View as** and select **only DynamicRegion**.

    **c.** Also select **Other user** and enter your own UPN.

    **d.** Confirm the Current User card matches. With an **N** grant, expect **North only, 8 rows and 2,000 sales**; with **N + S**, expect **16 rows and 6,000 sales**, with no West.

5. **Restore the standard lab**:

    **a.** Stop viewing as a role.

    **b.** Restore the original CSV and refresh if you want to repeat the standard example.com tests.

    **c.** Keep your own UPN changes local; do not add personal identities to the shared participant ZIP.

## Optional Service follow-up (outside the 60-minute lab)

For a published model, the UserAccess table must contain the actual consumer UPNs, and consumers must belong to the appropriate model role. A model owner/admin configures role membership manually on the semantic model's **Security** page in the Power BI Service. The example.com identities are Desktop test identities only. Validate with an actual consumer account, not just the model owner's account.

> **Workspace access matters:** in the workspace containing the semantic model, **Admin, Member and Contributor bypass RLS**. RLS is enforced for **Viewers** assigned to the appropriate model role; app/report consumers without workspace edit access are also subject to RLS. Do not grant Contributor access to the source-model workspace merely to let someone build reports.

> **Share a reusable semantic model:** give a consumer **Read + Build** on the semantic model if they need to create their own reports from it. For a workspace Viewer, Read is already included; add **Build**. **Viewer + Build does not bypass RLS.** Build is needed for authoring new reports, not simply viewing an existing shared report. Licensing and access to a separate report-authoring workspace still need checking.

Do not use Publish to web for protected reports. See [semantic model permissions and RLS](https://learn.microsoft.com/en-us/power-bi/connect-data/service-datasets-permissions).

## Troubleshooting

- **All regions remain visible:** check that View as has the intended role selected; confirm the Region-to-Sales relationship is active and points from Region to Sales.

- **Dynamic test shows nothing:** select both DynamicRegion and Other user; check the UPN spelling and Current User card. The fake UPN must match UserAccess exactly.

- **View as errors:** verify table and column names; remove any accidental UserAccess relationships.

- **Counts differ:** clear visual, page and report filters; check you loaded 24 Sales rows without duplicates.

- **Need a fresh start:** stop View as; delete only your lab roles and recreate them. Never change a production model to recover this lab.

<a id="queries"></a>

## Optional alternative: copy-ready data (Power Query M)

Skip this section if you imported the CSV files in setup steps 3-5. These are three separate queries, not one combined script. Do not load both alternatives, as this would duplicate the lab tables.

1. **Create each table from the matching expression**:

    **a.** Create a blank query and open its **Advanced Editor**.

    **b.** Paste the matching expression below into the editor.

    **c.** In the Queries pane, right-click the default name (for example, **Query1**), choose **Rename**, and enter the matching table name: **Region**, **UserAccess** or **Sales**.

    **d.** Repeat with a separate query for each remaining table. Use these exact names so the relationships and DAX formulas work.

### Region

```powerquery
#table(type table [RegionCode = text, Region = text], {{"N", "North"}, {"S", "South"}, {"W", "West"}})
```

### UserAccess

```powerquery
#table(type table [UPN = text, RegionCode = text], {{"ana@example.com", "N"}, {"ben@example.com", "S"}, {"cara@example.com", "W"}, {"lead@example.com", "N"}, {"lead@example.com", "S"}})
```

### Sales

```powerquery
let
    Source = #table(
        type table [SalesId = Int64.Type, RegionCode = text, Product = text,
            OrderDate = date, ShipDate = date, SalesAmount = Currency.Type, Units = Int64.Type],
        {
        {1, "N", "Notebook", #date(2026, 1, 5), #date(2026, 1, 7), 100, 1},
        {2, "N", "Backpack", #date(2026, 1, 20), #date(2026, 1, 22), 150, 2},
        {3, "N", "Notebook", #date(2026, 2, 5), #date(2026, 2, 7), 200, 3},
        {4, "N", "Backpack", #date(2026, 2, 20), #date(2026, 2, 22), 250, 4},
        {5, "N", "Notebook", #date(2026, 3, 5), #date(2026, 3, 7), 300, 1},
        {6, "N", "Backpack", #date(2026, 3, 20), #date(2026, 3, 22), 350, 2},
        {7, "N", "Notebook", #date(2026, 4, 5), #date(2026, 4, 7), 400, 3},
        {8, "N", "Backpack", #date(2026, 4, 20), #date(2026, 4, 22), 250, 4},
        {9, "S", "Notebook", #date(2026, 1, 5), #date(2026, 1, 7), 200, 1},
        {10, "S", "Backpack", #date(2026, 1, 20), #date(2026, 1, 22), 300, 2},
        {11, "S", "Notebook", #date(2026, 2, 5), #date(2026, 2, 7), 400, 3},
        {12, "S", "Backpack", #date(2026, 2, 20), #date(2026, 2, 22), 500, 4},
        {13, "S", "Notebook", #date(2026, 3, 5), #date(2026, 3, 7), 600, 1},
        {14, "S", "Backpack", #date(2026, 3, 20), #date(2026, 3, 22), 700, 2},
        {15, "S", "Notebook", #date(2026, 4, 5), #date(2026, 4, 7), 800, 3},
        {16, "S", "Backpack", #date(2026, 4, 20), #date(2026, 4, 22), 500, 4},
        {17, "W", "Notebook", #date(2026, 1, 5), #date(2026, 1, 7), 300, 1},
        {18, "W", "Backpack", #date(2026, 1, 20), #date(2026, 1, 22), 450, 2},
        {19, "W", "Notebook", #date(2026, 2, 5), #date(2026, 2, 7), 600, 3},
        {20, "W", "Backpack", #date(2026, 2, 20), #date(2026, 2, 22), 750, 4},
        {21, "W", "Notebook", #date(2026, 3, 5), #date(2026, 3, 7), 900, 1},
        {22, "W", "Backpack", #date(2026, 3, 20), #date(2026, 3, 22), 1050, 2},
        {23, "W", "Notebook", #date(2026, 4, 5), #date(2026, 4, 7), 1200, 3},
        {24, "W", "Backpack", #date(2026, 4, 20), #date(2026, 4, 22), 750, 4}
        }
    )
in
    Source
```

## References

- [Row-level security with Power BI](https://learn.microsoft.com/en-us/fabric/security/service-admin-row-level-security)

- [RLS design and testing guidance](https://learn.microsoft.com/en-us/power-bi/guidance/rls-guidance)

Sources checked 2026-11-26. Instructions and synthetic data prepared for this workshop.
