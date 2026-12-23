# Changelog

## master 0.1.0

- Initial CRAN release.

### Features

- [`generate_centerline()`](https://tractoverse.github.io/master/reference/generate_centerline.md)
  builds a reference centerline pathway: a flat central interaction
  segment with smooth bending arms, assembled by tangent-angle
  integration and reparametrized by curvilinear arc length.
- [`generate_centerline_pair()`](https://tractoverse.github.io/master/reference/generate_centerline_pair.md)
  creates the two rotated-and-shifted centerlines of a crossing
  configuration.
- [`create_axons()`](https://tractoverse.github.io/master/reference/create_axons.md)
  perturbs a centerline by zero-mean functional random fields of axons
  expressed in a B-spline basis with exponentially autocorrelated
  Gaussian coefficients.
- [`simulate_scenario()`](https://tractoverse.github.io/master/reference/simulate_scenario.md)
  simulates a full scenario (multiple bundles with a shared
  microstructural-attribute design).
- [`generate_csv()`](https://tractoverse.github.io/master/reference/generate_csv.md)
  exports simulated bundles to CSV for downstream tractography
  evaluation pipelines.
- Ships a “Getting started” vignette (`.qmd`), including 3D interactive
  visualization with `rtists`.

### Dependencies

- `Imports` is minimal: the package depends only on `fiber`.
- `cli` is optional: errors use
  [`cli::cli_abort()`](https://cli.r-lib.org/reference/cli_abort.html)
  when it is installed and a plain base R message otherwise.
- The [`plot()`](https://rdrr.io/r/graphics/plot.default.html)
  convenience for fiber objects was removed; visualize with
  [`rtists::plot3d()`](https://tractoverse.github.io/rtists/reference/plot3d.html)
  directly.
