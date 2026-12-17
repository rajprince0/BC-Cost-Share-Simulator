# Cost Share Simulator

Open BOM Cost Shares on a top item and choose Cost Share Simulator. Edit a component quantity or cost, compare the parent total, then reopen. Changes are temporary. The original logic flattens intermediate assembly items. Verify nested quantities and rounding.

## Sandbox review

Open this folder in VS Code. The manifest assumes BC 26 and runtime 15 because the source manifest was absent. Match versions and IDs to the sandbox, download symbols, build and verify event signatures, permissions and page controls. Test with synthetic data in a clean company. Source draft only, no AL compilation or runtime tests performed.

Use one sample at a time. Some projects intentionally include the same supporting objects. Avoid installing over any existing application. Check redistribution rights for all adapted material before publication. No license is assumed.

## Object inventory

The sample permission set covers custom objects only. Existing Business Central permissions still apply. Review access to posting, email and update reports before assignment. Rebate setup data is read-only in this permission set.

| Type | ID | Name |
|---|---:|---|
| pageextension | 60561 | BCRBomCostSharesExt |
| page | 60509 | BCR BOM Cost Share Line |
| table | 60550 | BCR BOM Cost Share Line |
| permissionset | 60901 | BCR CSS 60901 |
