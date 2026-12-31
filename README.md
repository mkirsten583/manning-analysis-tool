# Manning Analysis Tool

Single-page browser tool: load the IB1 Roster and the manning summary workbook, pick any seven-day start date, and see the 7-day manning report (full, or Development only with ERZ cover, shift engineers and a leave appendix). Print / save as PDF from the page.

- Data: Supabase "Browser Tools" project (private, sign-in required), table `ib_manning_sets`
- Only area, crew, position and roster codes are kept. Names and employee IDs are never read or saved.
- Backup and restore: OneDrive, `marc.kirsten/Browser Tools/Manning Analysis Tools/Backup`
- Hosting: GitHub Pages
- Analysis: plain JavaScript in the browser (SheetJS reads the workbooks). No AI API is used.

## Set up (once)
1. Run `manning-setup.sql` in Supabase > SQL Editor (safe to run again).
2. Public repository `manning-analysis-tool` holds `index.html`, `README.md`, `manning-setup.sql`, `icon-180.png`, `.gitignore`.
3. Settings > Pages > Deploy from a branch > `main` / root.
4. In the Azure app registration used by the other Browser Tools, add the single-page application redirect URI `https://mkirsten583.github.io/manning-analysis-tool/`.
5. Open the page, sign in, choose both workbooks, press **Read workbooks and save**.
6. Add the tool to `browser-tools-backup.ps1` (run it with `-Update`).

## Updating
Choose the new IB1 Roster (the manning file can be left empty to re-use the saved manning numbers). Each upload is saved as a new data set; pick any of them from the list.

**Do not add workbooks or exports to the repository.** The repository is public.
