# Sheets, barcodes and printers

This article shows the tools to print labels on commercial sheets and
thermal printers, and the new layers to build them. All the examples
work without internet.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`huito`](https://huito.inkaverse.com/)`)`\
\
`fb`` ``<-`` ``fieldbook`

## Barcodes

[`include_barcode()`](https://huito.inkaverse.com/reference/include_barcode.md)
adds a barcode layer. The `value` is a column of the data (one code per
label) or a fixed text (the same code in all the labels), and `code` is
the type of barcode:

|  | `code = "qr"` (default) | `code = "code128"` |
|----|----|----|
| Shape | Square | Long and low |
| Reader | Phone camera or 2D scanner | Also the 1D handheld scanners |
| Text | Any text, including URLs | Printable ASCII characters (no accents or ñ) |
| Long texts | Yes | No: the barcode grows with each character |

### QR codes

QR codes keep long identifiers in a small space, such as the `barcode`
column of the fieldbook:

\
`fb``$``barcode``[``1``]`\
`#> [1] "HUITO_101_1_irrigated_choclito"`\
\
`fb`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_layout`](https://huito.inkaverse.com/reference/label_layout.md)`(``size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``6.35``, ``3.81``)`\
`               , border_color ``=`` ``"grey80"`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_barcode`](https://huito.inkaverse.com/reference/include_barcode.md)`(``value ``=`` ``"barcode"`\
`                  , size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.8``, ``2.8``)`\
`                  , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1.7``, ``1.905``)`\
`                  ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/reference/include_text.md)`(``value ``=`` ``"plots"`\
`               , prefix ``=`` ``"Plot: "`\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``4.6``, ``2.4``)`\
`               , size ``=`` ``14`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/reference/include_text.md)`(``value ``=`` ``"genotypes"`\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``4.6``, ``1.4``)`\
`               , size ``=`` ``14`\
`               , max_width ``=`` ``2.8`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"preview"``)`

![](sheets_files/figure-html/unnamed-chunk-2-1.png)

### Code 128

Linear barcodes work better with short identifiers. Here, a new column
with the plot number:

\
`fb`` ``<-`` ``fb`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`mutate`](https://dplyr.tidyverse.org/reference/mutate.html)`(``id ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"HUITO-"``, ``plots``)``)`\
\
`fb``$``id``[``1``:``3``]`\
`#> [1] "HUITO-101" "HUITO-102" "HUITO-103"`

[`include_box()`](https://huito.inkaverse.com/reference/include_box.md)
adds a frame or a colored area and
[`include_line()`](https://huito.inkaverse.com/reference/include_line.md)
a divider. With `max_width`, long texts shrink to fit the label.

\
`label`` ``<-`` ``fb`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_layout`](https://huito.inkaverse.com/reference/label_layout.md)`(``size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``6.35``, ``3.81``)`\
`               , border_color ``=`` ``"grey80"`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_box`](https://huito.inkaverse.com/reference/include_box.md)`(``position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``3.175``, ``1.905``)`\
`              , size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``6.0``, ``3.5``)`\
`              , radius ``=`` ``0.1`\
`              , background ``=`` ``"white"`\
`              ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/reference/include_text.md)`(``value ``=`` ``"genotypes"`\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``3.175``, ``2.85``)`\
`               , size ``=`` ``18`\
`               , fontface ``=`` ``"bold"`\
`               , max_width ``=`` ``5.4`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_line`](https://huito.inkaverse.com/reference/include_line.md)`(``from ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.4``, ``2.25``)`\
`               , to ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``5.95``, ``2.25``)`\
`               , linetype ``=`` ``"dashed"`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_barcode`](https://huito.inkaverse.com/reference/include_barcode.md)`(``value ``=`` ``"id"`\
`                  , code ``=`` ``"code128"`\
`                  , size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``5.6``, ``1.1``)`\
`                  , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``3.175``, ``1.35``)`\
`                  ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/reference/include_text.md)`(``value ``=`` ``"id"`\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``3.175``, ``0.5``)`\
`               , size ``=`` ``8`\
`               ``)`\
\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"preview"``)`

![](sheets_files/figure-html/unnamed-chunk-4-1.png)

### Width of a Code 128 barcode

If the bars are too thin, the barcode is printed but it can not be
scanned. As a guide, use at least 0.25 mm for the narrowest bar (2 dots
in a 203 dpi printer). This function gives the minimum width (in cm) for
a text, including the white margins:

\
`code128_width`` ``<-`` ``function``(``text``, ``bar`` ``=`` ``0.025``)`` ``{`\
`  ``n`` ``<-`` `[`nchar`](https://rdrr.io/r/base/nchar.html)`(``text``)`\
`  ``# an even number of digits (4 or more) uses half of the space`\
`  ``compact`` ``<-`` `[`grepl`](https://rdrr.io/r/base/grep.html)`(``"^[0-9]+$"``, ``text``)`` ``&`` ``n`` ``>=`` ``4`` ``&`` ``n`` `[`%%`](https://rdrr.io/r/base/Arithmetic.html)` ``2`` ``==`` ``0`\
`  ``symbols`` ``<-`` `[`ifelse`](https://rdrr.io/r/base/ifelse.html)`(``compact``, ``n`` ``/`` ``2``, ``n``)`\
`  ``(``11`` ``*`` ``symbols`` ``+`` ``55``)`` ``*`` ``bar`\
`}`\
\
`code128_width``(`[`c`](https://rdrr.io/r/base/c.html)`(``"HUITO-101"``, ``"20250101"``, ``fb``$``barcode``[``1``]``)``)`\
`#> [1] 3.850 2.475 9.625`

The short identifier fits in the 5.6 cm of the label, but the `barcode`
column needs almost 10 cm: use a QR code for it.

> Keep the bars dark on a light background, and scan a printed label
> before printing all of them.

### Barcodes as plots

[`barcode_qr()`](https://huito.inkaverse.com/reference/barcode_qr.md)
and
[`barcode_code128()`](https://huito.inkaverse.com/reference/barcode_code128.md)
return the barcode as a `ggplot2` object, to use it outside of a label.
In
[`barcode_qr()`](https://huito.inkaverse.com/reference/barcode_qr.md),
`ecl` is the error correction level: `"L"`, `"M"`, `"Q"` or `"H"`
(default). Higher levels resist more damage, but the code has more and
smaller modules.

\
[`plot_grid`](https://wilkelab.org/cowplot/reference/plot_grid.html)`(`[`barcode_qr`](https://huito.inkaverse.com/reference/barcode_qr.md)`(``"HUITO-101"``, ecl ``=`` ``"M"``)`` ``+`` `[`coord_fixed`](https://ggplot2.tidyverse.org/reference/coord_fixed.html)`(``)`\
`          , `[`barcode_code128`](https://huito.inkaverse.com/reference/barcode_code128.md)`(``"HUITO-101"``)`\
`          , rel_widths ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1``, ``2``)`\
`          , scale ``=`` ``0.8`\
`          ``)`

![](sheets_files/figure-html/unnamed-chunk-6-1.png)

## Label sheets

[`label_template()`](https://huito.inkaverse.com/reference/label_template.md)
lists the commercial sheets included in the package. With
`label_print(template = ...)` each label is placed at its exact position
on the sheet.

\
[`label_template`](https://huito.inkaverse.com/reference/label_template.md)`(``)`\
`#>    name                            description   width height ncol nrow`\
`#> 1 L7160     Avery A4, 21 labels 63.5 x 38.1 mm  6.3500   3.81    3    7`\
`#> 2 L7163     Avery A4, 14 labels 99.1 x 38.1 mm  9.9100   3.81    2    7`\
`#> 3 L7651     Avery A4, 65 labels 38.1 x 21.2 mm  3.8100   2.12    5   13`\
`#> 4 L7173       Avery A4, 10 labels 99.1 x 57 mm  9.9100   5.70    2    5`\
`#> 5  5160   Avery Letter, 30 labels 1 x 2-5/8 in  6.6675   2.54    3   10`\
`#> 6  5163       Avery Letter, 10 labels 2 x 4 in 10.1600   5.08    2    5`\
`#> 7  5167 Avery Letter, 80 labels 1/2 x 1-3/4 in  4.4450   1.27    4   20`\
`#>   paper_width paper_height   top     left    hgap vgap`\
`#> 1       21.00        29.70 1.515 0.725000 0.25000    0`\
`#> 2       21.00        29.70 1.515 0.465000 0.25000    0`\
`#> 3       21.00        29.70 1.070 0.467000 0.25400    0`\
`#> 4       21.00        29.70 0.600 0.465000 0.25000    0`\
`#> 5       21.59        27.94 1.270 0.476250 0.31750    0`\
`#> 6       21.59        27.94 1.270 0.396875 0.47625    0`\
`#> 7       21.59        27.94 1.270 0.762000 0.76200    0`

\
[`label_template`](https://huito.inkaverse.com/reference/label_template.md)`(``"L7160"``)`\
`#> <huito template: L7160 >`\
`#>   label : 6.35 x 3.81 cm`\
`#>   grid  : 3 x 7 = 21 labels per sheet`\
`#>   paper : 21 x 29.7 cm`\
`#>   top/left : 1.515 / 0.725 cm`\
`#>   gaps (h/v): 0.25 / 0 cm`

The label size must be the same as the template: here, 6.35 x 3.81 cm.

\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"complete"`\
`              , filename ``=`` ``"labels-L7160"`\
`              , template ``=`` ``"L7160"`\
`              ``)`

The first page of the sheet:

![](sheets_files/figure-html/unnamed-chunk-10-1.png)

For other sheets, give the measures (in cm) of your own sheet:

\
[`label_template`](https://huito.inkaverse.com/reference/label_template.md)`(``size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``4.5``, ``2.5``)``, ncol ``=`` ``4``, nrow ``=`` ``10``, hgap ``=`` ``0.25``)`\
`#> <huito template: custom >`\
`#>   label : 4.5 x 2.5 cm`\
`#>   grid  : 4 x 10 = 40 labels per sheet`\
`#>   paper : 21 x 29.7 cm`\
`#>   top/left : 2.35 / 1.125 cm`\
`#>   gaps (h/v): 0.25 / 0 cm`

Without a template, the labels fill the `paper` (A4 by default) with a
`margin` around each one, ready to cut:

\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"complete"`\
`              , filename ``=`` ``"labels-A4"`\
`              , paper ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``21.0``, ``29.7``)`\
`              , margin ``=`` ``0.1`\
`              ``)`

> Print a first page on plain paper and hold it against a sheet:
> printers can shift the page a few millimeters.

## Export formats

In complete mode,
[`label_print()`](https://huito.inkaverse.com/reference/label_print.md)
exports PDF (default), PNG images or ZPL code for Zebra thermal
printers. For ZPL, use the printer resolution as `dpi` (203 or 300).
With `nlabels` you can print only the first labels as a test.

\
`# one PNG per page`\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"complete"``, filename ``=`` ``"labels"``, format ``=`` ``"png"``)`\
\
`# Zebra printers: one ZPL block per label`\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"complete"``, filename ``=`` ``"labels"``, format ``=`` ``"zpl"``, dpi ``=`` ``203``)`\
\
`# test with the first two labels`\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"complete"``, filename ``=`` ``"test"``, format ``=`` ``"zpl"``, dpi ``=`` ``203``, nlabels ``=`` ``2``)`

The `.zpl` file is sent directly (raw) to the printer, for example with
the Zebra Setup Utilities.

## Round stickers

`include_shape(value = "circle")` makes round stickers, with the same
options as the hexagon. With a QR code, for example:

\
[`label_layout`](https://huito.inkaverse.com/reference/label_layout.md)`(``size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``5.08``, ``5.08``)`\
`             , border_width ``=`` ``0`\
`             , background ``=`` ``"transparent"`\
`             ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_shape`](https://huito.inkaverse.com/reference/include_shape.md)`(``value ``=`` ``"circle"`\
`                , size ``=`` ``5.08`\
`                , border_width ``=`` ``3`\
`                , border_color ``=`` ``"#009966"`\
`                , background ``=`` ``"white"`\
`                , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.54``, ``2.54``)`\
`                ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_barcode`](https://huito.inkaverse.com/reference/include_barcode.md)`(``value ``=`` ``"https://huito.inkaverse.com/"`\
`                  , size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.4``, ``2.4``)`\
`                  , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.54``, ``2.8``)`\
`                  ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/reference/include_text.md)`(``value ``=`` ``"huito"`\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.54``, ``1.1``)`\
`               , size ``=`` ``16`\
`               , fontface ``=`` ``"bold"`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"preview"``)`

![](sheets_files/figure-html/unnamed-chunk-14-1.png)

See also the [round huito
sticker](https://huito.inkaverse.com/articles/huito-circle.md).

## Save and load designs

[`label_save()`](https://huito.inkaverse.com/reference/label_save.md)
keeps the design (and its data) in a JSON file;
[`label_load()`](https://huito.inkaverse.com/reference/label_load.md)
brings it back.

\
`file`` ``<-`` `[`tempfile`](https://rdrr.io/r/base/tempfile.html)`(``fileext ``=`` ``".json"``)`\
\
[`label_save`](https://huito.inkaverse.com/reference/label_save.md)`(``label``, ``file``)`\
\
`label2`` ``<-`` `[`label_load`](https://huito.inkaverse.com/reference/label_load.md)`(``file``)`\
\
[`all.equal`](https://rdrr.io/r/base/all.equal.html)`(``label``$``opts``, ``label2``$``opts``)`\
`#> [1] TRUE`

Use `data` to print the same design with another fieldbook. It needs the
same column names:

\
[`label_load`](https://huito.inkaverse.com/reference/label_load.md)`(``file``, data ``=`` ``new_fieldbook``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"complete"``)`

## Tocapu app and RStudio addin

[Tocapu](https://tocapu.inkaverse.com/) is the web app to design labels
without code. Open it with
[`huito_app()`](https://huito.inkaverse.com/reference/huito_app.md) or,
in RStudio, from the **Addins** menu: **Tocapu**. Export the design as
`.json` and open it in R with
[`label_load()`](https://huito.inkaverse.com/reference/label_load.md):

\
[`huito_app`](https://huito.inkaverse.com/reference/huito_app.md)`(``)`\
\
[`label_load`](https://huito.inkaverse.com/reference/label_load.md)`(``"tocapu-design.json"``, data ``=`` ``fb``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_print`](https://huito.inkaverse.com/reference/label_print.md)`(``mode ``=`` ``"complete"``)`

More details in the [Tocapu
article](https://huito.inkaverse.com/articles/tocapu.md).
