# ACM Middleware 2027 website

Live at https://middleware-conf.github.io/2027/

The site is built with [Jekyll](https://jekyllrb.com/). You edit text files, and
the website is generated from them. Pushing to the `main` branch publishes it.

## What to edit

| To change…                        | Edit                                    |
| --------------------------------- | --------------------------------------- |
| Home page text                    | `index.md`                              |
| Research call for papers          | `call-for-papers.md`                    |
| Other calls                       | `calls/`                                |
| Venue, visa, accommodation        | `attend/`                               |
| Program, accepted papers, awards  | `program/`                              |
| Registration                      | `registration/`                         |
| Deadlines                         | `_data/dates.yml`                       |
| Chairs                            | `_data/organizers.yml`                  |
| Program committee members         | `_data/pc_members.yml`                  |
| Sponsors                          | `_data/sponsors.yml`                    |
| Menu                              | `_data/navigation.yml`                  |
| Name, dates, place, banner, photo | `_config.yml`                           |
| Colours and layout                | `assets/css/main.css`                   |

You can edit any of these directly on GitHub (pencil icon). Propose your change
as a pull request: it is built automatically to check that nothing is broken.

## Examples

### Write text

Pages are written in [Markdown](https://www.markdownguide.org/basic-syntax/).
Keep the lines between the two `---` at the top of each file.

```markdown
---
title: Visa information
---

Most visitors need a passport valid for the whole stay.

## Invitation letters

- Ask for a letter after you register.
- See the [official visa website](https://www.mofa.go.jp/j_info/visit/visa/).
```

### Change a deadline

In `_data/dates.yml`. All pages showing dates update together.

```yaml
- { event: Full paper submission, date: "June 11, 2027", last_day: 2027-06-11, note: extended }
```

`date` is the text shown, and `last_day` is used to strike the date through once
it has passed. The published site is rebuilt every day for this. GitHub pauses
that daily rebuild after 60 days without changes to the repository; re-enable it
in the **Actions** tab.

### Add a chair

In `_data/organizers.yml`. Spaces at the start of lines matter.

```yaml
- role: Workshop Chairs
  people:
    - name: Ada Lovelace
      affiliation: Example University, UK
      url: https://example.org/   # optional
```

### Add a page

1. Copy `_templates/page.md` to, for example, `attend/travel.md`, and edit it.
2. Add it to the menu in `_data/navigation.yml`:

```yaml
    - { title: Travel, url: /attend/travel/ }
```

The address of a page is its file path: `attend/travel.md` is `/attend/travel/`.

### Add a keynote

Copy `_templates/keynote.md` to `_keynotes/keynote-1.md` and edit it. It appears
on the Keynotes page automatically.

### Add a sponsor

Put the logo in `assets/img/sponsors/`, then in `_data/sponsors.yml` replace
`[]` with:

```yaml
- name: Example Corp
  logo: /assets/img/sponsors/example.png
  url: https://example.com/
```

## Keep it accessible

- Start headings in a page with `##`, and don't skip levels.
- Describe every image: `![Map of the campus]({{ '/assets/img/map.png' | relative_url }})`.
- Write links that make sense on their own ("registration form", not "here").
- Link to other pages of the site like this:
  `[venue]({{ '/attend/venue/' | relative_url }})`.
- Don't put text only inside images or PDF files.

## Preview on your computer (optional)

| System          | Run                                           |
| --------------- | --------------------------------------------- |
| macOS and Linux | `./local_serve.sh`                            |
| Windows         | `local_serve.bat` (or double-click the file)  |

The script installs Jekyll the first time, then opens the site in your browser
(http://localhost:4000/2027/). It tells you what to install if Ruby is missing.
Press Ctrl+C to stop.

## Publishing (maintainers)

The workflow in `.github/workflows/pages.yml` builds and publishes the site.
Once, before the first deployment: repository **Settings → Pages → Build and
deployment → Source → GitHub Actions**.

## History

- **December 2026** — Passed deadlines are struck through, shorter home page,
  conference named ACM Middleware 2027.
- **December 2026** — Moved to a new Jekyll 4 structure following the layout of
  the Middleware 2026 website: menu, pages for all sections, data files,
  accessibility improvements, and this documentation.
- **Autumn 2026** — First ACM Middleware 2027 site: home page and call for papers.
