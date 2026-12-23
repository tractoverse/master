# Getting started with master

``` r

library(master)
```

`master` — the **Multivariate Axonal Simulator for Tractography
Evaluation** — generates realistic white-matter bundles (fascicles) with
microstructural attributes for evaluating diffusion-MRI tractography. It
implements the functional-data-analysis (FDA) generative design of the
MASTER model: a reference centerline pathway is perturbed by zero-mean
functional random fields of axons, expressed in a B-spline basis with
exponentially autocorrelated Gaussian coefficients.

Everything `master` produces is built on the `fiber` package’s S7
classes: `streamline`, `bundle` and `bundle_set`. That means the objects
you simulate drop straight into the `rtists` visualization stack.

## A first bundle

The simplest workflow has three steps: build a centerline, populate it
with axons, and look at the result.

### 1. Build a centerline

[`generate_centerline()`](https://tractoverse.github.io/master/reference/generate_centerline.md)
assembles a single reference mean-pathway. The central interaction
segment is exactly straight for `interaction_length` units, and the two
equal arms bend smoothly (C1) by `angle` radians:

``` r

cl <- generate_centerline(angle = 0.6, arm_length = 1,
                          interaction_length = 2, n_points = 200)
head(cl)
#>                 X             Y Z
#> [1,] 0.0005503155 -0.0003764911 0
#> [2,] 0.0171428365 -0.0117219054 0
#> [3,] 0.0337517165 -0.0230433519 0
#> [4,] 0.0503923322 -0.0343180894 0
#> [5,] 0.0670792136 -0.0455242228 0
#> [6,] 0.0838259714 -0.0566406566 0
```

The result is a `n_points` x 3 matrix with columns `X`, `Y`, `Z`,
already reparametrized by curvilinear arc length. You can rotate the
whole pathway in the axial plane with `rotation` or add a vertical bend
with `vertical_bend`:

``` r

cl_rot <- generate_centerline(rotation = pi / 2, vertical_bend = 0.3,
                              n_points = 100)
```

### 2. Populate it with axons

[`create_axons()`](https://tractoverse.github.io/master/reference/create_axons.md)
draws `n_axons` streamlines as the centerline plus a zero-mean
functional perturbation, and returns them as a
[`fiber::bundle`](https://tractoverse.github.io/fiber/reference/bundle.html):

``` r

b <- create_axons(cl, n_axons = 20, n_basis = 8, variance = 0.02,
                  autocorrelation = 2, seed = 1)
fiber::is_bundle(b)     # TRUE
#> [1] TRUE
b@n_streamlines         # 20
#> [1] 20
```

Two arguments control how the bundle is shaped:

- `n_basis`: the number of B-spline basis functions used to expand each
  functional perturbation. More basis functions allow more spatially
  localized departures from the centerline.
- `autocorrelation`: the exponential autocorrelation length of the
  Gaussian coefficients. Larger values yield smoother, more coherent
  streamlines; smaller values yield wigglier ones.

Set `seed` for reproducible bundles, and pass `radius` to record a
per-point streamline radius attribute.

### 3. The anatomical plausibility plot

A quick visual check that the perturbation behaves as intended is to
look at the streamlines projected on the main bending plane:

``` r

cl_df <- as.data.frame(cl)
b_df  <- do.call(rbind, lapply(seq_len(b@n_streamlines), function(i) {
  cbind(data.frame(axon = i), as.data.frame(b@streamlines[[i]]@points))
}))
plot(cl_df$X, cl_df$Z, type = "l", col = "firebrick", lwd = 2,
     xlab = "X", ylab = "Z", main = "Bundle on the bending plane")
lines(b_df$X, b_df$Z, col = adjustcolor("black", alpha.f = 0.4))
```

![](master_files/figure-html/fig-plane-1.png)

Figure 1: A 20-axon bundle projected onto the X-Z plane. The straight
central interaction segment and the smoothly bending arms are visible.

The red line is the reference centerline, the grey lines the perturbed
axons: they cluster coherently around it, with the largest spread where
the arms curve.

## Pre-assembled scenarios

Rather than assembling centerlines by hand,
[`simulate_scenario()`](https://tractoverse.github.io/master/reference/simulate_scenario.md)
builds one of the five canonical fascicle configurations that
tractography algorithms are typically evaluated against — `"bending"`,
`"fanning"`, `"merging"`, `"kissing"` and `"crossing"`:

``` r

sc <- simulate_scenario("crossing", n_axons = 10, seed = 1)
fiber::is_bundle_set(sc)    # TRUE
#> [1] TRUE
sc@n_bundles                # 2
#> [1] 2
```

`"bending"` and `"fanning"` return a single bundle; `"merging"`,
`"kissing"` and `"crossing"` return two bundles that interact in the
central segment, identified by their `id_from_input_names` bundle
attribute. The two-bundle configurations take a `separation` argument
controlling how far apart the two reference pathways are:

``` r

sc@bundle_data$id_from_input_names
#> [1] "bundle1" "bundle2"
sc@bundle_data$role
#> [1] "crossing" "crossing"
```

## Visualizing with rtists

If `rtists` is installed, bundles and bundle sets render directly in an
interactive 3D viewer (three.js by default, or plotly). From a plain R
session this opens in your browser; in Positron it appears in the Viewer
pane, and in the rendered HTML it is embedded as an interactive widget:

``` r

if (requireNamespace("rtists", quietly = TRUE)) {
  rtists::plot3d(sc)
} else {
  cat("rtists is not installed; skipping the interactive 3D widget.\n")
}
```

Figure 2

The default `backend = "threejs"` requires no extra packages. If you
prefer the plotly backend and have the `plotly` package installed, pass
`backend = "plotly"` instead.

## Exporting to CSV

To feed downstream tractography tools,
[`generate_csv()`](https://tractoverse.github.io/master/reference/generate_csv.md)
writes every streamline as one line of a plain-text CSV using the master
column layout: file name, running point counter, and the `X`, `Y`, `Z`
coordinates, plus an optional per-point attribute column
(`attribute = "radius"`, for example):

``` r

f <- tempfile(fileext = ".csv")
generate_csv(sc, f)
readLines(f, n = 2)
#> [1] "\"File\",\"Point\",\"X\",\"Y\",\"Z\",\"Tract\""                                         
#> [2] "\"file1cbe3e2f1cad.csv\",0,-0.0880087949685234,-0.0807415737490649,0.0601182719050037,1"
```

## Next steps

- Read the reference pages for the exact argument semantics:
  [`?generate_centerline`](https://tractoverse.github.io/master/reference/generate_centerline.md),
  [`?create_axons`](https://tractoverse.github.io/master/reference/create_axons.md),
  [`?simulate_scenario`](https://tractoverse.github.io/master/reference/simulate_scenario.md),
  [`?generate_centerline_pair`](https://tractoverse.github.io/master/reference/generate_centerline_pair.md),
  [`?generate_csv`](https://tractoverse.github.io/master/reference/generate_csv.md).
- Dip into the `fiber` and `rtists` packages to learn how to manipulate,
  resample and render the returned objects.

## References

Francesco Passarotto (2016). *MASTER: a multivariate axonal simulator
for tractography evaluation in R towards reliable reconstruction of
brain white matter fascicles*. Master’s thesis, Politecnico di Milano.
https://www.politesi.polimi.it/handle/10589/120661
