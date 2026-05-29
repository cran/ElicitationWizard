test_that("dist_density returns numeric vector for Normal", {
  x <- seq(-3, 3, length.out = 50)
  d <- dist_density("Normal", c(mean=0, sd=1), x)
  expect_true(is.numeric(d))
  expect_equal(length(d), 50)
  expect_true(all(d >= 0))
})

test_that("dist_density returns NULL for invalid params", {
  expect_null(dist_density("Normal", c(mean=0, sd=-1), 0))
})

test_that("dist_density returns numeric for Gamma", {
  x <- seq(0.01, 5, length.out = 30)
  d <- dist_density("Gamma", c(shape=2, rate=1), x)
  expect_true(is.numeric(d))
  expect_true(all(d >= 0))
})

test_that("dist_density Half-Normal is zero for negative x", {
  d <- dist_density("Half-Normal", c(sigma=1), c(-1, 0, 1))
  expect_equal(d[1], 0)
  expect_true(d[3] > 0)
})

test_that("dist_density Student-t works with 3 params", {
  x <- seq(-3, 3, length.out = 20)
  d <- dist_density("Student-t", c(df=5, location=0, scale=1), x)
  expect_true(is.numeric(d))
  expect_true(all(d >= 0))
})

test_that("dist_density returns NULL for unknown family", {
  expect_null(dist_density("MyDist", c(a=1), 0))
})
