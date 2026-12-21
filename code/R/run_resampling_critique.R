# ---- Why the published resampling analyses can't answer "how many participants?" ----
# Runs the Tullis & Wood (2004) procedure on simulated data where the truth is
# known, and stores results for simulation_resampling_critique.qmd.
#
#   One large dataset is analysed as if the researcher had stopped collecting at
#   M = 30, 60, 120, 250, 500 or 1000 participants, under three populations:
#   calibrated agreement, low agreement, and no shared structure at all (every
#   participant sorts at random). The procedure is compared with true recovery
#   and with an independent replication (two fresh samples of n).
#
# Card-sort parameters are the calibrated closed-sort values from
# simulation_latent_space_dgp.qmd (K = 40 cards, C = 8 categories, tau = 0.5,
# sigma_w = 0.25, sigma_b = 0.2, kappa = 0.6); the low- and very-low-agreement
# scenarios raise sigma_w to 1 and 2.

source("R/latent_dgp.R")
set.seed(20261221)

K <- 40L; C <- 8L
kappa <- 0.6
Npop    <- 20000L                       # approximates the population matrix
M_vals  <- c(30L, 60L, 120L, 250L, 500L, 1000L)
n_grid  <- sort(unique(c(2:10, 12, 15, 20, 25, 30, 40, 50, 60, 75, 90, 100, 120,
                         150, 200, 250, 300, 400, 500, 600, 750, 900, 1000)))
n_draws <- 50L                          # subsamples per (M, n), as in the literature
n_sets  <- 40L                          # independent card sets per scenario

u <- upper.tri(diag(K))
mantel <- function(a, b) suppressWarnings(cor(a[u], b[u]))

# Tullis & Wood procedure: subsample n of the M participants (without
# replacement) and correlate with the full M-participant matrix.
tw_curve <- function(A, Om_full, ns) {
  M <- nrow(A)
  vapply(ns, function(n) {
    mean(replicate(n_draws, mantel(coassign(A[sample(M, n), , drop = FALSE], C), Om_full)))
  }, numeric(1))
}

# Subsample sizes for a dataset of M: the common grid below M, plus fixed
# fractions of M so every curve is traced right up to its own full sample.
ns_for <- function(M) sort(unique(c(n_grid[n_grid < M],
                                    round(M * c(.5, .6, .7, .8, .9, .95)), M - 1L)))

# Scenarios: calibrated agreement, two levels of noisier participants (larger
# within-person perception noise sigma_w), and a null population in which
# every participant sorts at random.
scenarios <- list(
  list(name = "Calibrated agreement", tau = 0.5, sb = 0.2, sw = 0.25),
  list(name = "Low agreement",        tau = 0.5, sb = 0.2, sw = 1.0),
  list(name = "Very low agreement",   tau = 0.5, sb = 0.2, sw = 2.0),
  list(name = "No shared structure",  tau = NA,  sb = NA,  sw = NA)
)
null_sort <- function(N) matrix(sample(C, N * K, replace = TRUE), N, K)

one_set <- function(sc, s) {
  if (is.na(sc$tau)) {
    draw <- null_sort
    Om   <- NULL                                                   # population matrix is constant
  } else {
    cs   <- gen_cardset(K, C, sc$tau)
    draw <- function(N) sim_closed(cs, N, sc$sw, sc$sb, kappa)
    Om   <- coassign(draw(Npop), C)
  }
  A    <- draw(max(M_vals))                                        # one dataset
  Aind <- draw(max(n_grid))                                        # an independent replication
  res <- lapply(M_vals, function(M) {
    AM <- A[seq_len(M), , drop = FALSE]                            # "stopped collecting at M"
    ns <- ns_for(M)
    data.frame(M = M, n = ns, r = tw_curve(AM, coassign(AM, C), ns),
               curve = "Resampling (vs. own full sample)")
  })
  first_n <- function(X, n) coassign(X[seq_len(n), , drop = FALSE], C)
  repl <- data.frame(M = NA, n = n_grid,
                     r = vapply(n_grid, function(n) mantel(first_n(A, n), first_n(Aind, n)), 0),
                     curve = "Independent replication (two fresh samples of n)")
  truth <- if (is.null(Om)) NULL else
    data.frame(M = NA, n = n_grid, r = vapply(n_grid, function(n) mantel(first_n(A, n), Om), 0),
               curve = "True recovery (vs. population)")
  out <- rbind(do.call(rbind, res), repl, truth)
  out$set <- s; out$scenario <- sc$name
  out
}

demo <- do.call(rbind, lapply(scenarios, function(sc) {
  do.call(rbind, lapply(seq_len(n_sets), function(s) {
    if (s %% 10 == 0) message(sc$name, ": set ", s, "/", n_sets)
    one_set(sc, s)
  }))
}))

dir.create("results", showWarnings = FALSE)
saveRDS(list(demo = demo,
             params = list(K = K, C = C, kappa = kappa, scenarios = scenarios,
                           Npop = Npop, M_vals = M_vals, n_draws = n_draws, n_sets = n_sets)),
        "../data/outputs/results/resampling_critique.rds")
