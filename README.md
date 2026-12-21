# When Dependence Regimes Change: Evidence from Brexit

Code for the paper *When Dependence Regimes Change: How Much History Must Risk
Managers Discard? Evidence from Brexit*, by Blaise Beavogui and John Dodson
(University of Minnesota), submitted to the *Journal of Financial Econometrics*.

The paper fits Student-*t* copulas to GARCH-filtered daily returns before and
after the 2016 Brexit referendum, measured in a common numeraire (sterling),
and tests whether the dependence structure changed for four pairs:
GBP/EUR–FTSE 100, GBP/EUR–FTSE 250, FTSE 100–Euronext 100 and
FTSE 250–Next 150.

## Contents

| File | What it is |
|------|------------|
| `across_the_channel.qmd` | The full pipeline, Parts 0–5, as one Quarto notebook |
| `independence_check.R` | The independence tests for the FX pairs reported in Section 5.1 |
| `XUDLERS.csv` | Bank of England daily spot rate, euros per pound |
| `XUDLUSS.csv` | Bank of England daily spot rate, US dollars per pound (dollar-numeraire cell, Part 4) |

## Data

- **Exchange rates.** Bank of England Database, series XUDLERS and XUDLUSS,
  included here with attribution. Source:
  <https://www.bankofengland.co.uk/boeapps/database/>. The rates are not
  official rates (see the Bank's terms and conditions).
- **Equity indices.** FTSE 100 (`^FTSE`), FTSE 250 (`^FTMC`), Euronext 100
  (`^N100`) and Next 150 (`^N150`), daily adjusted closes from Yahoo Finance,
  30 December 2005 to 31 December 2025. These are **not** included, because
  Yahoo's terms restrict redistribution. Part 0 downloads them with
  `quantmod::getSymbols()`. The saved objects that contain them
  (`part*_output.rds`, knitr caches) are excluded by `.gitignore`.

## How to run

1. Put `across_the_channel.qmd`, `XUDLERS.csv` and `XUDLUSS.csv` in one folder.
2. Install the packages listed below.
3. Render the notebook: `quarto render across_the_channel.qmd`.
   Part 0 downloads the indices. Each Part saves `partK_output.rds`, which
   the next Part reads, so any Part can be re-run alone once the earlier
   outputs exist. The resampling chunks (Parts 3 and 4) are cached and take
   the longest on the first run.
4. Optionally, run `Rscript independence_check.R` after Part 2.

Fixed seeds are set wherever resampling is used. Yahoo occasionally revises
historical series, so a fresh download can differ slightly from the data used
in the paper.

## Software

The paper's results were produced with R 4.5.2 and Quarto 1.8.23, using
rugarch 1.5-4, fGarch 4052.93, copula 1.1-7, xts 0.14.1, quantmod 0.4.28 and
tidyverse 2.0.0. The notebook also uses patchwork, scales,
PerformanceAnalytics and knitr.

## Citation

If you use this code, please cite the paper (full reference to follow on
publication).

## Licence

Code: MIT (see `LICENSE`). The Bank of England series remain subject to the
Bank's terms.
