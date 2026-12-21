# ---- Latent-space (Thurstonian nearest-prototype) DGP for card sorting ----
# Categories have prototypes in a D-dim semantic space; cards have fixed
# locations; each participant perceives cards with noise and holds a personally
# shifted version of the category prototypes. Closed sort = nearest prototype.

gen_cardset <- function(K, C, tau, D = 3L, p_contest = 0, sub_shift = 0) {
  mu <- matrix(rnorm(C * D), C, D)
  dm <- as.matrix(dist(mu)); diag(dm) <- Inf
  mu <- mu / median(apply(dm, 1, min))          # median nearest-neighbour distance = 1
  dm <- as.matrix(dist(mu)); diag(dm) <- Inf
  home <- rep_len(sample(C), K)                  # balanced home categories
  X <- mu[home, , drop = FALSE] + tau * matrix(rnorm(K * D), K, D)
  # Contested cards: sit midway between their home category and its nearest
  # neighbour, so the population is genuinely split between two categories.
  n_contest <- round(p_contest * K)
  if (n_contest > 0) {
    ks <- sample(K, n_contest)
    nb <- apply(dm[home[ks], , drop = FALSE], 1, which.min)
    X[ks, ] <- (mu[home[ks], , drop = FALSE] + mu[nb, , drop = FALSE]) / 2 +
      0.1 * matrix(rnorm(n_contest * D), n_contest, D)
  }
  # Systematic shift of every prototype for a minority subgroup of participants
  # (a coherent alternative mental model); used by sim_closed() via psi.
  Delta <- if (sub_shift > 0) sub_shift * matrix(rnorm(C * D), C, D) else NULL
  list(mu = mu, X = X, home = home, K = K, C = C, D = D, Delta = Delta)
}

# Participant-level draws, returns N x K matrix of category choices (closed sort)
sim_closed <- function(cs, N, sw, sb, kappa = 0, psi = 0) {
  K <- cs$K; C <- cs$C; D <- cs$D
  swn <- sw * exp(kappa * rnorm(N) - kappa^2 / 2)            # carefulness heterogeneity
  grp <- if (psi > 0) rbinom(N, 1, psi) else 0              # 1 = minority subgroup
  dist <- array(0, c(N, K, C))
  for (d in seq_len(D)) {
    Xd  <- matrix(cs$X[, d], N, K, byrow = TRUE) + swn * matrix(rnorm(N * K), N, K)
    Mud <- matrix(cs$mu[, d], N, C, byrow = TRUE) + sb * matrix(rnorm(N * C), N, C)
    if (!is.null(cs$Delta)) Mud <- Mud + grp * matrix(cs$Delta[, d], N, C, byrow = TRUE)
    for (g in seq_len(C)) dist[, , g] <- dist[, , g] + (Xd - Mud[, g])^2
  }
  A <- matrix(0L, N, K)
  best <- dist[, , 1]; A[] <- 1L
  for (g in 2:C) { w <- dist[, , g] < best; best[w] <- dist[, , g][w]; A[w] <- g }
  A
}

placement <- function(A, C) t(apply(A, 2, tabulate, nbins = C)) / nrow(A)
coassign <- function(A, C) {
  K <- ncol(A); m <- matrix(0, K, K)
  for (g in seq_len(C)) { I <- (A == g) * 1; m <- m + crossprod(I) }
  m / nrow(A)
}

# Summary statistics used for calibration (all comparable at the observed N)
calib_stats <- function(A, C) {
  P <- placement(A, C); Om <- coassign(A, C); u <- upper.tri(Om)
  srt <- t(apply(P, 1, sort, decreasing = TRUE))
  top <- srt[, 1]; mar <- srt[, 1] - srt[, 2]
  modal <- max.col(P, ties.method = "first")
  pm <- rowMeans(sweep(A, 2, modal, "=="))
  c(top10 = quantile(top, .1, names = FALSE), top25 = quantile(top, .25, names = FALSE),
    top50 = median(top), top75 = quantile(top, .75, names = FALSE),
    mar10 = quantile(mar, .1, names = FALSE), mar50 = median(mar),
    sd_excess = sd((Om - tcrossprod(P))[u]),
    sd_pm = sd(pm))
}

