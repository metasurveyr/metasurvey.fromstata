# Migración: metasurvey.fromstata

Este paquete se extrajo del monolito `metasurvey` (renombrado a
[`metasurvey-legacy`](https://github.com/metasurveyr/metasurvey-legacy)) como parte de
la modularización sugerida por la revisión de rOpenSci. Ver `RFC-MODULARIZACION.md` en
el repo legacy.

Responsabilidad: transpilar `.do` de STATA a recipes de metasurvey. **Cero acoplamiento
cruzado** salvo la clase `Recipe` del core.

## Origen → destino

| Archivo aquí | Origen en `metasurvey-legacy` |
|---|---|
| `R/transpile.R` | `R/transpile.R` |
| `R/stata_parser.R` | `R/stata_parser.R` |
| `R/stata_mappings.R` | `R/stata_mappings.R` |
| `R/utils.R` (`metasurvey_msg`) | `R/meta.R` (helper copiada, no acopla internal del core) |
| `tests/testthat/test-transpile.R` | `tests/testthat/test-transpile.R` |
| `tests/testthat/test-stata-parser.R` | `tests/testthat/test-stata-parser.R` |
| `tests/testthat/helper-survey.R` | `tests/testthat/helper-survey.R` (solo `make_test_survey`) |
| `inst/do-files-ech/` | `inst/do-files-ech/` |
| `inst/stata-test-cases/` | `inst/stata-test-cases/` |
| `inst/scripts/transpile_iecon_all.R` | `inst/scripts/transpile_iecon_all.R` |

## Cambios aplicados en la migración

- Header de procedencia en cada archivo R y de test.
- Referencias al core qualificadas: `Recipe`, `RecipeUser`, `RecipeCertification` →
  `metasurvey.core::...` en `R/transpile.R`.
- `metasurvey_msg()` copiada como helper local (`R/utils.R`) en vez de depender de un
  internal no exportado del core.
- Tests: `package = "metasurvey"` → `"metasurvey.fromstata"`; `metasurvey:::` →
  `metasurvey.fromstata:::`; llamadas de integración (`Recipe$new`, `set_data`,
  `add_recipe`, `bake_recipes`) qualificadas a `metasurvey.core::`.
- `helper-survey.R` reducido a `make_test_survey()` (única función usada), qualificada
  al core.

## Dependencia

`metasurvey.core` vía `Imports` + `Remotes: metasurveyr/metasurvey.core` (hasta que el
core esté en CRAN).
