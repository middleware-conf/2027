# Instructions for AI agents

Read this before adding or changing content. `README.md` shows file formats and examples.

The conference is **ACM Middleware 2027**. Always use that name. It is not an IFIP conference.

## Principles

1. Static Jekyll 4 site. No JavaScript, external fonts, trackers, embeds or CSS frameworks. No new plugins or gems without being asked.
2. Content lives in Markdown (pages) and `_data/*.yml` (repeated or structured facts). Don't write content into `_layouts/` or repeat markup across pages.
3. One source per fact:
   - deadlines: `_data/dates.yml`, shown with `{% include dates.html %}`. Set `date` and `last_day` together; track names say which track they belong to
   - people: `_data/organizers.yml`, shown with `{% include people.html role="..." %}`; committee: `_data/pc_members.yml`
   - topics of interest: `call-for-papers.md` only; the home page stays short and links to the calls
   - conference name, dates, place, contact: `_config.yml`, used as `{{ site.dates }}` etc.
   Deadlines are also mentioned in running text in `call-for-papers.md` and `program/accepted-papers.md`; check them when dates change.
4. Never invent facts (names, affiliations, dates, fees, venues, sponsors, links). If information is missing, keep the "will be published here later" text or ask. Never copy facts from the 2026 site as if they applied to 2027.
5. Don't reword policy text (call for papers, ACM statements) unless asked.

## Structure

- Pages: `index.md`, `call-for-papers.md`, `sponsorship.md`, `accessibility.md`, and `calls/`, `committee/`, `attend/`, `program/`, `registration/`.
- Keynotes: one file each in `_keynotes/`, from `_templates/keynote.md`.
- New pages: from `_templates/page.md`, then add to `_data/navigation.yml`. The `url` there must equal the page address, including the final slash (`attend/travel.md` → `/attend/travel/`), or the current-page highlight fails.
- Layouts are assigned by defaults in `_config.yml`: `page`, `keynote`, and `home` (set in `index.md`).
- Don't change existing page addresses; they may be linked from elsewhere.

## Writing rules

- Front matter needs `title`. The layout renders it as the only `h1`; start body headings at `##` without skipping levels.
- Internal links and images: `{{ '/path/' | relative_url }}` (the site is served under `/2027`).
- Plain English, short sentences, dates as `December 13, 2027`.
- State the time zone of a deadline only if the organizers have given it.

## Accessibility (WCAG 2.2 AA)

- Meaningful `alt` text for images; `alt=""` only if purely decorative.
- Descriptive link text; no "click here"; don't force new tabs.
- Tables only for data, with a header row.
- Never convey meaning by colour alone. No information only in images or PDFs.
- CSS changes: keep text contrast at least 4.5:1 in light and dark mode, visible focus, usability at 320px width and 200% zoom.

## Before finishing

- `bundle exec jekyll build` succeeds without warnings.
- Check the changed pages and their links.
- For a noteworthy change to the site, add a line to the History section at the end of `README.md`.
- Don't push to `main` (it publishes the site) unless explicitly asked.