# Dirichlet (old) DGP for comparison
sim_dirichlet <- function(K, C, alpha, N) {
  g <- matrix(rgamma(K * C, alpha), K, C); P <- g / rowSums(g)
  P[!is.finite(P)] <- 1 / C
  sapply(seq_len(K), function(k) sample(C, N, TRUE, P[k, ]))
}

# ---- Open sort: each participant forms their own groups ----
# Participant n perceives noisy card positions, holds shifted prototypes, and
# chooses how many groups to make (lumpers vs splitters). Groups are formed by
# a few k-means steps seeded at the participant's own prototypes.
sim_open <- function(cs, N, sw, sb, kappa = 0, sG = 1.5) {
  K <- cs$K; C <- cs$C; D <- cs$D
  swn <- sw * exp(kappa * rnorm(N) - kappa^2 / 2)
  Gn <- pmin(pmax(C + round(rnorm(N, 0, sG)), 2L), K %/% 2)
  A <- matrix(0L, N, K)
  for (n in seq_len(N)) {
    Xn  <- cs$X + swn[n] * matrix(rnorm(K * D), K, D)
    Mun <- cs$mu + sb * matrix(rnorm(C * D), C, D)
    G <- Gn[n]
    cen <- if (G <= C) Mun[sample(C, G), , drop = FALSE] else
      rbind(Mun, Xn[sample(K, G - C), , drop = FALSE])
    cl <- tryCatch(kmeans(Xn, cen, iter.max = 10, algorithm = "Lloyd")$cluster,
                   error = function(e) { # empty cluster: fall back to nearest centre
                     max.col(-as.matrix(dist(rbind(cen, Xn)))[-(1:G), 1:G, drop = FALSE]) })
    A[n, ] <- cl
  }
  A
}
coassign_open <- function(A) {
  K <- ncol(A); m <- matrix(0, K, K)
  for (n in seq_len(nrow(A))) m <- m + outer(A[n, ], A[n, ], "==")
  m / nrow(A)
}
ari <- function(a, b) {
  tab <- table(a, b); n <- sum(tab); c2 <- function(x) sum(choose(x, 2))
  s <- c2(tab); sa <- c2(rowSums(tab)); sb <- c2(colSums(tab)); e <- sa * sb / choose(n, 2)
  (s - e) / ((sa + sb) / 2 - e)
}
cluster_partition <- function(Om, G) cutree(hclust(as.dist(1 - Om), "average"), G)

# ---- One replicate: closed sort ----
# Draws one card set, approximates its population with Npop participants,
# draws one sample of max(Ns) participants, and scores nested prefixes.
closed_rep <- function(K, C, tau, sb, Ns, sw = 0.25, kappa = 0.6, eps = 0.10,
                       Npop = 10000L, dgp = c("latent", "dirichlet"), alpha = NA) {
  dgp <- match.arg(dgp)
  if (dgp == "latent") {
    cs   <- gen_cardset(K, C, tau)
    Apop <- sim_closed(cs, Npop, sw, sb, kappa)
    As   <- sim_closed(cs, max(Ns), sw, sb, kappa)
  } else {
    g <- matrix(rgamma(K * C, alpha), K, C); Ptrue <- g / rowSums(g)
    Ptrue[!is.finite(Ptrue)] <- 1 / C
    draw <- function(n) sapply(seq_len(K), function(k) sample(C, n, TRUE, Ptrue[k, ]))
    Apop <- draw(Npop); As <- draw(max(Ns))
  }
  P  <- placement(Apop, C); Om <- coassign(Apop, C); u <- upper.tri(Om)
  pmax_k <- apply(P, 1, max); modal <- max.col(P, ties.method = "first")
  out <- lapply(Ns, function(N) {
    A  <- As[seq_len(N), , drop = FALSE]
    Ph <- placement(A, C); Oh <- coassign(A, C)
    pick <- max.col(Ph, ties.method = "random")       # sample plurality category
    regret <- pmax_k - P[cbind(seq_len(K), pick)]
    est_err <- abs(Ph[cbind(seq_len(K), modal)] - P[cbind(seq_len(K), modal)])
    data.frame(N = N,
               eps_correct = mean(regret <= eps),       # share of cards placed ε-optimally
               all_eps     = all(regret <= eps),        # every card ε-optimal
               exact_mode  = mean(pick == modal),       # strict plurality match
               mean_regret = mean(regret),
               agree_ok    = mean(est_err <= 0.10),     # agreement % within ±10 pts
               mantel_r    = suppressWarnings(cor(Oh[u], Om[u])))
  })
  do.call(rbind, out)
}

