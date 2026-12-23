# Shape circle

Circle geom shape for ggplot2. Works like
[`shape_hexagon()`](https://huito.inkaverse.com/dev/reference/shape_hexagon.md):
the area outside the circle (panel) can be filled with a color, which
becomes transparent when the sticker is exported as PNG.

## Usage

``` r
shape_circle(
  size = 5.08,
  border_width = NA,
  background = NA,
  border_color = "black",
  units = "cm",
  panel_color = "green",
  panel_size = NA
)
```

## Arguments

- size:

  circle radius (numeric: 5.08)

- border_width:

  line width (numeric: NA)

- background:

  fill color inside the circle (string: "transparent")

- border_color:

  border color (string: "black")

- units:

  units for shape (string: "cm")

- panel_color:

  color outside the circle (string: "green")

- panel_size:

  half side of the square panel (numeric: NA, a bit bigger than the
  circle)

## Value

ggplot

## Examples

``` r

library(huito)

shape_circle(border_width = 1
             , background = "red"
             )

```
