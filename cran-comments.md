## R CMD check results

0 errors | 0 warnings | 0 notes

* This is a new release.

## Check environments

* Local (`R CMD check --as-cran`): 0 errors | 0 warnings | 2 NOTEs —
  "New submission" (expected on first submission) and "README.md cannot be
  checked without pandoc" (pandoc not on local PATH; CRAN has pandoc).
* GitHub Actions (R-CMD-check workflow, all green on commit `30fe705`):
  R release + devel + oldrel-1 on Ubuntu, R release on macOS and Windows.
* R-hub: check ran on linux, windows and macos platforms (R release and
  devel).
* win-builder: R release and R devel.
