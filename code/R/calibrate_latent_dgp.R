# Empirical diagnostics and calibration of the latent-space DGP against the two
# raw closed card sorts of Dougalis & Katsanos (2025). The raw data are
# downloaded from the authors' repository at run time (not redistributed here);
# only derived summary statistics are cached.
# Usage (from the code/ folder): Rscript R/calibrate_latent_dgp.R
source("R/latent_dgp.R")
library(parallel)
cores <- max(1L, detectCores())

base <- paste0("https://raw.githubusercontent.com/theodougalis/",
               "Minimum-number-of-participants-for-collecting-reliable-data-from-closed-card-sorting-experiments/",
               "main/Data%20Analysis/")
read_sort <- function(file) {
  d <- read.csv(paste0(base, file), header = FALSE, encoding = "UTF-8", stringsAsFactors = FALSE)[, 1:4]
  names(d) <- c("pid", "card", "label", "cat")
  d <- d[d$cat != "", ]
  A <- tapply(match(d$cat, unique(d$cat)), list(d$pid, d$card), function(x) x[1])
  A[complete.cases(A), ]
}

RNGkind("L'Ecuyer-CMRG"); set.seed(7)
datasets <- c(Tourismos = "tourismos.csv", Skroutz = "skroutz.csv")
empirical <- lapply(datasets, function(f) {
  A <- read_sort(f); C <- max(A); K <- ncol(A); N <- nrow(A)
  obs <- calib_stats(A, C)
  # Permutation null: shuffle each card's column across participants. This keeps
  # every card's placement distribution but removes within-person dependence.
  null <- t(replicate(500, calib_stats(apply(A, 2, sample), C)))
  list(N = N, K = K, C = C, obs = obs, null = null)
})

# Grid search (simulated method of moments) for the latent-space DGP
grid <- expand.grid(tau = c(.2, .3, .4, .5, .6, .7), sw = c(.1, .2, .3, .4),
                    sb = c(0, .1, .2, .3, .4), kappa = c(0, .4, .8))
nrep <- 16
latent_fit <- lapply(empirical, function(e) {
  sims <- mclapply(seq_len(nrow(grid)), function(i) {
    p <- grid[i, ]
    rowMeans(sapply(seq_len(nrep), function(r)
      calib_stats(sim_closed(gen_cardset(e$K, e$C, p$tau), e$N, p$sw, p$sb, p$kappa), e$C)))
  }, mc.cores = cores, mc.set.seed = TRUE)
  cbind(grid, do.call(rbind, sims))
})
# Same statistics under the original symmetric-Dirichlet DGP
alphas <- c(.02, .03, .04, .05, .06, .08, .1, .12, .15, .2, .3)
dirichlet_fit <- lapply(empirical, function(e) {
  sims <- mclapply(alphas, function(a)
    rowMeans(sapply(seq_len(nrep * 3), function(r) calib_stats(sim_dirichlet(e$K, e$C, a, e$N), e$C))),
    mc.cores = cores, mc.set.seed = TRUE)
  cbind(alpha = alphas, do.call(rbind, sims))
})
dir.create("results", showWarnings = FALSE)
saveRDS(list(empirical = empirical, latent_fit = latent_fit, dirichlet_fit = dirichlet_fit),
        "../data/outputs/results/latent_calibration.rds")
