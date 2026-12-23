## R CMD check results

0 errors | 0 warnings | 1 note

* Size of tarball: the size comes from the example labels (PDF and images)
  embedded in the vignettes. It is similar to the previous version on CRAN (0.2.9).

## Security update

This version fixes a security problem present in huito 0.2.9, reported by a user,
so we would like to update the package soon after the previous release.

* `label_print()` built R code with the values of the user data and evaluated it.
  A crafted value in the data or in a design file could run commands. The values
  are now passed directly to the functions and are never evaluated.
* Image options only accept a list of 'magick' functions with constant arguments.
* Added tests for these cases.
