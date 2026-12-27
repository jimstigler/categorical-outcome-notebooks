# CourseKata teaching helper: unweighted K-nearest-neighbor probability models
#
# model <- knn_prob(passed ~ study_hours + prior_gpa, data = training_data, k = 25)
# predict(model, newdata = test_data)
#
# This deliberately small helper accepts a binary (numeric 0/1) response
# and one or more named numeric predictors. The model retains the reference
# observations. Distances are Euclidean, in training-sample SD units by
# default; every selected neighbor gets equal weight. At a distance tie
# the earlier reference-data row comes first. Exactly k cases are used.
# No outcome from newdata is used in prediction.

knn_prob <- function(formula, data, k = 25, standardize = TRUE) {
  if (!inherits(formula, "formula") || length(formula) != 3L ||
      !is.name(formula[[2L]])) {
    stop("Use a formula such as passed ~ study_hours + prior_gpa.")
  }
  tt <- stats::terms(formula, data = data)
  response <- as.character(formula[[2L]])
  predictors <- attr(tt, "term.labels")
  if (!length(predictors) || any(!predictors %in% names(data)) ||
      !response %in% names(data) || response %in% predictors ||
      any(attr(tt, "order") != 1L)) {
    stop("Use separate named predictor variables, joined by +.")
  }
  if (nrow(data) < 2L) stop("Use at least two reference observations.")
  if (length(k) != 1L || !is.numeric(k) || !is.finite(k) ||
      k < 1 || k != floor(k) || k > nrow(data)) {
    stop("k must be a whole number between 1 and the number of reference observations.")
  }
  if (length(standardize) != 1L || !is.logical(standardize) ||
      is.na(standardize)) stop("standardize must be TRUE or FALSE.")
  y <- data[[response]]
  if (!is.numeric(y) || anyNA(y) || !all(y %in% c(0, 1))) {
    stop("The outcome must be numeric, coded 0 or 1, with no missing values.")
  }
  if (!all(vapply(data[predictors], is.numeric, logical(1)))) {
    stop("All predictors must be numeric.")
  }
  x <- as.matrix(data[predictors])
  if (any(!is.finite(x))) stop("Predictors cannot contain missing or infinite values.")
  center <- colMeans(x)
  spread <- if (standardize) apply(x, 2, stats::sd) else rep(1, ncol(x))
  if (any(!is.finite(spread) | spread == 0)) {
    stop("Each standardized predictor must have nonzero variation in the reference data.")
  }
  x <- sweep(sweep(x, 2, center, "-"), 2, spread, "/")
  structure(list(formula = formula, predictors = predictors, x = x, y = y,
                 k = as.integer(k), center = center, spread = spread,
                 standardize = standardize), class = "knn_prob")
}

predict.knn_prob <- function(object, newdata = NULL, ...) {
  if (is.null(newdata)) {
    # Training predictions deliberately allow the observation itself as a
    # neighbor, illustrating the difference from held-out prediction.
    x_new <- object$x
  } else {
    if (!all(object$predictors %in% names(newdata))) {
      stop("newdata must contain every predictor in the model formula.")
    }
    if (!all(vapply(newdata[object$predictors], is.numeric, logical(1)))) {
      stop("New predictor values must be numeric.")
    }
    x_new <- as.matrix(newdata[object$predictors])
    if (any(!is.finite(x_new))) stop("New predictor values must be finite.")
    x_new <- sweep(sweep(x_new, 2, object$center, "-"), 2, object$spread, "/")
  }
  if (object$k == length(object$y)) return(rep(mean(object$y), nrow(x_new)))
  vapply(seq_len(nrow(x_new)), function(i) {
    delta <- sweep(object$x, 2, x_new[i, ], "-")
    distance2 <- rowSums(delta^2)
    # Round only for tie handling: equal distances can differ in floating
    # point arithmetic. Break ties in the original reference-data order.
    nearest <- order(round(distance2, 12), seq_along(distance2))[seq_len(object$k)]
    mean(object$y[nearest])
  }, numeric(1), USE.NAMES = FALSE)
}

print.knn_prob <- function(x, ...) {
  cat("K-nearest neighbors: ", paste(deparse(x$formula), collapse = " "), "\n", sep = "")
  cat("Reference observations:", length(x$y), "\n")
  cat("Number of neighbors (k):", x$k, "\n")
  cat("Distance:", if (x$standardize) "standardized predictors" else "original predictor units", "\n")
  invisible(x)
}

# Instructor-provided helper for exploring model flexibility. It fits the
# same unweighted KNN model for each k using ONLY training_data, and
# returns ordinary (self-inclusive) training and separate test Brier scores.
knn_brier_curve <- function(formula, training_data, test_data, k_values) {
  outcome <- as.character(formula[[2L]])
  train_y <- training_data[[outcome]]
  test_y <- test_data[[outcome]]
  if (!is.numeric(test_y) || anyNA(test_y) || !all(test_y %in% c(0, 1))) {
    stop("test_data must contain the numeric 0/1 outcome.")
  }

  results <- lapply(k_values, function(k) {
    model <- knn_prob(formula, data = training_data, k = k)
    data.frame(k = k,
               training = mean((train_y - predict(model))^2),
               test = mean((test_y - predict(model, newdata = test_data))^2))
  })
  result <- do.call(rbind, results)
  # Long form, so gf_line() can overlay the two curves.
  rbind(data.frame(k = result$k, brier = result$training, sample = "Training"),
        data.frame(k = result$k, brier = result$test, sample = "Test"))
}
