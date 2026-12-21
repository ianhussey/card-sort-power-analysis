# Broad sweep over the latent-space DGP (closed sort).
# Conditions are sampled uniformly at random from the factor ranges below,
# so N* can be modelled as a function of all factors jointly.
# Usage (from the code/ folder): Rscript R/run_sweep_sims.R  (~45 min on 4 cores)
source("R/latent_dgp.R")
library(parallel)
cores <- max(1L, detectCores())
Ns <- c(5, 10, 15, 20, 30, 40, 50, 75, 100, 150, 200, 300, 400, 500)
n_cond <- 320; reps <- 80

RNGkind("L'Ecuyer-CMRG"); set.seed(2026)
conds <- data.frame(
  cond      = seq_len(n_cond),
  K         = sample(15:80, n_cond, TRUE),     # cards
  C         = sample(4:10, n_cond, TRUE),      # categories
  tau       = runif(n_cond, 0.2, 0.7),         # card-set clarity (spread around home)
  sw        = runif(n_cond, 0.1, 0.4),         # within-person perceptual noise
  sb        = runif(n_cond, 0.0, 0.4),         # between-person prototype variation
  kappa     = runif(n_cond, 0.0, 1.0),         # heterogeneity in carefulness
  p_contest = runif(n_cond, 0.0, 0.3),         # share of genuinely contested cards
  psi       = runif(n_cond, 0.0, 0.4),         # share of participants in a minority subgroup
  sub_shift = runif(n_cond, 0.2, 1.0)          # how different the subgroup's model is
)

if (!file.exists("../data/outputs/results/sweep_closed.rds")) {
  jobs <- conds[rep(seq_len(n_cond), each = reps), ]
  res <- mclapply(seq_len(nrow(jobs)), function(i) {
    j <- jobs[i, ]
    out <- sweep_rep(j$K, j$C, j$tau, j$sw, j$sb, j$kappa, j$p_contest, j$psi, j$sub_shift, Ns)
    out$cond <- j$cond
    out
  }, mc.cores = cores, mc.set.seed = TRUE)
  res <- do.call(rbind, res)
  sweep <- aggregate(cbind(eps_correct, all_eps) ~ cond + eps + N, data = res, FUN = mean)
  saveRDS(list(conds = conds, curves = sweep, reps = reps), "../data/outputs/results/sweep_closed.rds")
}
