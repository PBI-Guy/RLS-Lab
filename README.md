# RLS-Lab

A 60-minute hands-on Power BI Desktop lab: **one report, different views**.

Build static and dynamic row-level security (RLS), test an identity with multiple
region grants, and verify that unknown identities have no access. All sales data
and test identities are synthetic.

## Start here

- [Participant instructions](docs/Lab-Instructions.md) - numbered steps with a, b, c substeps.
- [CSV data](data) - Region, Sales and UserAccess.
- [Optional Power Query expressions](power-query) - an alternative to CSV import, not an additional set of tables.
- [Instructor solutions](docs/Instructor-Solutions.md) and [expected results](docs/Expected-Results.csv).
- [Completed PBIP project](solution/RLS-Lab.pbip) - the report **and** semantic model definitions.

Use a current version of Power BI Desktop that supports PBIP and PBIR projects.
The exercises do not require Azure, Power BI Service access or real user accounts.
Service testing is an optional follow-up and requires the appropriate access.

## Download

On GitHub, select **Code > Download ZIP** and extract the entire repository.
Alternatively, clone it:

```powershell
git clone https://github.com/PBI-Guy/RLS-Lab.git C:\RLS-Lab
```

For the exercise, start with a **blank report** and connect to the three CSVs in
the `data` folder. Keep the completed project for comparison after the exercise.

## Open the completed PBIP project

1. Keep `RLS-Lab.pbip`, `RLS-Lab.Report` and `RLS-Lab.SemanticModel` together in
   the `solution` folder. Downloading only the `.pbip` file is not sufficient.
2. Open `solution\RLS-Lab.pbip` in Power BI Desktop.
3. The published solution expects these local files:
   - `C:\RLS-Lab\data\Region.csv`
   - `C:\RLS-Lab\data\Sales.csv`
   - `C:\RLS-Lab\data\UserAccess.csv`
4. If you extracted or cloned elsewhere, use **Home > Transform data > Data
   source settings**. For each CSV, select **Change Source** and browse to its
   matching file in your local `data` folder. Then **Close & Apply**.
5. Select **Home > Refresh**. Desktop caches and local settings are intentionally
   not included, so refresh is required to load the data.
6. With no role or report filters applied, confirm **24 sales rows, 12,000 total
   sales and 60 units**. Follow the participant instructions to test the three
   existing roles: `StaticNorth`, `StaticSouth` and `DynamicRegion`.

The solution retains the supplied model and report, including its teaching
visuals. Only the three local CSV paths have been changed to the neutral folder
above. The original customer-folder files are not modified.

## Security reminders

- Test normal identities with **only DynamicRegion** and **Other user** selected.
- Multiple roles combine permissions; do not accidentally combine static and
  dynamic roles in identity tests.
- Workspace **Admin, Member and Contributor** bypass RLS in the source-model
  workspace. Viewers assigned to the appropriate model role are subject to RLS.
- **Viewer + Build** still enforces RLS. Build is needed to create new reports
  from the semantic model, not just to view an existing report.
- Keep real UPNs, credentials and Desktop caches out of this public repository.
  Make personal mapping changes only in your own working copy.

## Validation and scope

The synthetic data totals, file structure and publication package were checked
programmatically. An end-to-end Desktop refresh and RLS rehearsal of the published
copy has not been performed; validate in your installed Desktop version before
delivery.

The workshop presentation and PDF are intentionally not included while they are
being finalized.
