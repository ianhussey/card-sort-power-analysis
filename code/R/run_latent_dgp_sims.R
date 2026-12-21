# Runs the latent-space DGP simulations and caches results.
# Usage (from the code/ folder): Rscript R/run_latent_dgp_sims.R
# Uses parallel::mclapply (forking); on Windows set cores <- 1.
source("R/latent_dgp.R")
library(parallel)
cores <- max(1L, detectCores() - 0L)
Ns <- c(5, 10, 15, 20, 25, 30, 40, 50, 75, 100, 150, 200, 300)

run_grid <- function(grid, fun, reps, seed) {
  RNGkind("L'Ecuyer-CMRG"); set.seed(seed)
  jobs <- grid[rep(seq_len(nrow(grid)), each = reps), , drop = FALSE]
  jobs$rep <- ave(seq_len(nrow(jobs)), jobs$cell, FUN = seq_along)
  res <- mclapply(seq_len(nrow(jobs)), function(i) {
    out <- do.call(fun, c(as.list(jobs[i, setdiff(names(jobs), c("cell", "rep"))]), list(Ns = Ns)))
    cbind(jobs[rep(i, nrow(out)), ], out, row.names = NULL)
  }, mc.cores = cores, mc.set.seed = TRUE)
  do.call(rbind, res)
}

if (!file.exists("../data/outputs/results/latent_closed.rds")) {
  dir.create("results", showWarnings = FALSE)
  g <- expand.grid(K = c(20, 40, 80), C = c(5, 8), tau = c(0.3, 0.5, 0.7), sb = c(0, 0.2, 0.4))
  g$cell <- seq_len(nrow(g))
  saveRDS(run_grid(g, closed_rep, reps = 200, seed = 101), "../data/outputs/results/latent_closed.rds")
}
if (!file.exists("../data/outputs/results/dirichlet_closed.rds")) {
  g <- expand.grid(K = c(20, 40, 80), C = c(5, 8), alpha = c(0.08, 0.2))
  g$cell <- seq_len(nrow(g)); g$tau <- NA; g$sb <- NA; g$dgp <- "dirichlet"
  saveRDS(run_grid(g, closed_rep, reps = 200, seed = 102), "../data/outputs/results/dirichlet_closed.rds")
}
if (!file.exists("../data/outputs/results/latent_open.rds")) {
  g <- expand.grid(K = c(20, 40), C = c(5, 8), tau = c(0.3, 0.5, 0.7), sb = c(0, 0.2, 0.4))
  g$cell <- seq_len(nrow(g))
  saveRDS(run_grid(g, open_rep, reps = 120, seed = 103), "../data/outputs/results/latent_open.rds")
}
