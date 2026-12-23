# Load a label design

Load a label design saved with
[`label_save()`](https://huito.inkaverse.com/dev/reference/label_save.md),
or a design exported from the Tocapu app
(<https://tocapu.inkaverse.com/>).

## Usage

``` r
label_load(file, data = NULL)
```

## Arguments

- file:

  path of the JSON file (string)

- data:

  data for the labels. It replaces the data saved in the file; needed
  for Tocapu designs that use columns (data frame: NULL)

## Value

label (list with opts and data)

## Details

Tocapu designs keep the label, texts, images, QR codes and the sticker
frame. Texts colored by a column use their fixed color, and Google fonts
must be loaded with
[`huito_fonts()`](https://huito.inkaverse.com/dev/reference/huito_fonts.md)
before printing.
