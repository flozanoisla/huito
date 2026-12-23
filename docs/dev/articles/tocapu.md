# Tocapu

**Tocapu for R** is an interface developed from the `huito` package, an
open-source R package that enables flexible and reproducible label
design. Its name evokes *tocapus*, symbolic geometric elements of Andean
iconography, integrating a cultural dimension into the technological
development.

Data quality starts at data collection, but this step is often
underestimated. Well-designed labels can reduce collection errors and
speed up analysis. Tocapu supports reproducible, customized label
creation: each element (text, image, QR code or shape) is incorporated
as an independent layer, so labels can be **linked to a fieldbook** (one
label per row, e.g. for field tags) or **designed freely** as a
standalone template (e.g. a logo or sticker), without any data behind
it.

[![Demo](https://lozanoisla.com/img/youtube.png "Demo")](https://www.youtube.com/playlist?list=PLZVasfsF8pv0)
Demo

[![Tocapu for
R](https://huito.inkaverse.com/img/tocapu-logo.png "Tocapu")](https://tocapu.inkaverse.com/)
Tocapu

## App modules

The application is organized in three tabs that follow the workflow
**load data → design → download**. A progress bar and a “Next” link at
the top of each tab guide you through the steps, and the interface is
available in English and Spanish (EN/ES switch).

| Tab | Description |
|----|----|
| **Intro** | Import the fieldbook (public Google Sheet URL or Excel file). Optional: without data you can still design static labels. |
| **Design** | Build the label with layers (text, image, QR) on an interactive canvas. Two modes: **Label** (data-driven labels, one per fieldbook row) and **Sticker** (a single design inside a hexagon frame). Designs can start from the **huito examples** and be saved/reloaded as a `.json` file. |
| **Download** | Preview the sheet and export it to PDF (labels) or PNG (stickers), in any paper size, with the number of labels and spacing you need. |

## Data processing

### Fieldbook

If your labels will be **linked to a database**, go to the “Intro” tab
first and load your fieldbook. Tocapu reads it from a **public Google
Sheet URL** (shared as “Anyone with the link can view”; the tab in the
link, `gid`, is the one loaded) or from an uploaded **Excel (.xlsx /
.xls) file**.

Once loaded, the data is shown in a searchable table together with a
summary of the source (rows and columns), and it can be removed with
**Clear data**. Each row of the sheet becomes one label, and each column
(e.g. `barcode`, `plots`, `block`, `condition`, `genotypes`) becomes a
field that can be linked to a text or QR element in the “Design” tab. If
you only want to build a standalone design (a logo, a sticker), this
step is not necessary — go directly to “Design”.

![](tocapu_intro.jpeg)

Intro tab: fieldbook imported from an Excel file (24 rows, 5 columns)

### Label design

The “Design” tab has three panels:

- **Settings** (left): the **Label / Sticker** mode switch, label
  **width/height** (cm), **background** color and **border** (color and
  thickness), the **huito examples** to start from, the **Google Fonts**
  to load, and the **Design history** (export/import `.json`).
- **Canvas** (center): an interactive, live preview of the label. Click
  an element to select it, drag it to move it, use the corners to resize
  it and the arrow keys to nudge it (Shift = x5). The toolbar shows the
  position of the selected element and allows centering it horizontally
  or vertically, changing its layer order, duplicating or deleting it,
  and toggling **Snap**. With a fieldbook loaded, **Preview row** lets
  you browse the labels row by row.
- **Elements** (right): the layers that make up the label. Three types
  are available:
  - `Text` — a fixed, manually written text, or a field mapped from the
    fieldbook (e.g. `condition`, `genotypes`).
  - `Image` — a logo or picture, from a URL or a local file.
  - `QR` — a QR code generated from a fieldbook column (e.g. `barcode`),
    with adjustable error correction (L/M/Q/H).

Each layer can be collapsed (–) or deleted (✕), and its properties
(position, size, angle, font, color, etc.) can be edited from its panel.

#### huito examples

The designs published on
[huito.inkaverse.com](https://huito.inkaverse.com/) are available
directly in the app (**Vertical label (QR)**, **Horizontal label** and
**huito sticker**). Loading one replaces the current design and adapts
it to the loaded fieldbook, so it can be used as a ready-to-edit
starting point.

#### Data-driven labels (Label mode)

When elements are bound to fieldbook columns, one label is generated
**per row** of the data. The example below is the “Vertical label (QR)”
design: a `QR` layer bound to `barcode`, `Text` layers bound to `plots`,
`condition` and `genotypes`, an institutional logo and two ruler-style
images used to size specimens or samples in the field.

![](tocapu_design_qr.jpeg)

Design tab (Label mode): data-driven label with the QR element selected,
bound to the barcode column (5.2 x 10 cm)

#### Export for labels

For field labels generated from a fieldbook, several labels are printed
together on a standard sheet. Tocapu computes the layout automatically:
here the 24 labels of the fieldbook are distributed 3 x 2 per page over
4 A4 (21 x 29.7 cm) pages. Press **Preview** to generate the sheet; the
**PDF** download reuses the last preview, so it is instant.

![](tocapu_download_a4.jpeg)

Download tab: 24 data-driven QR labels laid out on A4 sheets (3 x 2 per
page)

#### Shapes / sticker design (Sticker mode)

Tocapu can also be used **without any fieldbook**, to build a standalone
sticker. In **Sticker** mode, a **hexagon frame** covers the whole label
(like
[`huito::include_shape()`](https://huito.inkaverse.com/dev/reference/include_shape.md)):
it goes over images and under texts and QR codes, and its border color,
border width and panel color can be customized. In this example (“huito
sticker”) an `Image` layer and several manually written `Text` layers
are placed inside the hexagon. This produces a **single** design, not
one per row.

![](tocapu_design_logo.jpeg)

Design tab (Sticker mode): hexagon sticker built from an image and
manual text layers (5.08 x 5.08 cm)

#### Design history

Whichever mode you use, the full design (label settings, text, images,
QR) can be saved as a `.json` file with **Export** in **Design
history**, and loaded back later with **Import** to rebuild the exact
same layout - useful for replicating a label across other experiments or
trials, or reusing a sticker design, without redoing the layer setup
each time.

### Export for stickers

For a sticker, the paper size can be set to match the design exactly -
here the predefined “Hexbin” preset (5.5 x 5.5 cm) - and exported as a
**PNG** at the selected resolution (dpi). In the PNG, the panel color of
the hexagon becomes transparent, so the sticker is ready to print or
share.

![](tocapu_download_hexbin.jpeg)

Download tab: sticker exported at the “Hexbin” preset size (5.5 x 5.5
cm); the panel color becomes transparent in the PNG
