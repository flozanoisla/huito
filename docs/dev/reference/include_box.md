# Box layer

Insert a rectangle (optionally with rounded corners) in the label, e.g.
as a frame or a colored background for a section.

## Usage

``` r
include_box(
  label,
  position,
  size,
  border_color = "black",
  border_width = 0.5,
  background = NA,
  radius = 0,
  linetype = "solid"
)
```

## Arguments

- label:

  label output

- position:

  center coordinate (numeric vector: x, y)

- size:

  box size (numeric vector: width, height)

- border_color:

  border color (string: "black")

- border_width:

  border width (numeric: 0.5)

- background:

  fill color (string: NA, transparent)

- radius:

  corner radius, from 0 (square) to 0.5 (numeric: 0)

- linetype:

  border line type (string: "solid")

## Value

list with the label options and data

## Examples

``` r

library(huito)

label <- label_layout(size = c(10, 2.5)) %>%
  include_box(position = c(5, 1.25)
              , size = c(9.6, 2.1)
              , radius = 0.15
              , background = "#FFF3C4"
              ) %>%
  include_text(value = "huito", position = c(5, 1.25), size = 20)

label %>% label_print(mode = "sample")

```
