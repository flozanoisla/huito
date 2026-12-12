# Huito circle

The same design as the [huito
sticker](https://huito.inkaverse.com/articles/huito.md), in a round
shape: only `include_shape(value = "circle")` changes. Round stickers
are common for jar lids, tubes and seed envelopes.

## Package setup

``` r

library(huito)

font <- c("Permanent Marker")
huito_fonts(font)
```

> You can find more fonts in <https://fonts.google.com/>

## Sticker design

``` r

label <- label_layout(size = c(5.08, 5.08)
                      , border_width = 0
                      ) %>% 
  include_image(value = "https://huito.inkaverse.com/img/shipibo.png"
                , size = c(7, 7)
                , position = c(2.55, 2.52)
                , opts = list("image_scale(600)")
                ) %>%
  include_text(value = "H"
               , size = 45 
               , position = c(1.15, 2.7)
               , color = "#00a85a"
               , font = font[1]
               ) %>%
  include_text(value = "u"
               , size = 45 
               , position = c(2.07, 2.7)
               , color = "#f58735"
               , font = font[1]
               ) %>%
  include_text(value = "i"
               , size = 45 
               , position = c(2.73, 2.7)
               , color = "#4774b8"
               , font = font[1]
               ) %>%
  include_image(value = system.file("img", "huito_fruit.png", package = "huito")
                , size = c(1.3, 1.3) 
                , position = c(4.06, 2.6)
                ) %>%
  include_text(value = "t"
               , size = 45 
               , position = c(3.33, 2.7)
               , color = "#a9518b"
               , font = font[1]
               ) %>%
  include_shape(value = "circle"
                , size = 5.08
                , border_width = 3
                , border_color = "black"
                , position = c(2.54, 2.54)
                , panel_color = "blue"
                )
```

On a circle the text has to follow the curve: each letter of
`inkaverse.com` is placed on the border, rotated to the tangent.

``` r

web <- strsplit("inkaverse.com", "")[[1]]
theta <- seq(-82, -38, length.out = length(web)) * pi / 180
radius <- 2.39

for (i in seq_along(web)) {
  label <- label %>% 
    include_text(value = web[i]
                 , size = 6
                 , position = c(2.54 + radius * cos(theta[i])
                                , 2.54 + radius * sin(theta[i]))
                 , angle = theta[i] * 180 / pi + 90
                 , color = "white"
                 , font = font
                 )
}
```

> Select different panel color for your sticker
> (i.e. `include_shape(panel_color = "color")`).

### Preview mode

``` r

label %>% 
  label_print(mode = "preview")
```

![](huito-circle_files/figure-html/unnamed-chunk-4-1.png)

### Complete mode

The final file is exported in `pdf` format.

``` r

sticker <- label %>% 
  label_print(filename = "huito-circle"
              , margin = 0
              , paper = c(5.5, 5.5)
              , mode = "complete"
              )
```

## Transparent logo

Import the image in pdf and make the `panel_color` transparent. The
panel is a square around the circle, so no crop is needed.

``` r

sticker %>% 
  image_read_pdf(density = 300)  %>% 
  image_transparent("blue") %>% 
  image_write("huito-circle.png")
```

### Final sticker result

``` r

include_graphics("huito-circle.png")
```

![](huito-circle.png)
