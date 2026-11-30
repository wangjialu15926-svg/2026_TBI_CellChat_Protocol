# External paths are absolute after resolution. Relative overrides are repo-relative.
protocol_root <- getOption("cellchat.protocol.root")
protocol_path <- function(variable, default = "") {
  value <- Sys.getenv(variable, unset = default)
  if (!nzchar(value)) return("")
  value <- path.expand(value)
  if (!grepl("^(?:/|[A-Za-z]:[/\\\\]|\\\\\\\\)", value, perl = TRUE)) {
    value <- file.path(protocol_root, value)
  }
  normalizePath(value, winslash = "/", mustWork = FALSE)
}
protocol_required_path <- function(variable) {
  value <- protocol_path(variable)
  if (!nzchar(value) || !file.exists(value)) {
    stop("Set ", variable, " to an existing input path. See README.md.")
  }
  value
}
protocol_paths <- list(
  annotation = protocol_path("CELLCHAT_ANNOTATION_DIR", "work/annotation"),
  cellchat = protocol_path("CELLCHAT_RESULTS_DIR", "work/cellchat/CellChat_level3_main_article_aligned_20261115"),
  raw_10x = protocol_path("CELLCHAT_10X_DIR", "data/10x"),
  legacy_rds = protocol_path("CELLCHAT_LEGACY_RDS", "data/reference/legacy_annotated.rds")
)
protocol_paths$input_rds <- protocol_path("CELLCHAT_INPUT_RDS",
  file.path(protocol_paths$annotation, "Level3_final_naming_min30",
            "seuobj_protocol_9libs_level3_clean.rds"))
