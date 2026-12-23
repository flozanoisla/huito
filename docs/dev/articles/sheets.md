# Sheets, barcodes and printers

This article shows the tools to print labels on commercial sheets and
thermal printers, and the new layers to build them. All the examples
work without internet.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`huito`](https://huito.inkaverse.com/)`)`\
\
`fb`` ``<-`` ``fieldbook`

## Code 128 barcodes, lines and boxes

Besides QR codes, `include_barcode(code = "code128")` draws linear
barcodes, read by most handheld scanners.
[`include_box()`](https://huito.inkaverse.com/dev/reference/include_box.md)
adds a frame or a colored area and
[`include_line()`](https://huito.inkaverse.com/dev/reference/include_line.md)
a divider. With `max_width`, long texts shrink to fit the label.

\
`label`` ``<-`` ``fb`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_layout`](https://huito.inkaverse.com/dev/reference/label_layout.md)`(``size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``6.35``, ``3.81``)`\
`               , border_color ``=`` ``"grey80"`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_box`](https://huito.inkaverse.com/dev/reference/include_box.md)`(``position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``3.175``, ``1.905``)`\
`              , size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``6.0``, ``3.5``)`\
`              , radius ``=`` ``0.1`\
`              , background ``=`` ``"white"`\
`              ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/dev/reference/include_text.md)`(``value ``=`` ``"genotypes"`\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``3.175``, ``2.85``)`\
`               , size ``=`` ``18`\
`               , fontface ``=`` ``"bold"`\
`               , max_width ``=`` ``5.4`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_line`](https://huito.inkaverse.com/dev/reference/include_line.md)`(``from ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.4``, ``2.25``)`\
`               , to ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``5.95``, ``2.25``)`\
`               , linetype ``=`` ``"dashed"`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_barcode`](https://huito.inkaverse.com/dev/reference/include_barcode.md)`(``value ``=`` ``"barcode"`\
`                  , code ``=`` ``"code128"`\
`                  , size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``5.6``, ``1.1``)`\
`                  , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``3.175``, ``1.35``)`\
`                  ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/dev/reference/include_text.md)`(``value ``=`` ``"barcode"`\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``3.175``, ``0.5``)`\
`               , size ``=`` ``6`\
`               ``)`\
\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `[`label_print`](https://huito.inkaverse.com/dev/reference/label_print.md)`(``mode ``=`` ``"preview"``)`

![](sheets_files/figure-html/unnamed-chunk-2-1.png)

## Label sheets

[`label_template()`](https://huito.inkaverse.com/dev/reference/label_template.md)
lists the commercial sheets included in the package. With
`label_print(template = ...)` each label is placed at its exact position
on the sheet.

\
[`label_template`](https://huito.inkaverse.com/dev/reference/label_template.md)`(``)`\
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
[`label_template`](https://huito.inkaverse.com/dev/reference/label_template.md)`(``"L7160"``)`\
`#> <huito template: L7160 >`\
`#>   label : 6.35 x 3.81 cm`\
`#>   grid  : 3 x 7 = 21 labels per sheet`\
`#>   paper : 21 x 29.7 cm`\
`#>   top/left : 1.515 / 0.725 cm`\
`#>   gaps (h/v): 0.25 / 0 cm`

\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`label_print`](https://huito.inkaverse.com/dev/reference/label_print.md)`(``mode ``=`` ``"complete"`\
`              , filename ``=`` ``"labels-L7160"`\
`              , template ``=`` ``"L7160"`\
`              ``)`

For other sheets, give the measures (in cm) of your own sheet:

\
[`label_template`](https://huito.inkaverse.com/dev/reference/label_template.md)`(``size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``4.5``, ``2.5``)``, ncol ``=`` ``4``, nrow ``=`` ``10``, hgap ``=`` ``0.25``)`\
`#> <huito template: custom >`\
`#>   label : 4.5 x 2.5 cm`\
`#>   grid  : 4 x 10 = 40 labels per sheet`\
`#>   paper : 21 x 29.7 cm`\
`#>   top/left : 2.35 / 1.125 cm`\
`#>   gaps (h/v): 0.25 / 0 cm`

> Print a first page on plain paper and hold it against a sheet:
> printers can shift the page a few millimeters.

## Export formats

In complete mode,
[`label_print()`](https://huito.inkaverse.com/dev/reference/label_print.md)
exports PDF (default), PNG images or ZPL code for Zebra thermal
printers. For ZPL, use the printer resolution as `dpi` (203 or 300).

\
`# one PNG per page`\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `[`label_print`](https://huito.inkaverse.com/dev/reference/label_print.md)`(``mode ``=`` ``"complete"``, filename ``=`` ``"labels"``, format ``=`` ``"png"``)`\
\
`# Zebra printers: one ZPL block per label`\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `[`label_print`](https://huito.inkaverse.com/dev/reference/label_print.md)`(``mode ``=`` ``"complete"``, filename ``=`` ``"labels"``, format ``=`` ``"zpl"``, dpi ``=`` ``203``)`

## Round stickers

`include_shape(value = "circle")` makes round stickers, with the same
options as the hexagon. See the [round huito
sticker](https://huito.inkaverse.com/dev/articles/huito-circle.md).

## Save and load designs

[`label_save()`](https://huito.inkaverse.com/dev/reference/label_save.md)
keeps the design (and its data) in a JSON file;
[`label_load()`](https://huito.inkaverse.com/dev/reference/label_load.md)
brings it back.
[`label_load()`](https://huito.inkaverse.com/dev/reference/label_load.md)
also opens the designs exported from the [Tocapu
app](https://tocapu.inkaverse.com/)
([`huito_app()`](https://huito.inkaverse.com/dev/reference/huito_app.md)).

\
`file`` ``<-`` `[`tempfile`](https://rdrr.io/r/base/tempfile.html)`(``fileext ``=`` ``".json"``)`\
\
[`label_save`](https://huito.inkaverse.com/dev/reference/label_save.md)`(``label``, ``file``)`\
\
`label2`` ``<-`` `[`label_load`](https://huito.inkaverse.com/dev/reference/label_load.md)`(``file``)`\
\
[`identical`](https://rdrr.io/r/base/identical.html)`(``label``$``opts``, ``label2``$``opts``)`\
`#> [1] FALSE`
