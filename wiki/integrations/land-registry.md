---
title: HM Land Registry
type: concept
status: active
created: 2026-12-27
updated: 2026-12-28
sources: []
tags: [vendor, scraping]
verified_commit: 7c266c34d7387e2e24c9350e1dd699e930304470
files: [R]
---
# HM Land Registry

The package sends SPARQL queries to `http://landregistry.data.gov.uk/landregistry/query`.

## Auth
None.

## Data exchanged
A query goes in the URL; results come back as SPARQL JSON and are turned into a tibble. The query that was sent is kept on the result (`retrieve_query()`). The columns come from `head$vars` in the response, because the rows leave out any variable without a value; reading only the rows loses columns.

## Failure modes
- Item and region names are checked against the live endpoint before each query, so one call makes several requests.
- The `ons_*` lookup functions stop with a deprecation error, because the ONS open data API they used is gone.
- Network failures give a message and `NULL`, not an error.

## Code and docs
`process_request()` in `R/query.R` is shared by every function.

Related: [[projects/uklr/uklr]], [[conventions]].
