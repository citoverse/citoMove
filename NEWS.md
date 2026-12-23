# citoMove 0.2.0

First CRAN release. Changes are relative to the development version on GitHub of March 2026; later development versions already contain some of them.

## New features

* `cnn_ssf()` fits step-selection models with convolutional neural networks to images of the habitat around each step, and `mmn_ssf()` combines several inputs, e.g. habitat images and tabular step covariates, in one model.
* `createRandomSteps()` generates random steps from gamma and von Mises distributions, a kernel density estimate or a random forest, and stores their sampling density, which `dnn_ssf()` uses automatically to correct for non-uniform sampling (for `cnn_ssf()` and `mmn_ssf()`, pass it as `density`). The random forest option (`estimator = "density_advanced"`) requires the suggested packages randomForest and BayesianTools.
* `extractStepCovariates()` and `extractStepImagekernels()` extract raster values and image sections at the end points of all steps, as input for `dnn_ssf()` and `cnn_ssf()`.
* `simulateTrack()` simulates animal tracks with known movement and habitat selection parameters.

## Changes

* `dnn_ssf()` stops with an error if the rows are not grouped by stratum or if a stratum is incomplete or does not contain exactly one observed step. Before, only incomplete strata were noticed, and they were removed with a message.
* citoMove now requires R 4.1.0 and cito 1.2.1, which is available on CRAN; the development version of cito is no longer needed.

## Bug fixes

* `dnn_ssf()` now uses the sampling density of the random steps (column `density`) as an offset, `-log(density)`, in the likelihood. Before, it had no effect on the fitted model.
