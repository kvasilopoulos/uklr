---
title: uklr
type: project
status: active
created: 2026-12-27
updated: 2026-12-28
sources: []
tags: [project, tool]
verified_commit: 7c266c34d7387e2e24c9350e1dd699e930304470
files: [DESCRIPTION, R, .github/workflows]
---
# uklr

R package: a client for HM Land Registry open data (house price index, price paid, transactions) over SPARQL. It is on GitHub only: CRAN archived it on 2026-03-21 because check issues were not corrected, and on 2026-12-28 the owner decided not to resubmit. Install it with `remotes::install_github("kvasilopoulos/uklr")`.

## Stack
R, with httr and jsonlite. No API key. Imports: `DESCRIPTION`.

## Run and test
`devtools::load_all()`, `devtools::test()`, `devtools::check()`, `devtools::document()`. The `Makefile` has the same steps. CI is GitHub Actions from the r-lib/actions v2 templates (`.github/workflows/`). Coverage goes to Codecov through OIDC, without a token: [[concepts/codecov-upload]].

## Layout
- `R/` `ukhp_get()`, `ukppd_get()`, `uktrans_get()`; `build-sparql.R` writes the queries, `query.R` sends them
- `data/` postcode lookup tables. `pc` was renamed `uklr_pc` in 1.0.3
- `app/` a Shiny demo, not part of the package
- The pkgdown site is deployed to `gh-pages` by the workflow

## Pages
- [HM Land Registry](integrations/land-registry.md): the endpoint and what breaks

Related: [[projects/hopi/hopi]] and [[projects/ukdash/ukdash]] depend on this package. [[conventions]].
