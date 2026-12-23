# Tests for the `.abort()` helper, the base-R fallback when cli is not
# installed, and the `.plain_message()` markup stripper.

# cli branch (cli is installed in this environment): the error is a cli/rlang
# error and the {.arg} markup is resolved to backticked argument names.
err <- tryCatch(master:::generate_centerline(angle = 0.5, n_points = 1),
  error = identity)
expect_true(inherits(err, "error"))
expect_true(grepl("`n_points` must be at least 2.", conditionMessage(err), fixed = TRUE))

# The radius error carries an interpolated severity-2 line ("i" bullet) when
# cli is present; the explicit plain-text fallback equals it without markup.
cl <- master:::generate_centerline(angle = 0.5, n_points = 20)
err <- tryCatch(master:::create_axons(cl, n_axons = 3, radius = 1:5), error = identity)
expect_true(grepl("Got length 5 for 20", conditionMessage(err), fixed = TRUE))

# .plain_message() strips all cli inline markup to plain text.
expect_equal(
  master:::.plain_message("{.arg n_points} must be at least 2."),
  "n_points must be at least 2."
)
expect_equal(
  master:::.plain_message("{.arg x} must be a fiber bundle_set, bundle or streamline."),
  "x must be a fiber bundle_set, bundle or streamline."
)
expect_equal(
  master:::.plain_message(c("{.arg radius} must be a scalar.",
                            "i" = "Got length {length(radius)} for {n} points.")),
  c("radius must be a scalar.", "i" = "Got length {length(radius)} for n points.")
)
