test_that("columns do not depend on the number of rows or on missing values", {
  json <- function(...) {
    paste0('{"head": {"vars": ["a", "b"]}, "results": {"bindings": [',
           paste(..., sep = ","), "]}}")
  }
  full <- '{"a": {"value": "1"}, "b": {"value": "2"}}'
  no_b <- '{"a": {"value": "3"}}'

  expect_equal(process_json(json(full)), tibble::tibble(a = "1", b = "2"))
  expect_equal(process_json(json(full, no_b)),
               tibble::tibble(a = c("1", "3"), b = c("2", NA)))
  expect_equal(process_json(json(no_b)),
               tibble::tibble(a = "3", b = NA_character_))
  expect_equal(process_json(json()),
               tibble::tibble(a = character(), b = character()))
})