# ---- One replicate: open sort ----
# Share of card pairs whose "grouped together by most people?" call (> 50%)
# matches the population, ignoring pairs within eps of 50% (indifference zone).
pair_decisions <- function(oh, om, eps, summary = mean) {
  keep <- abs(om - 0.5) > eps
  summary((oh[keep] > 0.5) == (om[keep] > 0.5))
}
open_rep <- function(K, C, tau, sb, Ns, sw = 0.25, kappa = 0.6, sG = 1.5, eps = 0.10,
                     Npop = 2000L) {
  cs   <- gen_cardset(K, C, tau)
  Om   <- coassign_open(suppressWarnings(sim_open(cs, Npop, sw, sb, kappa, sG)))
  As   <- suppressWarnings(sim_open(cs, max(Ns), sw, sb, kappa, sG))
  u    <- upper.tri(Om)
  target <- cluster_partition(Om, C)
  out <- lapply(Ns, function(N) {
    Oh <- coassign_open(As[seq_len(N), , drop = FALSE])
    data.frame(N = N,
               ari      = ari(cluster_partition(Oh, C), target),
               pair_ok  = pair_decisions(Oh[u], Om[u], eps),
               pair_all = pair_decisions(Oh[u], Om[u], eps, all),
               # same, restricted to pairs most people group together
               pair_together = pair_decisions(Oh[u][Om[u] > 0.5 + eps], Om[u][Om[u] > 0.5 + eps], eps),
               mantel_r = suppressWarnings(cor(Oh[u], Om[u])))
  })
  do.call(rbind, out)
}

# ---- One replicate for the broad sweep (closed sort) ----
# All DGP factors are arguments; several indifference zones are scored on the
# same draws.
sweep_rep <- function(K, C, tau, sw, sb, kappa, p_contest, psi, sub_shift, Ns,
                      eps = c(0.05, 0.10, 0.15), Npop = 5000L) {
  cs   <- gen_cardset(K, C, tau, p_contest = p_contest, sub_shift = sub_shift)
  P    <- placement(sim_closed(cs, Npop, sw, sb, kappa, psi), C)
  As   <- sim_closed(cs, max(Ns), sw, sb, kappa, psi)
  pmax_k <- apply(P, 1, max)
  out <- lapply(Ns, function(N) {
    pick   <- max.col(placement(As[seq_len(N), , drop = FALSE], C), ties.method = "random")
    regret <- pmax_k - P[cbind(seq_len(K), pick)]
    data.frame(N = N, eps = eps,
               eps_correct = sapply(eps, function(e) mean(regret <= e)),
               all_eps     = sapply(eps, function(e) all(regret <= e)))
  })
  do.call(rbind, out)
}

# Smallest N at which curve y(N) reaches thr, interpolated on log N.
# Returns Inf if never reached within the simulated range.
interp_nstar <- function(N, y, thr) {
  i <- which(y >= thr)[1]
  if (is.na(i)) return(Inf)
  if (i == 1) return(N[1])
  f <- (thr - y[i - 1]) / (y[i] - y[i - 1])
  exp(log(N[i - 1]) + f * (log(N[i]) - log(N[i - 1])))
}
