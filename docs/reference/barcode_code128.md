# Barcode Code 128

Linear barcode (Code 128) as a ggplot2 object. Strings made only of an
even number of digits (4 or more) are encoded with the compact code set
C; any other printable ASCII text is encoded with code set B.

## Usage

``` r
barcode_code128(text, color = "black", alpha = 1, quiet_zone = 10)
```

## Arguments

- text:

  text to encode (string)

- color:

  bar color (string: "black")

- alpha:

  bar transparency (numeric: 1)

- quiet_zone:

  white margin at each side, in modules (numeric: 10)

## Value

ggplot

## Examples

``` r

library(huito)

barcode_code128("HUITO-2025-001")

```
