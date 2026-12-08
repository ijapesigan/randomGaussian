## ---- test-randomGaussian-random-gaussian-eigen-dot
lapply(
  X = 1:3,
  FUN = function(k,
                 text) {
    testthat::skip_on_cran()
    message(text)
    sigma <- stats::toeplitz(x = (k:1) / k)
    testthat::test_that(
      desc = paste(text, k, "identity input reproduces Sigma"),
      code = {
        x <- randomGaussian:::.RandomGaussianEigen(
          Z = diag(x = k),
          eigen = eigen(x = sigma, symmetric = TRUE)
        )
        testthat::expect_equal(
          object = crossprod(x = x),
          expected = sigma
        )
      }
    )
    testthat::test_that(
      desc = paste(text, k, "signs of the eigenvectors do not matter"),
      code = {
        set.seed(seed = 42)
        z <- randomGaussian:::.RandomGaussianZ(n = 10, k = k)
        decomposition <- eigen(x = sigma, symmetric = TRUE)
        flipped <- decomposition
        flipped$vectors[, 1] <- -flipped$vectors[, 1]
        testthat::expect_equal(
          object = randomGaussian:::.RandomGaussianEigen(
            Z = z,
            eigen = flipped
          ),
          expected = randomGaussian:::.RandomGaussianEigen(
            Z = z,
            eigen = decomposition
          )
        )
      }
    )
    testthat::test_that(
      desc = paste(text, k, "same draws as the singular value decomposition"),
      code = {
        set.seed(seed = 42)
        z <- randomGaussian:::.RandomGaussianZ(n = 10, k = k)
        testthat::expect_equal(
          object = randomGaussian:::.RandomGaussianEigen(
            Z = z,
            eigen = eigen(x = sigma, symmetric = TRUE)
          ),
          expected = randomGaussian:::.RandomGaussianSVD(
            Z = z,
            svd = svd(x = sigma)
          )
        )
      }
    )
  },
  text = "test-randomGaussian-random-gaussian-eigen-dot"
)
