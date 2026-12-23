# master 0.1.0

* Initial CRAN release.

## Features

* `generate_centerline()` builds a reference centerline pathway: a flat
  central interaction segment with smooth bending arms, assembled by
  tangent-angle integration and reparametrized by curvilinear arc length.
* `generate_centerline_pair()` creates the two rotated-and-shifted
  centerlines of a crossing configuration.
* `create_axons()` perturbs a centerline by zero-mean functional random
  fields of axons expressed in a B-spline basis with exponentially
  autocorrelated Gaussian coefficients.
* `simulate_scenario()` simulates a full scenario (multiple bundles with a
  shared microstructural-attribute design).
* `generate_csv()` exports simulated bundles to CSV for downstream
  tractography evaluation pipelines.
* Ships a "Getting started" vignette (`.qmd`), including 3D interactive
  visualization with `rtists`.

## Dependencies

* `Imports` is minimal: the package depends only on `fiber`.
* `cli` is optional: errors use `cli::cli_abort()` when it is installed and
  a plain base R message otherwise.
* The `plot()` convenience for fiber objects was removed; visualize with
  `rtists::plot3d()` directly.
