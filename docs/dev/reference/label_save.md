# Save a label design

Save a label design (layers and, optionally, its data) as a JSON file,
to reuse or share it. Load it back with
[`label_load()`](https://huito.inkaverse.com/dev/reference/label_load.md).

## Usage

``` r
label_save(label, file, data = TRUE)
```

## Arguments

- label:

  label output

- file:

  path of the JSON file (string)

- data:

  include the label data in the file (logical: TRUE)

## Value

The file path, invisibly

## Examples

``` r

library(huito)

label <- label_layout(data = fieldbook, size = c(10, 2.5)) %>%
  include_text(value = "genotypes", position = c(5, 1.25), size = 18)

file <- tempfile(fileext = ".json")
label_save(label, file)

label2 <- label_load(file)
```
