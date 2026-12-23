# Huito circle

The same design as the [huito
sticker](https://huito.inkaverse.com/dev/articles/huito.md), in a round
shape: only `include_shape(value = "circle")` changes. Round stickers
are common for jar lids, tubes and seed envelopes.

## Package setup

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`huito`](https://huito.inkaverse.com/)`)`\
\
`font`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Permanent Marker"``)`\
[`huito_fonts`](https://huito.inkaverse.com/dev/reference/huito_fonts.md)`(``font``)`

> You can find more fonts in <https://fonts.google.com/>

## Sticker design

\
`label`` ``<-`` `[`label_layout`](https://huito.inkaverse.com/dev/reference/label_layout.md)`(``size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``5.08``, ``5.08``)`\
`                      , border_width ``=`` ``0`\
`                      ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `\
`  `[`include_image`](https://huito.inkaverse.com/dev/reference/include_image.md)`(``value ``=`` ``"https://huito.inkaverse.com/img/shipibo.png"`\
`                , size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``7``, ``7``)`\
`                , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.55``, ``2.52``)`\
`                , opts ``=`` `[`list`](https://rdrr.io/r/base/list.html)`(``"image_scale(600)"``)`\
`                ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/dev/reference/include_text.md)`(``value ``=`` ``"H"`\
`               , size ``=`` ``45`` `\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1.15``, ``2.7``)`\
`               , color ``=`` ``"#00a85a"`\
`               , font ``=`` ``font``[``1``]`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/dev/reference/include_text.md)`(``value ``=`` ``"u"`\
`               , size ``=`` ``45`` `\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.07``, ``2.7``)`\
`               , color ``=`` ``"#f58735"`\
`               , font ``=`` ``font``[``1``]`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/dev/reference/include_text.md)`(``value ``=`` ``"i"`\
`               , size ``=`` ``45`` `\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.73``, ``2.7``)`\
`               , color ``=`` ``"#4774b8"`\
`               , font ``=`` ``font``[``1``]`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_image`](https://huito.inkaverse.com/dev/reference/include_image.md)`(``value ``=`` `[`system.file`](https://rdrr.io/r/base/system.file.html)`(``"img"``, ``"huito_fruit.png"``, package ``=`` ``"huito"``)`\
`                , size ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1.3``, ``1.3``)`` `\
`                , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``4.06``, ``2.6``)`\
`                ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_text`](https://huito.inkaverse.com/dev/reference/include_text.md)`(``value ``=`` ``"t"`\
`               , size ``=`` ``45`` `\
`               , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``3.33``, ``2.7``)`\
`               , color ``=`` ``"#a9518b"`\
`               , font ``=`` ``font``[``1``]`\
`               ``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)\
`  `[`include_shape`](https://huito.inkaverse.com/dev/reference/include_shape.md)`(``value ``=`` ``"circle"`\
`                , size ``=`` ``5.08`\
`                , border_width ``=`` ``3`\
`                , border_color ``=`` ``"black"`\
`                , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.54``, ``2.54``)`\
`                , panel_color ``=`` ``"blue"`\
`                ``)`

On a circle the text has to follow the curve: each letter of
`inkaverse.com` is placed on the border, rotated to the tangent.

\
`web`` ``<-`` `[`strsplit`](https://rdrr.io/r/base/strsplit.html)`(``"inkaverse.com"``, ``""``)``[[``1``]``]`\
`theta`` ``<-`` `[`seq`](https://rdrr.io/r/base/seq.html)`(``-``82``, ``-``38``, length.out ``=`` `[`length`](https://rdrr.io/r/base/length.html)`(``web``)``)`` ``*`` ``pi`` ``/`` ``180`\
`radius`` ``<-`` ``2.39`\
\
`for`` ``(``i`` ``in`` `[`seq_along`](https://rdrr.io/r/base/seq.html)`(``web``)``)`` ``{`\
`  ``label`` ``<-`` ``label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `\
`    `[`include_text`](https://huito.inkaverse.com/dev/reference/include_text.md)`(``value ``=`` ``web``[``i``]`\
`                 , size ``=`` ``6`\
`                 , position ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``2.54`` ``+`` ``radius`` ``*`` `[`cos`](https://rdrr.io/r/base/Trig.html)`(``theta``[``i``]``)`\
`                                , ``2.54`` ``+`` ``radius`` ``*`` `[`sin`](https://rdrr.io/r/base/Trig.html)`(``theta``[``i``]``)``)`\
`                 , angle ``=`` ``theta``[``i``]`` ``*`` ``180`` ``/`` ``pi`` ``+`` ``90`\
`                 , color ``=`` ``"white"`\
`                 , font ``=`` ``font`\
`                 ``)`\
`}`

> Select different panel color for your sticker
> (i.e. `include_shape(panel_color = "color")`).

### Preview mode

\
`label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `\
`  `[`label_print`](https://huito.inkaverse.com/dev/reference/label_print.md)`(``mode ``=`` ``"preview"``)`

![](huito-circle_files/figure-html/unnamed-chunk-4-1.png)

### Complete mode

The final file is exported in `pdf` format.

\
`sticker`` ``<-`` ``label`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `\
`  `[`label_print`](https://huito.inkaverse.com/dev/reference/label_print.md)`(``filename ``=`` ``"huito-circle"`\
`              , margin ``=`` ``0`\
`              , paper ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``5.5``, ``5.5``)`\
`              , mode ``=`` ``"complete"`\
`              ``)`

## Transparent logo

Import the image in pdf and make the `panel_color` transparent. The
panel is a square around the circle, so no crop is needed.

\
`sticker`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `\
`  `[`image_read_pdf`](https://docs.ropensci.org/magick/reference/editing.html)`(``density ``=`` ``300``)``  `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `\
`  `[`image_transparent`](https://docs.ropensci.org/magick/reference/color.html)`(``"blue"``)`` `[`%>%`](https://magrittr.tidyverse.org/reference/pipe.html)` `\
`  `[`image_write`](https://docs.ropensci.org/magick/reference/editing.html)`(``"huito-circle.png"``)`

### Final sticker result

\
`include_graphics``(``"huito-circle.png"``)`

![](huito-circle.png)
