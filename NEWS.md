*This file follows the CRAN `?news` recommendations for Markdown news files.*

# uklr 1.0.4

uklr is no longer on CRAN. Install it from GitHub with `remotes::install_github("kvasilopoulos/uklr")`.

## Bug fixes

* Queries that match one row now return the same columns as any other query. `ukhp_get()` and `uktrans_get()` failed, and `ukppd_get()` lost the columns of `item` and `optional_item` (#5).
* An `optional_item` that no transaction has is now a column of `NA`. It used to be left out.
* `uktrans_get()` now uses the query modifiers `limit`, `offset` and `order_by`, which it ignored.

# uklr 1.0.3

## Bug fixes

* Fixed single-row transaction result handling in `ukppd_get()` (#5).
* Renamed `pc` dataset to `uklr_pc` to avoid naming conflicts with user variables (#4).
* Added missing `lifecycle` dependency to DESCRIPTION.
* Fixed data object naming in `uklr_pc.rda` file.
* Added proper documentation for `uklr_pc` dataset.

## Breaking changes

* Dataset `pc` has been renamed to `uklr_pc`. Update any code that directly references `pc` to use `uklr_pc` instead.

## Maintenance

* Adjusted `NEWS.md` format to comply with CRAN `?news` requirements (no functional changes).

# uklr 1.0.2

## Bug fixes

* `uktrans_get` is fixed when `start_date` is used (#2)
* Extra layer of of NULL returns to fail gracefully with an informative message.
* Removed travis & appveyor and using gh_actions instead.
* Using gh-pages to create the pkgdown website.
* Created an app as vignette page to search with the help of `uklr`.

# uklr 1.0.1

## Fixed Bugs

* Fixed `ukppd_get()` when choosing `item` and optional `item arguments`
* `ukppd_avail_postcodes()` now returns available postcodes in england and wales

## Functions

* Function `get_query()` has been renamed to `retrieve_query()`
* `get_query()` returns formatted `sparql` query
* The `ukppd_get()` item returns the whole URI and now will only return the info needed. For example for `item=propertyType` it would return the whole URI `http://landregistry.data.gov.uk/def/common/semi-detached` while now just `semi-detahed`.

# uklr 1.0.0

* Added a `NEWS.md` file to track changes to the package.
