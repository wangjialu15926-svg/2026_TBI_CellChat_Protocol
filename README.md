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
Scripts are organized by step number:
- Step1_data_loading_filtering.R
- Step2_cellchat_construction.R
- Step3_cell_group_definition.R
- Step4_network_visualization.R
- Step5_pathway_analysis.R
- Step6_LR_pair_analysis.R
- Step7_SR_frequency.R
- Step8_bubble_plot.R
