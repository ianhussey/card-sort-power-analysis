# Card sort sample size: simulation studies

Simulation studies of how many participants a card sort needs, and a critique of the
resampling approach used in past recommendations.

## Structure

Organised following [psychdsish](https://github.com/ianhussey/psychdsish).

```
code/                     Quarto reports (.qmd + rendered .html) and R scripts
  simulation_card_sort.qmd              original Dirichlet DGP simulation
  simulation_resampling_confounds.qmd   biases in the resampling approach (Dirichlet DGP)
  simulation_latent_space_dgp.qmd       latent-space DGP, calibrated to raw closed-sort data
  simulation_resampling_demo.qmd        demo: resampling recommends N even for random sorts
  R/                                    DGP functions and simulation runners
data/
  raw/food_open_sort/     open card sort of 44 food products (Fletcher et al., 2025; CC BY 4.0)
  outputs/results/        cached simulation results (.rds)
methods/                  ADEMP reference, simulation template, Siepe et al. (2026)
preregistration/          ADEMP preregistration template
reports/                  literature review, reference list, manuscript outline (manuscript.qmd)
```

## Reproducing

Render each report from inside `code/` (e.g. `quarto render code/simulation_latent_space_dgp.qmd`).
Reports read cached results from `data/outputs/results/` and rerun the simulations only
if a cached file is missing; delete a file to force a rerun. The R scripts in `code/R/`
can also be run directly from the `code/` folder, e.g. `Rscript R/run_sweep_sims.R`.

The closed-sort calibration data (Dougalis & Katsanos, 2025) has no licence, so
`code/R/calibrate_latent_dgp.R` downloads it at run time instead of storing it here.
