test_that("validate_dist_params returns NULL for valid Normal", {
  expect_null(validate_dist_params("Normal", c(mean=0, sd=1)))
})

test_that("validate_dist_params errors on sd <= 0", {
  expect_type(validate_dist_params("Normal", c(mean=0, sd=0)), "character")
  expect_type(validate_dist_params("Normal", c(mean=0, sd=-1)), "character")
})

test_that("validate_dist_params returns NULL for valid Gamma", {
  expect_null(validate_dist_params("Gamma", c(shape=2, rate=0.5)))
})

test_that("validate_dist_params errors on Gamma shape <= 0", {
  expect_type(validate_dist_params("Gamma", c(shape=0, rate=1)), "character")
})

test_that("validate_dist_params returns NULL for valid Beta", {
  expect_null(validate_dist_params("Beta", c(alpha=2, beta=3)))
})

test_that("validate_dist_params errors on Beta alpha <= 0", {
  expect_type(validate_dist_params("Beta", c(alpha=0, beta=1)), "character")
})

test_that("validate_dist_params returns NULL for valid Uniform", {
  expect_null(validate_dist_params("Uniform", c(min=0, max=1)))
})

test_that("validate_dist_params errors when Uniform min >= max", {
  expect_type(validate_dist_params("Uniform", c(min=1, max=0)), "character")
  expect_type(validate_dist_params("Uniform", c(min=1, max=1)), "character")
})

test_that("validate_dist_params returns NULL for valid Student-t", {
  expect_null(validate_dist_params("Student-t", c(df=5, location=0, scale=1)))
})

test_that("validate_dist_params errors on Student-t df <= 0", {
  expect_type(validate_dist_params("Student-t", c(df=0, location=0, scale=1)), "character")
})

test_that("validate_dist_params returns NULL for unknown family", {
  expect_null(validate_dist_params("MyCustomDist", c(a=1, b=2)))
})
