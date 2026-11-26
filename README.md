# targets gallery

A Quarto website to browse {targets} pipelines like blog posts: one card per pipeline, with filters by category, search and sort; each post shows the write-up, the DAG, `_targets.R` and the functions.

```bash
Rscript scripts/build-dags.R   # draw each pipeline's DAG
quarto preview                 # browse it locally
```

To add a pipeline, see `submit.qmd`. Notes for Claude live in `CLAUDE.md`.
