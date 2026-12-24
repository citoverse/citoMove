library(citoMove)

data(wildboar)
str(wildboar)

# Fit a step-selection model to the first 200 strata (21 rows each). The fit
# requires the torch backend, see ?torch::install_torch
if (torch::torch_is_installed()) {
  torch::torch_set_num_threads(1)  # enough for this small example
  model = dnn_ssf(as.integer(case_) ~ dtw + imp + hab, data = as.data.frame(wildboar)[1:4200, ],
                  n_control = 20, epochs = 10L, plot = FALSE, verbose = FALSE)
  summary(model)
}
