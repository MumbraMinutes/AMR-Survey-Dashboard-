# AMR Awareness Survey
## Deploy on GitHub Pages
1. Download a backup of the repository (Code > Download ZIP).
2. Upload the contents of this ZIP to the repository root, keeping `assets/` and `sql/`.
3. Commit. Settings > Pages > Deploy from a branch > main > /(root).
4. Open the site in a private window.

No SQL needs to be run. `sql/supabase-migration.sql` is kept for reference only: it drops and recreates policies. `sql/check-setup.sql` is read-only.
CSS and JavaScript are inside `index.html`; configuration is in `config.js`.
