## R CMD check results

0 errors | 0 warnings | 0 notes

## Resubmission

This version fixes the ERRORs reported in the CRAN check results for huito 0.2.8
("checking examples" and "re-building of vignette outputs"). They were caused by
image URLs under `https://flavjack.github.io/` that now return 404 after the
maintainer's GitHub username changed from `Flavjack` to `flozanoisla`.

* Image URLs in examples and vignettes now point to the project domains
  (`https://inkaverse.com/` and `https://huito.inkaverse.com/`).
* `URL` and `BugReports` in DESCRIPTION now point to
  <https://github.com/flozanoisla/huito>.
