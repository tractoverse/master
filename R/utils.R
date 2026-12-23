# ---- error helper -----------------------------------------------------------
#
# cli is an optional (Suggests) dependency: when installed we use
# cli::cli_abort() for styled, interpolated errors; otherwise we fall back to
# base stop() with the same message in plain text. The cli markup ({.arg x},
# {expression} glue) therefore only ever appears in the cli branch.

# Convert a cli inline text to plain text: {.arg x} -> 'x', otherwise drop
# inline field marks but keep the glue braces so the message stays readable
# (only reached when no explicit plain-text message is given and cli is absent).
.plain_message <- function(message) {
  out <- gsub("\\{\\.arg ([^}]+)\\}", "\\1", message, perl = TRUE)
  out <- gsub("\\{([.a-zA-Z][a-zA-Z0-9_.]*)\\}", "\\1", out, perl = TRUE)
  out
}

.abort <- function(message, base = NULL, ..., call = NULL, .envir = parent.frame()) {
  if (requireNamespace("cli", quietly = TRUE)) {
    cli::cli_abort(message, ..., call = call, .envir = .envir)
  } else {
    msg <- if (!is.null(base)) base else .plain_message(message)
    stop(msg, call. = FALSE)
  }
}

# Small seam over requireNamespace() so the optional-dependency guards can be
# tested with mockthat (which cannot mock base-package functions directly).
is_pkg_available <- function(package) {
  requireNamespace(package, quietly = TRUE)
}
