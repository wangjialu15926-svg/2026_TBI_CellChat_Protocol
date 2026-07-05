# 2026_TBI_CellChat_Protocol

A systematic workflow for CellChat-based neuroimmune cell-cell communication analysis in traumatic brain injury.

## Associated Publication
[Citation to be added upon publication]

## Data Availability
Public scRNA-seq data: GSE269748 (Jha et al., Neuron 2024)  
Download: https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE269748

## Requirements
- R 4.2.2
- Seurat 4.3.0
- CellChat 1.6.1
- harmony 0.1.0
- ggplot2
- patchwork
- ComplexHeatmap
- ggnewscale
- dplyr / tidyr / scales / tibble / circlize

## Usage
The complete analysis pipeline is provided in a single script:

**TBI_CellChat_Protocol_Complete.R**

The script is organized into 8 steps corresponding to the protocol:
- Step 1: Data loading, library selection, and cell type filtering
- Step 2: CellChat object construction
- Step 3: Cell group module definition and color scheme
- Step 4: Communication network visualization (circle plots, heatmaps, line plots)
- Step 5: Pathway-level differential analysis
- Step 6: Ligand-receptor pair analysis
- Step 7: Sender/Receiver frequency profiling
- Step 8: Core interaction bubble plot

## Notes
- Set your working directory and input file path before running
- The input Seurat object should contain level2 and level3 metadata columns
- All output figures are saved to subdirectories under Figures/
