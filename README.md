
<!-- README.md is generated from README.Rmd. Please edit that file -->

# jamdown

<!-- badges: start -->

<!-- badges: end -->

The goal of jamdown is to provide a collection of bioinformatics
analysis workflows in the form of Rmarkdown `.Rmd` files, and to provide
useful supporting functions.

The workflows have “opinionated” default values, however are intended to
support flexible options in a robust way. Workflows tend to use the
strategy “Use both approaches and compare results” and so the data
formats typically maintain parallel output at each step, to facilitate
comparing the output downstream.

## Installation

You can install the development version of jamdown like so:

``` r
remotes::install_github("jmw86069/jamdown")
```

## Rmarkdown templates

Rmarkdown templates are stored in the directory `inst/rmd_templates`,
which becomes `jamdown/rmd_templates` when the R package is installed.

List the files in the `rmd_templates` folder:

``` r
list.files(path=system.file(package="jamdown", "rmd_templates"))
#> character(0)
```
