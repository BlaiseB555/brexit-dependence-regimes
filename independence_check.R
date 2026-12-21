# Independence check for the FX pairs (paper, Section 5.1).
# Reads part2_output.rds, written by Part 2 of across_the_channel.qmd.
# Reports Kendall's tau, Spearman's rho, a permutation Cramer-von Mises test
# of independence, and the likelihood-ratio statistic of the Student-t
# copula against the independence copula (whose log-likelihood is zero).

p2 <- readRDS("part2_output.rds")
set.seed(20161)

# Permutation CvM test of independence on pseudo-observations:
# statistic n * mean_i (C_n(u_i, v_i) - u_i v_i)^2, null by permuting v.
cvm_indep <- function(U, B = 999) {
  n <- nrow(U); u <- rank(U[, 1]) / (n + 1); v <- rank(U[, 2]) / (n + 1)
  stat <- function(u, v) {
    Cn <- vapply(seq_len(n), function(i) mean(u <= u[i] & v <= v[i]), 0)
    n * mean((Cn - u * v)^2)
  }
  s0 <- stat(u, v)
  sb <- replicate(B, stat(u, sample(v)))
  c(stat = s0, p = (1 + sum(sb >= s0)) / (B + 1))
}

out <- list()
for (w in c("pre", "post")) for (pk in c("gbp_f100", "gbp_f250")) {
  U  <- as.matrix(p2$U_pairs[[w]][[pk]])
  kt <- cor.test(U[, 1], U[, 2], method = "kendall",  exact = FALSE)
  sp <- cor.test(U[, 1], U[, 2], method = "spearman", exact = FALSE)
  cv <- cvm_indep(U)
  out[[length(out) + 1]] <- data.frame(
    window = w, pair = pk, n = nrow(U),
    tau = round(unname(kt$estimate), 4), p_tau = signif(kt$p.value, 3),
    rho_s = round(unname(sp$estimate), 4), p_rho_s = signif(sp$p.value, 3),
    cvm = round(cv[["stat"]], 4), p_cvm = round(cv[["p"]], 4))
}
print(do.call(rbind, out), row.names = FALSE)

# Student-t copula versus independence: LR = 2 * logLik(t), since the
# independence copula has log-likelihood zero.
ct <- as.data.frame(p2$comparison_table)
tt <- ct[ct$family == "Student-t" & grepl("^GBP/EUR", ct$pair), ]
tt$LR_vs_indep <- round(2 * tt$logLik, 2)
print(tt[, c("pair", "window", "logLik", "LR_vs_indep")], row.names = FALSE)
