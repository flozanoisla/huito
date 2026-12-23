# Image import

Import images and apply R magick functions

## Usage

``` r
image_import(image, opts = NA)
```

## Arguments

- image:

  image path or URL

- opts:

  R magick functions by layers, e.g. `"image_rotate(90)"`. Only
  functions that transform the image are allowed, with constant values
  as arguments

## Value

image
