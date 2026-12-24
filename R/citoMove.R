#' @title citoMove - an R package for animal movement analysis using deep learning
#' @name citoMove
#' @aliases citoMove-package
#' @description Fits step-selection functions, i.e. models of animal movement and habitat selection, with deep neural networks. The package builds on \pkg{cito} and adds a conditional logit likelihood for fully connected, convolutional and multi-modal networks.
#' @details
#' A typical analysis has the following steps:
#' 1. Generate random steps for each observed step with [createRandomSteps()].
#'    [simulateTrack()] simulates tracks with
#'    known selection parameters for testing.
#' 2. Extract the environment at the end point of each step, as covariates with
#'    [extractStepCovariates()] or as images with [extractStepImagekernels()].
#' 3. Fit the model with [dnn_ssf()] (covariates), [cnn_ssf()] (images) or
#'    [mmn_ssf()] (several inputs). The response must be numeric, so convert
#'    the logical column `case_` with `as.integer()`.
#' 4. Interpret a model fitted with [dnn_ssf()] with `summary()` and the effect
#'    plots of \pkg{cito}, e.g. [cito::ALE()].
#'
#' Random steps from [amt::random_steps()] can be used as well; extract their
#' covariates with [amt::extract_covariates()].
#'
#' See also the vignette "Introduction to citoMove".
#' @seealso [createRandomSteps()], [extractStepCovariates()],
#'   [extractStepImagekernels()], [simulateTrack()], [dnn_ssf()], [cnn_ssf()],
#'   [mmn_ssf()], [wildboar]
#' @keywords internal
#' @importFrom cito dnn cnn mmn
"_PACKAGE"
NULL
