# ADEMP Framework Reference

Summary of Siepe et al. (2024/2026) and the ADEMP-PreReg template for designing, preregistering, and reporting simulation studies in psychology and related fields.

> Siepe, B. S., Bartoš, F., Morris, T. P., Boulesteix, A.-L., Heck, D. W., & Pawel, S. (2024). Simulation studies for methodological research in psychology: A standardized template for planning, preregistration, and reporting. *Psychological Methods*. https://doi.org/10.1037/met0000695
>
> Morris, T. P., White, I. R., & Crowther, M. J. (2019). Using simulation studies to evaluate statistical methods. *Statistics in Medicine*, *38*(11), 2074–2102. https://doi.org/10.1002/sim.8086

---

## What ADEMP Is For

ADEMP is a framework for structuring simulation studies that evaluate or compare statistical methods. It targets **epistemic uncertainty** — uncertainty arising from unregistered choices about which data-generating conditions to include, how to tune methods, and which performance measures to report. Preregistering these decisions before running the simulation prevents post-hoc cherry-picking.

ADEMP is most valuable for **late-phase simulation studies** (Phase III–IV in Heinze et al.'s taxonomy):
- **Phase I** (Theory): New method introduced via mathematical derivations
- **Phase II** (Exploration): Limited, informal preliminary simulations
- **Phase III** (Systematic comparison): Wide-range simulations, neutral evaluation — **preregistration strongly recommended**
- **Phase IV** (Evidence synthesis): Review, extended application, identifying pitfalls — **preregistration strongly recommended**

---

## The Five ADEMP Components

### A — Aims

State the goal of the simulation study and the **statistical task** it addresses. Be precise about what the study will answer. Statistical tasks include:

- **Estimation**: Is method X unbiased / efficient?
- **Hypothesis testing**: Does method X control Type I error / achieve target power?
- **Model selection**: Does criterion X select the correct model?
- **Prediction**: Is method X well-calibrated?
- **Design analysis**: What sample size / design parameter achieves target performance?

*Example aim statement:* "This study evaluates whether parallel analysis reliably recovers the true number of factors across a range of factor structures and sample sizes, compared to the scree plot criterion."

---

### D — Data-Generating Mechanism

#### Specification approach
State how DGM parameters are chosen:
- **Parametric (principled)**: Values chosen to represent substantively meaningful scenarios (e.g., "small/medium/large effect size")
- **Parametric (empirically calibrated)**: Values estimated from real datasets (describe the dataset and estimation method)
- **Resampling**: Bootstrap or permutation from real data (describe the source dataset)

#### DGM factors
List which parameters vary across conditions. For each factor:
- Name and notation
- Values (with justification for chosen range and spacing)
- What it represents substantively

#### Settings held constant
State which parameters are fixed and why (e.g., "the error distribution is normal; robustness to non-normality is left for future work").

#### Factor combination
State how factor levels are combined into conditions:
- **Fully factorial**: all combinations (most common; $\prod_i n_i$ conditions)
- **Partially factorial**: a subset of combinations (used to limit computation; must justify which combinations are excluded)
- **One-at-a-time**: vary one factor at a time with others at a reference value (efficient but misses interactions)
- **Scattershot**: arbitrary selection (not recommended; difficult to interpret)

State the total number of conditions.

---

### E — Estimands and Targets

The estimand is the **true population quantity** that the method is trying to estimate or that performance is measured against. It must be defined before results are seen.

- Be precise: "the null hypothesis is no difference in group means" not just "no effect"
- For multi-parameter models, specify which parameter(s) are primary
- Distinguish the **estimand** (population quantity) from the **target** (e.g., the method's output)
- For design analysis, the estimand is often the performance curve $f(N)$ and the derived threshold $N^*$

---

### M — Methods

For each method under evaluation, specify:
- Which software package and function is used (with version if known)
- All tuning parameters and their values; state explicitly when package defaults are used
- Any preprocessing steps applied to simulated data before the method runs
- What quantity is extracted from each method's output (e.g., p-value, point estimate, confidence interval)

Include pseudocode or actual code for non-standard methods or unusual configurations.

---

### P — Performance Measures

#### Performance measures

Choose measures that directly address the aim. Standard measures and their formulas (from Morris et al., 2019):

| Task | Measure | Formula |
|------|---------|---------|
| Estimation | Bias | $\bar{\hat{\theta}} - \theta$ |
| Estimation | Empirical SE | $\sqrt{\frac{1}{n-1}\sum(\hat{\theta}_i - \bar{\hat{\theta}})^2}$ |
| Estimation | RMSE | $\sqrt{\text{Bias}^2 + \text{EmpSE}^2}$ |
| Estimation | Coverage | $\frac{1}{n}\sum \mathbf{1}(\theta \in \text{CI}_i)$ |
| Hypothesis testing | Type I error rate | $\frac{1}{n}\sum \mathbf{1}(p_i < \alpha \mid H_0)$ |
| Hypothesis testing | Power | $\frac{1}{n}\sum \mathbf{1}(p_i < \alpha \mid H_1)$ |
| Recovery / similarity | Correlation | $r(\hat{\mathbf{v}}, \mathbf{v})$ (e.g., Mantel r) |

#### Monte Carlo Standard Errors (MCSEs)

Every performance estimate has sampling variability due to the finite number of repetitions. Report MCSEs alongside estimates. Key formulas (Morris et al., 2019, Table 3):

| Performance measure | MCSE formula |
|--------------------|-------------|
| Mean (of any quantity $y$) | $s_y / \sqrt{n_{\text{sim}}}$ |
| Proportion (e.g., power $\hat{p}$) | $\sqrt{\hat{p}(1-\hat{p}) / n_{\text{sim}}}$ |
| Median | $\approx s_y \cdot \sqrt{\pi / (2 n_{\text{sim}})}$ |

Report MCSEs in tables (column alongside the estimate) and in plots (error bars of ±1 MCSE). Alternatively, use jackknife MCSEs via the `rsimsum` or `simhelpers` R packages.

#### Number of repetitions

Determine $n_{\text{sim}}$ by targeting a maximum acceptable MCSE:

- For a proportion (power/Type I error): $n_{\text{sim}} \geq \hat{p}(1-\hat{p}) / \text{MCSE}^2$. Worst case ($\hat{p} = 0.50$) and MCSE = 0.005 requires $n_{\text{sim}} = 10{,}000$.
- For a mean: $n_{\text{sim}} \geq (s_y / \text{MCSE})^2$. Requires a pilot estimate of $s_y$ (100 pilot runs is usually sufficient).
- Alternatively, use an **adaptive stopping rule**: preregister that repetitions will continue until MCSE falls below the target, avoiding the need to fix $n_{\text{sim}}$ in advance.

#### Non-convergence and missing values

State explicitly how non-convergence or method failures will be handled:
- Common approach: exclude non-converged cases from performance calculations (case-wise, keeping converged results from other methods in the same replication); report the count per condition.
- If failures are expected to be rare, a brief sentence suffices.

#### Interpretation thresholds *(optional)*

If applicable, preregister what constitutes acceptable / unacceptable performance (e.g., "Type I error rate ≤ 0.075 is considered acceptable robustness to violation"). This prevents post-hoc shifting of goalposts.

---

## Key Concepts from Siepe et al.

### Epistemic vs. aleatory uncertainty
- **Aleatory uncertainty**: random variability across simulation repetitions. Reduced by increasing $n_{\text{sim}}$. MCSE quantifies it.
- **Epistemic uncertainty**: uncertainty from unregistered decisions — which DGM conditions to include, how to tune methods, which performance measures to select. Preregistration addresses epistemic uncertainty; increasing $n_{\text{sim}}$ does not.

### The grid of conditions is a sample
The selected simulation conditions are necessarily a finite sample from the intended scope of inference. Preregistration makes this sampling transparent so readers can evaluate whether the conditions are representative and whether results generalise to their use case.

### Preliminary simulations
- Run with **small $n_{\text{sim}}$** (e.g., 10–50) to catch coding errors and check rough plausibility — not to inform method choices.
- Remain **blind to the ranking of methods** during preliminary experiments. If blinding is impractical, document what was observed and how (if at all) it changed the design.
- Document preliminary experiments in the preregistration (what was run, what was checked, what was changed as a result).

### Adaptive stopping
Instead of a fixed $n_{\text{sim}}$, preregister a stopping rule: "Run until MCSE ≤ 0.005 for all conditions." This avoids needing pilot estimates of $s_y$ and is more computationally efficient.

### Registered Reports
The optimal application of ADEMP preregistration is as a Registered Report (Stage 1 review before data collection). This provides in-principle acceptance contingent on completing the preregistered protocol, insulating results from publication bias.

---

## ADEMP-PreReg Template Section Checklist

Use this as a prompt scaffold when writing a simulation preregistration:

```
## General Information
- [ ] Project description (1–2 sentences)
- [ ] Prior related work / preliminary simulations

## Aims
- [ ] Stated research goal
- [ ] Statistical task identified (estimation / testing / selection / prediction / design)

## Data-Generating Mechanism
- [ ] Specification approach (parametric / calibrated / resampling)
- [ ] DGM factors listed with notation
- [ ] Factor values with justification
- [ ] Settings held constant and why
- [ ] Factor combination method (fully factorial / partial / etc.)
- [ ] Total number of conditions stated

## Estimands and Targets
- [ ] Primary estimand defined precisely
- [ ] Secondary estimands (if any)
- [ ] Distinction between estimand and target/output

## Methods
- [ ] All methods listed
- [ ] Software, package, function, version for each
- [ ] All tuning parameters specified (or defaults explicitly noted)
- [ ] Extracted quantity described for each method

## Performance and Uncertainty
- [ ] Performance measures with formulas
- [ ] Primary vs. secondary measures distinguished
- [ ] MCSE formula or package stated
- [ ] MCSE reporting plan (tables, plots)
- [ ] n_sim with justification (MCSE target calculation)
- [ ] Non-convergence handling rule
- [ ] Interpretation thresholds (optional)

## Other
- [ ] Software and package list (with versions)
- [ ] Computational environment
- [ ] Reproducibility plan (code sharing, OSF, seed strategy)
```

---

## R Implementation Notes

### Recommended workflow (purrr / furrr)

```r
# 1. Define parameter space
experiment_grid <- expand_grid(
  factor_a  = c(...),
  factor_b  = c(...),
  iteration = 1:n_iterations
)

# 2. Run simulation in parallel
plan(multisession)
set.seed(42)

results <- experiment_grid |>
  mutate(outcome = future_pmap_dbl(
    list(factor_a, factor_b),
    simulation_function,
    .progress = TRUE,
    .options  = furrr_options(seed = TRUE)
  ))

# 3. Cache results
write_rds(results, "simulation_results.rds")
```

### Useful packages

| Package | Purpose |
|---------|---------|
| `furrr` | Parallel `pmap` via `future` |
| `SimDesign` | Full simulation framework with convergence tracking |
| `rsimsum` | MCSE calculation (including jackknife) and forest plots |
| `simhelpers` | MCSE helpers; integrates with tidyverse |
| `groundhog` | Package version pinning for reproducibility |
