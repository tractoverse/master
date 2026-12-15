# Tests for CSV export.

cl <- generate_centerline(angle = 0.5, n_points = 20)
b <- create_axons(cl, n_axons = 3, radius = 0.1, seed = 1)

f <- tempfile(fileext = ".csv")
expect_identical(generate_csv(b, f), f)
d <- read.csv(f)
# 3 streamlines x 20 points each.
expect_identical(nrow(d), 60L)
expect_true(all(c("X", "Y", "Z") %in% colnames(d)))

f2 <- tempfile(fileext = ".csv")
generate_csv(b, f2, attribute = "curvature")
d2 <- read.csv(f2)
expect_true("curvature" %in% colnames(d2))

# bundle_set input: all streamlines from every bundle are exported.
bs <- fiber::bundle_set(bundles = list(b, b))
f3 <- tempfile(fileext = ".csv")
generate_csv(bs, f3)
d3 <- read.csv(f3)
# 2 bundles x (3 streamlines x 20 points).
expect_identical(nrow(d3), 120L)

# streamline input: a single streamline is exported as one tract.
f4 <- tempfile(fileext = ".csv")
generate_csv(b[[1]], f4)
d4 <- read.csv(f4)
expect_identical(nrow(d4), 20L)
expect_identical(unique(d4$Tract), 1L)

# Invalid input errors.
expect_error(generate_csv("not a fiber object", tempfile(fileext = ".csv")))
