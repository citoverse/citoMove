# Version 0.2.0
## citoMove submission 1

Dear CRAN Team,

this is a new submission. The package extends 'cito' with step-selection functions, i.e. models
of animal movement and habitat selection.

The neural networks are fitted with 'torch', whose backend has to be downloaded separately.
Examples and vignette chunks that fit a model are therefore only run if
`torch::torch_is_installed()` is `TRUE`.

## R CMD check results

Checked with `R CMD check --as-cran` on Windows 11 (R 4.6.2), with and without the torch backend:

0 errors | 0 warnings | 3 notes

* New submission.
* The example of createRandomSteps() takes 9 s on this machine, mostly for loading the packages
  'terra' and 'amt'. The same code takes less than 5 s in the examples that run later.
* A file 'lastMiKTeXException' in the temp directory, written by the local LaTeX installation.
