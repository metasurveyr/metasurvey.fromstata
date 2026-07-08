# Migrado de metasurvey-legacy/R/meta.R (helper metasurvey_msg)
# Ver RFC-MODULARIZACION.md · paquete metasurvey.fromstata
# Origen: https://github.com/metasurveyr/metasurvey-legacy

#' Emit an informational message, respecting the verbosity option
#'
#' Internal helper that mirrors the behaviour of the core package: messages are
#' suppressed when `options(metasurvey.verbose = FALSE)` is set.
#'
#' @param ... Arguments passed to [message()].
#' @return Invisibly `NULL`; called for its side effect.
#' @noRd
metasurvey_msg <- function(...) {
  if (isTRUE(getOption("metasurvey.verbose", TRUE))) {
    message(...)
  }
}
