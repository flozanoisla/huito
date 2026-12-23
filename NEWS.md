# huito 0.3.0

## Security

- `label_print()` no longer evaluates the fieldbook values or the design options as R code. Before, a crafted value in the data or in a `.json` design could run commands on the computer that prints the labels. Update if you print fieldbooks or designs from other people. Thanks to [kta1kri](https://github.com/kta1kri) for the report.
- `include_image(opts = )` and `image_import(opts = )` only accept `magick` functions that transform the image (e.g. `image_rotate(90)`), with constant values as arguments.
- Images must be an existing file or an `http(s)` URL. `label_load()` checks the extension of the images embedded in a design.

## Bug fixes

- Values with quotes or backslashes (e.g. `O'Neill`) are printed as they are. Before, they stopped `label_print()` or changed the text.
- `include_text(opts = list(hjust = , vjust = ))` now applies each argument by its name. Before, `vjust` was ignored, so these texts can move slightly.

## Other changes

- New RStudio addin "Tocapu" to open the Tocapu app from the Addins menu.
- Tocapu has a new address: <https://tocapu.inkaverse.com/>. Updated `huito_app()` and the documentation.
- Extended the "Sheets, barcodes and printers" vignette: QR and Code 128 barcodes, minimum barcode width, sheet preview, round sticker and the RStudio addin. The Code 128 example now uses a short identifier that can be scanned.

# huito 0.2.9

- Fixed broken image URLs in examples and vignettes after the GitHub username change (`Flavjack` -> `flozanoisla`).
- Updated repository, bug report and sponsor links to <https://github.com/flozanoisla/huito>.
- Updated the Tocapu vignette with the new app features (Label/Sticker modes, huito examples, interactive canvas, hexagon frame and PNG export) and new screenshots.

## New features

- New `barcode_code128()` for linear Code 128 barcodes; `include_barcode()` gains `code = "code128"` (default `"qr"`). The barcode `color` is now applied when printing.
- New `shape_circle()`: `include_shape(value = "circle")` makes round stickers, with the same border, background and panel options as the hexagon.
- New `include_line()` to draw straight lines (e.g. section dividers) and `include_box()` for rectangles with optional rounded corners and background.
- `include_text()` gains `max_width`: long texts are shrunk to fit that width.
- New `label_template()` with commercial label sheets (Avery L7160, L7163, L7651, L7173, 5160, 5163, 5167) or custom sheets; `label_print(template = ...)` places each label at its exact position on the sheet.
- `label_print()` gains `format = "png"` (one image per page) and `format = "zpl"` (Zebra thermal printers).
- New `label_save()` and `label_load()` to save and reuse label designs as JSON. `label_load()` also opens designs exported from the Tocapu app.
- New `huito_app()` to open the Tocapu app.

## Bug fixes and improvements

- In complete mode the last page keeps the label size when it has fewer labels than a full page.
- Removed deprecated ggplot2 (`aes_()`, `size` for lines) and tidyselect (`.data$` in selections) usage.
- Added unit tests (testthat).
- GitHub Actions updated to r-lib/actions v2; fixed the Windows vignette build.

# huito 0.2.8

- CRAN comments

# huito 0.2.7

- Added `dpi` and `rasterize` arguments to `label_print()` for improved export quality.
- Updated graphical layer functions to allow independent control of width and height through `size`.
- Added a new vignette for field labels.
- Updated label design documentation.

# huito 0.2.6

- Update to new ggplot2 version
- Include image options by list
- Update vignettes
- `include_text()` updated to use `prefix` and `[fontface - character: plain, bold, italic]`

# huito 0.2.5

- CRAN checks

# huito 0.2.4

- Avoid quality lost when rotate image from pdf

# huito 0.2.3

- Include image from pdf

# huito 0.2.2

- Update vignettes: labels 

# huito 0.2.1

- Change package title
- logo update
- Connect to Zenodo
- Vignettes updates
- Fix CRAN comments

# huito 0.2.0

- Update `include_shape()`
  - real size hexagon in stickers
- Update vignettes
- Update `label_print()`
  - Argument `width = 0` avoid borders
  - "Dynamic" arguments base in columns

# huito 0.1.4

- Improve code in `label_print()`
- Print one page if the label length is lees than 1 page
 
# huito 0.1.3

- Update vignettes
- Not load any font by default (i.e Permanent Marker)
- `label_layout()` use tibble as default
- Include a dataset: `fieldbook`
- Update examples in functions
- Avoid `tempdir()` when use `label_print()`

# huito 0.1.2

- Fix background argument in `shape_hexagon()` 
- Close text device after the output in `label_print()`

# huito 0.1.1

- Update pkgdown
- Update vignettes.
- Include example from GerminaR sticker 
- Match argument for `label_print(mode)` to "preview" and "sample".
- Set the number of label to print: `label_print(nlabels)`

# huito 0.1.0

- Added a `NEWS.md` file to track changes to the package.
- First release of huito :)
