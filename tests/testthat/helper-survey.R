# Migrado de metasurvey-legacy/tests/testthat/helper-survey.R (subconjunto)
# Ver RFC-MODULARIZACION.md · paquete metasurvey.fromstata
# Only make_test_survey() is needed here: transpiler integration tests build a
# small Survey, apply a transpiled recipe, and assert on the baked data.

make_test_survey <- function(n = 10) {
  set.seed(42)
  df <- data.table::data.table(
    id = seq_len(n),
    x = seq_len(n),
    y = seq_len(n) * 2,
    age = sample(18:65, n, replace = TRUE),
    income = round(runif(n, 1000, 5000), 2),
    region = sample(1:4, n, replace = TRUE),
    status = sample(1:3, n, replace = TRUE),
    group = sample(1:3, n, replace = TRUE),
    w = round(runif(n, 0.5, 2), 4)
  )
  metasurvey.core::Survey$new(
    data = df,
    edition = "2023",
    type = "ech",
    psu = NULL,
    engine = "data.table",
    weight = metasurvey.core::add_weight(annual = "w")
  )
}
