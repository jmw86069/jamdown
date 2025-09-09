# TODO for jamdown

## 09sep2025

* Add Rmd template files

   * RNA-seq - Salmon quant data
   * Nanostring - RCC or csv data
   * Transcriptome array - Affymetrix, Illumina, Agilent
   * Proteome array - SomaLogic, Olink, Myriad RBM

* Document `curation.txt` format and logic.
* Consider copying supporting functions:

   * `platjam::rmd_tab_iterator()`
   * `platjam::design2colors()`

* Enhance `rmd_tab_iterator()`

   * Option to hide tabs with only one tab value - to simplify output.
   * Option to run without any output - no tabs - silent mode.
   * Consider using `envir` as standard way to pass data into the function
   
      * Some "arguments" would be passed via `envir` variables, not usually
      variables which would be iterated, but may be customizable.
      Some variables may be necessary but not iterated, such as `se`.
   
   * Replace existing long custom function code with re-usable functions
   from `jamdown`.
   * Add "rmd tab templates" to simplify `rmd_tab_iterator()`

      * Determine how best to store results for reused, save into `envir`?
      * `heatmap_fn()` - create a heatmap for given tabsets
      * `jammaplot_fn()` - MA-plots using `jamma`.
      * `venndir_fn()` - Venn diagrams
      * `detected_rows_fn()` - call `se_detected_rows()`
      * `sedesign_fn()` - create one or more `sedesign`,
      print design and contrast matrices as kable tables.
      * `secontrast_fn()` - call `se_contrast_stats()` on each `sedesign`

