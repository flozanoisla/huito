# Line layer

Insert a straight line in the label, e.g. to separate sections.

## Usage

``` r
include_line(
  label,
  from,
  to,
  color = "black",
  linewidth = 0.5,
  linetype = "solid"
)
```

## Arguments

- label:

  label output

- from:

  start coordinate (numeric vector: x, y)

- to:

  end coordinate (numeric vector: x, y)

- color:

  line color (string: "black")

- linewidth:

  line width (numeric: 0.5)

- linetype:

  line type: "solid", "dashed", "dotted", ... (string: "solid")

## Value

list with the label options and data

## Examples

``` r

library(huito)

label <- label_layout(size = c(10, 2.5)
                      , border_color = "black"
                      ) %>%
  include_line(from = c(3, 0.3), to = c(3, 2.2), linetype = "dashed") %>%
  include_text(value = "huito", position = c(6.5, 1.25), size = 20)

label %>% label_print(mode = "sample")

```
