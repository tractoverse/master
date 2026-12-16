## R CMD check results

0 errors | 0 warnings | 0 notes

* This is a new release.

## Check environments

* Local (`R CMD check --as-cran`): 0 errors | 0 warnings | 3 NOTEs, all
  environmental:
  * "New submission" (expected on first submission);
  * "Files 'README.md' or 'NEWS.md' cannot be checked without 'pandoc'"
    (pandoc not on local PATH; CRAN has pandoc);
  * HTML manual validation skipped because the local HTML Tidy is too old
    (CRAN checks with its own tooling).
* GitHub Actions (R-CMD-check workflow, all green on commit `dae9946`):
  R release + devel + oldrel-1 on Ubuntu, R release on macOS and Windows,
  plus pkgdown and test-coverage.
* R-hub: full `schematic-morpho` matrix on commit `dae9946` — 35 of 37
  platforms green (linux, macos-arm64, m1-san, windows and all clang/gcc/
  sanitizer/valgrind/vnu containers). Two exceptions, both unrelated to the
  package:
  * `rchk` was not run: `master` is a pure R package with no compiled code,
    so the rchk checker has no shared library to analyze.
  * `macos` (R-devel) failed inside `r-hub/actions/setup-r@v1` while
    installing `qpdf` via Homebrew ("The process '/usr/local/bin/brew'
    failed with exit code 1"), before any package step ran — an
    infrastructure issue on that rhub runner, unrelated to the package.
* win-builder: R release and R devel.
