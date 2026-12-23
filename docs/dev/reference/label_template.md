# Label sheet templates

Layout of commercial label sheets (adhesive labels), to print each label
at its exact place with `label_print(template = ...)`. Call it without
arguments to list the available templates, with a name to get one, or
with the measures of your own sheet to build a custom template. All
measures are in centimeters.

## Usage

``` r
label_template(
  name = NULL,
  size = NULL,
  ncol = NULL,
  nrow = NULL,
  paper = c(21, 29.7),
  top = NULL,
  left = NULL,
  hgap = 0,
  vgap = 0
)
```

## Arguments

- name:

  template name, see `label_template()` (string: NULL)

- size:

  label size (numeric vector: width, height)

- ncol:

  labels per row (numeric)

- nrow:

  labels per column (numeric)

- paper:

  sheet size (numeric vector: width, height; default A4)

- top:

  distance from the top of the sheet to the first row (numeric)

- left:

  distance from the left of the sheet to the first column (numeric)

- hgap:

  horizontal space between labels (numeric: 0)

- vgap:

  vertical space between labels (numeric: 0)

## Value

A `huito_template` list, or a data frame with the templates when called
without arguments

## Details

Measures come from the manufacturer's specifications. Print a first page
on plain paper and check it against a sheet before using the labels:
printers can shift the page a few millimeters.

## Examples

``` r

library(huito)

label_template()
#>    name                            description   width height ncol nrow
#> 1 L7160     Avery A4, 21 labels 63.5 x 38.1 mm  6.3500   3.81    3    7
#> 2 L7163     Avery A4, 14 labels 99.1 x 38.1 mm  9.9100   3.81    2    7
#> 3 L7651     Avery A4, 65 labels 38.1 x 21.2 mm  3.8100   2.12    5   13
#> 4 L7173       Avery A4, 10 labels 99.1 x 57 mm  9.9100   5.70    2    5
#> 5  5160   Avery Letter, 30 labels 1 x 2-5/8 in  6.6675   2.54    3   10
#> 6  5163       Avery Letter, 10 labels 2 x 4 in 10.1600   5.08    2    5
#> 7  5167 Avery Letter, 80 labels 1/2 x 1-3/4 in  4.4450   1.27    4   20
#>   paper_width paper_height   top     left    hgap vgap
#> 1       21.00        29.70 1.515 0.725000 0.25000    0
#> 2       21.00        29.70 1.515 0.465000 0.25000    0
#> 3       21.00        29.70 1.070 0.467000 0.25400    0
#> 4       21.00        29.70 0.600 0.465000 0.25000    0
#> 5       21.59        27.94 1.270 0.476250 0.31750    0
#> 6       21.59        27.94 1.270 0.396875 0.47625    0
#> 7       21.59        27.94 1.270 0.762000 0.76200    0

label_template("L7160")
#> <huito template: L7160 >
#>   label : 6.35 x 3.81 cm
#>   grid  : 3 x 7 = 21 labels per sheet
#>   paper : 21 x 29.7 cm
#>   top/left : 1.515 / 0.725 cm
#>   gaps (h/v): 0.25 / 0 cm

# custom sheet: 4 x 10 labels of 4.5 x 2.5 cm on A4
label_template(size = c(4.5, 2.5), ncol = 4, nrow = 10
               , top = 2.35, left = 1.25, hgap = 0.25)
#> <huito template: custom >
#>   label : 4.5 x 2.5 cm
#>   grid  : 4 x 10 = 40 labels per sheet
#>   paper : 21 x 29.7 cm
#>   top/left : 2.35 / 1.25 cm
#>   gaps (h/v): 0.25 / 0 cm
```
