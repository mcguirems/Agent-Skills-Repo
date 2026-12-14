---
name: mvf-project-registry
description: Refresh the MyVeloFit project registry from local project folders, Google Drive, and Miro. Use to reconcile project numbers and names, build the review CSV and workbook, or update the existing master Google Sheet after review.
---

# MVF Project Registry

Run the scripts from the `108-Project-Registry` project root or an isolated copy of it. Read `config/project_registry_config.json` first. The config defines project scope, source exclusions, and canonical overrides.

The installed skill contains workflow instructions. The authorized project workspace supplies the scripts, config, and inventory files. If the workspace is unavailable, ask the user to provide it before running the workflow.

## Refresh and review

1. Run `python3 scripts/scan_local_projects.py` to capture first-level items from the configured local project root. The raw scan retains items for audit.
2. Use the Google Drive connector to verify the `Product` shared drive and list all direct children of its `100 - Projects` folder, following pagination. Inventory the project folders with their current names and stable folder URLs.
3. Use the Miro connector to inventory relevant project-numbered boards. Use the board URL to reconcile title changes. Check previously linked boards that are absent from space listings before treating them as missing. Record any coverage gaps.
4. Put Drive and Miro results in the inventory CSVs named in config, using the existing header. Record which sources were refreshed and which relied on a prior snapshot. An unavailable source is a coverage gap. Continue the draft with available evidence and disclose the gap for review.
5. Run `python3 scripts/reconcile_project_registry.py`, then `python3 scripts/validate_registry.py`. Run `node scripts/build_registry_workbook.mjs` using the workspace spreadsheet runtime. Reconciliation, validation, and workbook generation are local operations.
6. Compare the draft with the existing master and detail tabs using read-only Google Sheets access. Show the user the additions, removals, name and link changes, source coverage, and unresolved findings. If a live read is unavailable, label the baseline used for comparison. Obtain the user's approval of the draft before writing to the master.

The scope requires a valid project key and a number no higher than 799. The two local `001` folders, Quarterly Work Summaries and Weekly Standup Meeting Notes, are excluded by name. Asana is the source for standup notes. Key `128` is excluded across all sources. Keep permanent rules in config so the same filters apply to current exports and older inventory CSVs. Keep source names and URLs as observed in the inventory. The canonical overrides apply to the registry display fields.

Review structural errors and repeated keys separately. A duplicate local key needs review. Several Miro boards can share a key as part of the same project. The reconciliation report lists repeated keys by source so the user can distinguish the cases. Report validators' actual results and make unresolved items visible at approval.

## Publish after approval

Use the Google Sheets connector to confirm the existing native MyVeloFit Project Registry in `Product / 100 - Projects`. Check that the live data still matches the reviewed baseline. Update its registry and inventory tab ranges in place, retaining the spreadsheet identity, existing tabs, share link, and formatting. Set the last-updated date when publishing. Source names, locations, and files are outside this workflow's mutation scope.

Keep `master_registry` to `Project_Number`, `Letter_Suffix`, `Project_Name`, and `google_url`. Retain the title, date, and share link above the headers. Center A and B, use widths of 120, 120, and 380 pixels for A–C, and fit D to its contents. Use `full_registry` for reconciliation details and the three inventory tabs for source records.

Read back the written ranges, verify the live row count, project keys, approved exclusions, and links, and give the user the verified master and detail tab links. When verifying an offline run, stop after local validation and workbook generation.

## Local outputs

- `output/registry/project_registry_master.csv`
- `output/registry/project_registry_master_workbook.xlsx`
- `output/reports/project_registry_error_report.md`
