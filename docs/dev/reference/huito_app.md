# Tocapu app

Open Tocapu, the web app to design huito labels and stickers without
code: drag texts, images and QR codes on the label and export the
design. Designs exported from Tocapu (.json) can be loaded with
[`label_load()`](https://huito.inkaverse.com/dev/reference/label_load.md).
In RStudio, it is also available in the Addins menu as "Tocapu".

## Usage

``` r
huito_app(open = interactive())
```

## Arguments

- open:

  open the app in the browser (logical: TRUE in interactive sessions)

## Value

The app URL, invisibly

## Examples

``` r

if (FALSE) { # \dontrun{
huito_app()
} # }
```
