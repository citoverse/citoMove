
<!-- README.md is generated from README.Rmd. Please edit that file -->

# citoMove

The goal of citoMove is to provide a user-friendly R package for
analyzing movement data with DNNs.

## Installation

You can install the development version of citoMove from
[GitHub](https://github.com/) via:

``` r
# install.packages("devtools")
devtools::install_github("citoverse/citoMove")
```

The models are fitted with ‘torch’, whose backend has to be downloaded
once with `torch::install_torch()`.

# Example - analysis of a deer movement track

``` r
set.seed(123)
library(amt)
#> 
#> Attaching package: 'amt'
#> The following object is masked from 'package:stats':
#> 
#>     filter
library(citoMove)
#> Loading required package: cito
library(terra)
#> terra 1.9.50
```

The following code creates a spatial covariate: the distance to the next
forest.

``` r
forest <- amt::get_sh_forest()
forest <- terra::subst(forest, 0, NA)
forest_dist <- distance(forest)
names(forest_dist) <- "forest_dist"
plot(forest_dist)
```

<img src="man/figures/README-unnamed-chunk-4-1.png" alt="" width="100%" />

Next, we load the tracking data of one red deer individual. From amt
documentation: 826 GPS relocations of one red deer from northern
Germany. The data is already resampled to a regular time interval of 6
hours and the coordinate reference system is transformed to epsg:3035.

The following code orders the data, creates random steps, and extracts
the environmental predictor (distance to forest) created above for all
observed and random steps.

``` r
dat_ssf <- amt::deer |> 
  steps_by_burst() |> 
  random_steps() |> 
  extract_covariates(forest_dist) |> 
  mutate(case_ = as.integer(case_))
#> Warning in random_steps.bursted_steps_xyt(steps_by_burst(amt::deer)): Some
#> bursts contain < 3 steps and will be removed
```

Now, we can fit the deep neural network (dnn) using citoMove:

``` r
model = dnn_ssf(case_ ~ forest_dist, data = dat_ssf, epochs = 30L, plot = T, verbose = FALSE)
#> Warning: Unknown or uninitialised column: `density`.
```

<img src="man/figures/README-unnamed-chunk-6-1.png" alt="" width="100%" />

The plot that is produced visualizes the improvement of the model during
training. The default architecture of the neural networks entails two
hidden layers. We can visualize the architecture via

``` r
plot(model, plot_type = "arch")
```

<img src="man/figures/README-unnamed-chunk-7-1.png" alt="" width="100%" />

A summary of the fitted model is provided via

``` r
summary(model)
#> Summary of Deep Neural Network Model
#> 
#> Feature Importance:
#>      variable importance_1
#> 1 forest_dist     1.258382
#> 
#> Average Conditional Effects:
#>                    [,1]
#> forest_dist -0.02638455
```

The cito package contains several options to create effect plots. Our
current recommendation is to use accumulated local effect (ALE) plots to
visualize the estimated selection effects

``` r
ALE(model)
```

<img src="man/figures/README-unnamed-chunk-9-1.png" alt="" width="100%" />
