test_that("parse_prior_distribution finds a Normal distribution", {
  text <- "I recommend Normal(mean=0.5, sd=0.1) for this parameter."
  r <- parse_prior_distribution(text)
  expect_true(any(grepl("Normal", r)))
})

test_that("parse_prior_distribution finds multiple distributions", {
  text <- "alpha ~ Gamma(2, 0.5)\nbeta ~ Exponential(rate=0.1)"
  r <- parse_prior_distribution(text)
  expect_true(length(r) >= 2)
})

test_that("parse_prior_distribution returns 'Could not parse' for empty input", {
  expect_equal(parse_prior_distribution(""), "Could not parse")
  expect_equal(parse_prior_distribution(NULL), "Could not parse")
})

test_that("parse_prior_distribution deduplicates identical distributions", {
  text <- "Normal(mean=0, sd=1)\nNormal(mean=0, sd=1)"
  r <- parse_prior_distribution(text)
  expect_equal(sum(grepl("Normal\\(mean=0", r)), 1)
})
