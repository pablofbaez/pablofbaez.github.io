# Site data

Every list on the site and in the CV is generated from these files, so a change here updates both languages and the CV.

- Fields ending in `_en` / `_es` are shown only in that language. A field without a suffix (e.g. `when`, `where`) is shown in both.
- Entry fields: `group` (section heading), `when`, `title`, `role`, `where`, `note`. HTML is allowed (e.g. `<em>`); Markdown is not.
- `publications.yml` and `team.yml` have their own fields; see the comment at the top of each file.
- `lab: true` on a project or talk also lists it on the lab page.
