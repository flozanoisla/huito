# Fonts import

Import fonts from Google fonts

## Usage

``` r
huito_fonts(fonts = NA)
```

## Arguments

- fonts:

  fonts names

## Value

The names of the fonts that were loaded, invisibly

## Details

For more fonts visit: https://fonts.google.com/

Fonts included in the package (e.g. "Permanent Marker") are loaded from
the package, without internet. Other fonts are downloaded from Google
Fonts; when a font cannot be downloaded (e.g. offline) a warning is
given and the labels use the default font instead.
