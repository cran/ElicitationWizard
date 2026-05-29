test_that("parse_dist_params parses named params", {
  r <- parse_dist_params("Normal(mean=0, sd=1)")
  expect_equal(r$family, "Normal")
  expect_equal(unname(r$params["mean"]), 0)
  expect_equal(unname(r$params["sd"]), 1)
})

test_that("parse_dist_params parses positional params", {
  r <- parse_dist_params("Gamma(2, 0.5)")
  expect_equal(r$family, "Gamma")
  expect_equal(unname(r$params["shape"]), 2)
  expect_equal(unname(r$params["rate"]), 0.5)
})

test_that("parse_dist_params normalises Log-Normal family name", {
  r <- parse_dist_params("LogNormal(meanlog=1, sdlog=0.5)")
  expect_equal(r$family, "Log-Normal")
})

test_that("parse_dist_params handles Student-t with 3 params", {
  r <- parse_dist_params("Student-t(df=5, location=0, scale=1)")
  expect_equal(r$family, "Student-t")
  expect_equal(unname(r$params["df"]), 5)
  expect_equal(unname(r$params["location"]), 0)
  expect_equal(unname(r$params["scale"]), 1)
})

test_that("parse_dist_params returns NULL for Dirichlet", {
  expect_null(parse_dist_params("Dirichlet(1, 1, 1)"))
})

test_that("parse_dist_params returns NULL for Binomial", {
  expect_null(parse_dist_params("Binomial(10, 0.5)"))
})

test_that("parse_dist_params returns NULL for non-numeric params", {
  expect_null(parse_dist_params("Normal(mean=a, sd=b)"))
})

test_that("parse_dist_params handles Half-Cauchy single positional arg as scale", {
  r <- parse_dist_params("Half-Cauchy(2.5)")
  expect_equal(unname(r$params["scale"]), 2.5)
})
