# Draw each pipeline's DAG into its _dag.md, for its post.
# Run from the gallery's root: Rscript scripts/build-dags.R [slug ...]
# The pipeline's packages must be installed, since its script is loaded.
args <- commandArgs(trailingOnly = TRUE)
dirs <- if (length(args)) file.path("pipelines", args) else dirname(Sys.glob("pipelines/*/_targets.R"))
for (dir in dirs) {
  dag <- tryCatch(
    withr::with_dir(dir, targets::tar_mermaid(targets_only = TRUE, outdated = FALSE, legend = FALSE, color = FALSE)),
    error = function(e) { message(dir, ": ", conditionMessage(e)); NULL }
  )
  if (is.null(dag)) next
  # Keep only nodes and edges: tar_mermaid()'s box and status classes clash
  # with the site's themes, light and dark.
  nodes <- gsub(":::[[:alnum:]_]+", "", grep("\\(\\[", dag, value = TRUE))
  writeLines(c("```{mermaid}", "graph LR", nodes, "```"), file.path(dir, "_dag.md"))
  message(dir, ": DAG written")
}
