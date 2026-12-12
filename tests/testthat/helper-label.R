# Etiqueta de ejemplo usada en varios tests (sin internet: sin fuentes ni imagenes remotas)
make_label <- function(n = 3) {
  label_layout(data = utils::head(fieldbook, n)
               , size = c(10, 2.5)
               , border_color = "blue") %>%
    include_text(value = "genotypes", position = c(5, 1)) %>%
    include_barcode(value = "plots", size = c(2, 2), position = c(1, 1.2)) %>%
    include_shape(value = "hexagon", size = 2, position = c(8, 1))
}
