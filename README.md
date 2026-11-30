# CellChat protocol for the mouse brain after traumatic injury

This release packages the 22 R notebooks exported from the server on **2026-11-26**. It covers the nine male mouse brain libraries from GEO series [GSE269748](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE269748) and the manuscript's myeloid–neurovascular/glial communication workflow. The published display is based on D0, D1, D7, and M6.

## Notebook entry point

Open the notebooks under `notebooks/` with an R (IRkernel) kernel. Start Jupyter in this repository root or set `CELLCHAT_ROOT` to the repository root if launching elsewhere. Use a fresh kernel for each notebook, and run its code cells in order. For stepwise debugging, keep each notebook's configuration cell and subsequent cells in the same R kernel.

## Software

The manuscript runs used **R 4.2.2**, **Seurat 4.3.0**, **CellChat 1.6.1**, **DoubletFinder 2.0.3**, and **harmony 0.1.0**. The recorded plotting and data packages included ggplot2 3.5.1, patchwork 1.2.0, dplyr 1.1.4, tidyr 1.3.1, and future 1.33.2. SeuratObject, Matrix, scales and the dependencies of CellChat are also used. Use an R 4.2.x-compatible package environment and install the archived [CellChat v1 repository](https://github.com/sqjin/CellChat) in the version reported above. For the full original QC build, use Seurat 4 as the stage checks its major version. The relevant scripts record installed versions in their output. The publication plots use the graphics device's sans-serif family.

## Inputs and paths

Run from this repository root. Paths can be set using environment variables before starting R or Jupyter. Relative overrides resolve from the repository root. On Windows, use a UTF-8 R locale for repository paths containing non-ASCII characters.

| Variable | Default / purpose |
|---|---|
| `CELLCHAT_10X_DIR` | `data/10x`. Place each 10x feature matrix in its own library subdirectory using the names in [public_libraries.tsv](config/public_libraries.tsv). Matrix Market inputs use the usual `matrix.mtx`, `barcodes.tsv` and `features.tsv` (or `genes.tsv`), with gzip supported by the source workflow. |
| `CELLCHAT_ANNOTATION_DIR` | `work/annotation`. Stage 0 QC and intermediate Seurat/annotation outputs. |
| `CELLCHAT_LEGACY_RDS` | `data/reference/legacy_annotated.rds`. Historical Seurat object for stages 2A and 3B, with legacy `level2` and `level3` labels and the documented library and brain metadata. The public count matrices alone do not provide this historical annotation. |
| `CELLCHAT_INPUT_RDS` | `<annotation_dir>/Level3_final_naming_min30/seuobj_protocol_9libs_level3_clean.rds`. Stage 3C writes this file. For the manuscript run, point to the original clean `…_20261115_101810.rds` used by CellChat, or use your clean object with equivalent metadata. |
| `CELLCHAT_RESULTS_DIR` | `work/cellchat/CellChat_level3_main_article_aligned_20261115`. Shared directory for stages 4–12 and cross-module supplement plots. Point to the original result directory to reuse existing inference. Keep the original result folder name and the associated index, objects, config, review and tables together. Use the same clean inference RDS. |
| `CELLCHAT_ANNOTATION_RUN` | Required for S3. Set to a completed S2 run containing `Tables/*_level3_DotPlot_data.csv`. |
| `CELLCHAT_PREVIOUS_MARKERS_RUN` | Optional. Reuse an earlier S2 run's marker tests only when its recorded paths and input MD5 values match the current inputs. Leave unset to use the standard discovery-table or final-label marker workflow in S2. |
| `CELLCHAT_RUN_CLUSTER13_REFERENCE` | Optional. Set to `TRUE` to run stage 0's historical cluster-13 comparison using the legacy RDS. |
| `CELLCHAT_ROBUSTNESS_INFERENCE` | Defaults to `TRUE` when stage 12 is explicitly run. Set to `FALSE` to request summaries from existing matching robustness scenario checkpoints, or run S10–S11 directly from the complete saved edge tables. |

The clean Seurat object used for inference must contain `RNA` expression and metadata `Lib`, `Day`, `Group`, `level2`, `level3` and `communication_module`. S2 additionally requires the saved UMAP and the stage 4 module map. The downloadable matrix files, historical RDS, analyzed Seurat objects, and manuscript output are stored outside this source repository. For an existing analysis use the exact original inference input and keep the signed files intact. Some historical caches use original absolute paths as part of their signatures. If a copied cache fails a signature check, use the original path or regenerate that stage in a fresh directory.

Example for an existing server analysis in a POSIX shell, using placeholders for your paths.

```bash
export CELLCHAT_INPUT_RDS="/path/to/original_clean_level3.rds"
export CELLCHAT_RESULTS_DIR="/path/to/existing/CellChat_level3_main_article_aligned_20261115"
```

## Stage order and manuscript figures

Use [stage_manifest.tsv](config/stage_manifest.tsv) for the exact filename, source notebook, and source MD5 for each stage. Stage identifiers below are release identifiers. The similarly numbered notebooks in different folders have separate roles.

| Stage | What it produces | Manuscript purpose |
|---|---|---|
| 0 → 1 → 2A → 3 → 3C | QC, integrated Seurat object, Level 2 annotation, subclustering, and final Level 3 analysis object | Input for the workflow in Figure 1. Follow the source annotation sequence for this dataset. |
| 2, 3B, numeric | Alternative lineage review, targeted legacy mapping review, and ordering diagnostics | Review and provenance. Run 3B after stage 3 if the legacy comparison is needed. |
| S1 | Three-stage, nine-library QC figure and summaries from stage 0 audit CSVs | Supplementary Figure 1 |
| 4 | Per-time-point CellChat inference, significant directed L–R tables, saved objects and audit index | Input to all main communication analyses |
| 5 | Cross-module network, directional count and weight heatmaps, temporal totals and per-subtype plots | Figures 2–3 and Supplementary Figures 4–9 |
| 6 → 7 | All detected pathway dynamics, then one representative L–R per pathway | Figures 4–5 |
| 8 → 9 | Sender and receiver counts, fixed five-subtype specification, eight-L–R illustrative bubble plot | Figures 6–7 |
| 10 → 11 | Complete supplementary communication CSVs and publication export audit | Supplementary tables and `Publication_exports/` |
| S2 → S3 | Final annotations and Level 2 markers, then compact Level 3 DotPlots | Supplementary Figures 2–3. S2 depends on stage 4. Set `CELLCHAT_ANNOTATION_RUN` before S3. |
| 12 → S10-S11 | Save or reuse threshold and library scenario results, then reaggregate and plot the manuscript scope | Supplementary Figures 10–11 |
| cpec-scope | Compare scopes with and without CPEC from saved robustness edge tables | Optional sensitivity analysis |

For a complete main communication run with an annotated object, start at **4 → 5 → 6 → 7 → 8 → 9 → 10 → 11**. To reproduce figures from existing inference, start at stage **5**. For Supplementary Figures 10–11, finish the main audit and use the **S10-S11** stage with the full saved 25-scenario `Robustness/` tables and the revised stage 8 display specification. Stage 12 is needed only when those original scenarios must be generated or summarized. Figure 1 is the separately assembled workflow diagram.

## Analysis details that affect reproduction

- Stage 4 first selects subtypes with at least 50 cells per time point. The native CellChat filter retains communication for subtypes with more than 50 cells. The final directed L–R count and weight summaries use `p < 0.05`.
- CPEC remains in the inference input. The main cross-module display excludes CPEC. The all-brain denominator in S2 and the coverage denominator in S10A include CPEC.
- Figure 7 uses the fixed set of Microglia1, Microglia3, DC, homeostatic_Astro and homeostatic_endo. The eight displayed L–R pairs are fixed for illustration. The code plots every matching significant directed record and checks the manuscript dataset's 67 bubbles and 11 directed subtype combinations.
- Level 2 mapping, final NVU naming, and figure-level expected counts are specific to the manuscript's dataset. A different dataset requires new annotation decisions and figure checks.
- The release keeps the 2026-11-26 S2 layout and the numeric-order network revision. Server paths were replaced by shared configuration. The clean stage 3C RDS has a stable configurable filename. Notebook outputs were cleared before packaging. The Notebook and Rscript editions use the same R analysis cells.

## Local notes

中文使用说明见 [运行说明](运行说明.md)。配置路径后，可从清洗好的 RDS 或现有 CellChat 结果继续。完整历史映射需要旧版注释对象。GEO 文库编号与原始脚本要求的目录名见 `config/public_libraries.tsv`。
