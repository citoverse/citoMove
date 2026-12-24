library(citoMove)

# One habitat raster patch per step, 11 alternatives per stratum. The animal
# selects for high values on the diagonal of the patch.
n = 100*11
X = array(runif(n*5*5, -1, 1), dim = c(n, 1, 5, 5))
eta = apply(X[, 1, , ], 1, function(x) 2*sum(diag(x)))
softmax = function(x) exp(x)/sum(exp(x))
Y = as.vector(apply(matrix(eta, nrow = 11), 2, function(x) rmultinom(1, 1, prob = softmax(x))))

# The fit requires the torch backend, see ?torch::install_torch
if (torch::torch_is_installed()) {
  torch::torch_set_num_threads(1)  # enough for this small example
  architecture = create_architecture(conv(n_kernels = 1L, kernel_size = c(5, 5)),
                                     linear(20, activation = "relu"))
  model = cnn_ssf(X = X, Y = Y, density = rep(1, n), n_control = 10L,
                  architecture = architecture, lr = 0.1, epochs = 20L,
                  plot = FALSE, verbose = FALSE)
  predict(model)[1:5]
}
