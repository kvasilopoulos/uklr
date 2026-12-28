context("build-sparql")

skip_if_offline()
skip_if_http_error()

test_that("basic query", {
  expect_error(ukhp_get(), NA)
  expect_error(ukppd_get(), NA)
  expect_error(uktrans_get(), NA)
})


test_that("wrong queries", {
  expect_error(ukhp_get(region = "wrong-region"))
  expect_error(ukhp_get(item = "wrong-item"))

  expect_error(ukppd_get(postcode = "wrong-postcode"))
  expect_error(ukppd_get(item = "wrong-item"))
  expect_error(ukppd_get(optional = "wrong-optional-item"))
  expect_error(uktrans_get(item = "wrong-item"))
  expect_error(uktrans_get(region = "wrong-region"))
})

test_that("avail",{
  expect_equal(ukhp_avail_items_ref(),
         c("refMonth", "refRegion", "refPeriodStart", "refPeriodDuration"))
  expect_error(ukhp_avail_date_last(), NA)
  expect_error(ukhp_avail_date_span(), NA)
})

test_that("ons", {


  # expect_error(ons_lookup(), NA)
  # expect_error(ons_countries(), NA)
  # expect_error(ons_regions(), NA)
  # expect_error(ons_eng_counties(), NA)
  # expect_error(ons_la(), NA)
  #
  # expect_error(ons_nuts1(), NA)
  # expect_error(ons_nuts2(), NA)
  # expect_error(ons_nuts3(), NA)
  # expect_error(ons_lad(), NA)
  expect_error(ons_pc(), NA)
})

test_that("def",{
  expect_error(uklr_def(), NA)
  expect_error(ukhp_def(), NA)
  expect_error(ukppd_def(), NA)
  expect_error(uktrans_def(), NA)
})

test_that("browse", {
  skip_if_interactive()
  expect_equal(uklr_browse(), "http://landregistry.data.gov.uk")
  expect_equal(ukhp_browse(), "http://landregistry.data.gov.uk/def/ukhpi")
  expect_equal(ukppd_browse(), "http://landregistry.data.gov.uk/def/ppi")
  expect_equal(uktrans_browse(), "http://landregistry.data.gov.uk/def/trans")
})

test_that("one-row results have the same columns as many-row results (Issue #5)", {
  one <- ukppd_get("N13 5UR", item = "propertyType", end_date = "2017-01-01")
  many <- ukppd_get("PL6 8RU", item = "propertyType")
  expect_equal(nrow(one), 1)
  expect_equal(one$amount, 1585560)
  expect_equal(sapply(one, class), sapply(many, class))

  one <- ukhp_get("newport", start_date = "2020-01-01", end_date = "2020-01-31")
  many <- ukhp_get("newport", limit = 3)
  expect_equal(nrow(one), 1)
  expect_equal(sapply(one, class), sapply(many, class))

  one <- uktrans_get(region = "East Anglia", start_date = "2012-01-01",
                     end_date = "2012-01-31")
  many <- uktrans_get(region = "East Anglia")
  expect_equal(nrow(one), 1)
  expect_equal(sapply(one, class), sapply(many, class))
})

test_that("ukhp_get returns only the selected items", {
  expect_named(ukhp_get("newport", item = "salesVolume", limit = 3),
               c("region", "date", "salesVolume"))
})

test_that("uktrans_get passes on the query modifiers", {
  first <- uktrans_get(region = "East Anglia", order_by = "date", limit = 5)
  expect_equal(nrow(first), 5)
  expect_false(is.unsorted(first$date))
  second <- uktrans_get(region = "East Anglia", order_by = "date", limit = 4,
                        offset = 1)
  expect_equal(second$date, first$date[-1])
})

test_that("multiple transactions are handled correctly", {
  result <- ukppd_get("PL6 8RU")
  expect_s3_class(result, "tbl_df")
  expect_true(nrow(result) > 0)
  expect_equal(ncol(result), 4)
})
