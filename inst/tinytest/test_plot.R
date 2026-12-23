# Tests for the convenience plot() dispatch to rtists::plot3d().

cl <- generate_centerline(angle = 0.5, arm_length = 1, interaction_length = 2, n_points = 60)
b <- create_axons(cl, n_axons = 3, radius = 0.1, seed = 1)
bundle_set <- fiber::bundle_set(bundles = list(b))

# With rtists installed, plotting returns the plot3d result invisibly and
# does not error.
if (requireNamespace("rtists", quietly = TRUE)) {
  expect_silent(master:::plot_fiber_object(b))
} else {
  # The fallback message is the only observable behaviour without rtists.
  expect_stdout(master:::plot_fiber_object(b), "Install the 'rtists' package")
}

# The fallback branch: when rtists is not installed, plot() prints a hint and
# returns the object invisibly. Mock the is_pkg_available() seam to simulate
# an absent rtists (mockthat cannot mock base requireNamespace() directly, so
# the seam lives in master's namespace and is patched via mock_env).
if (requireNamespace("mockthat", quietly = TRUE)) {
  mockthat::with_mock(
    `is_pkg_available` = function(package, ...) FALSE,
    mock_env = asNamespace("master"),
    expect_stdout(master:::plot_fiber_object(b), "Install the 'rtists' package")
  )
}

# The types dispatch through the plot() S7 methods. (Skipped under covr:
# its code tracing breaks S7 registration for plot, so the call would fall
# through to plot.default; the native suite and CRAN exercise it normally.)
if (!requireNamespace("covr", quietly = TRUE) || !covr::in_covr()) {
  expect_silent(plot(b))
  expect_silent(plot(b[[1]]))
  expect_silent(plot(bundle_set))
}
