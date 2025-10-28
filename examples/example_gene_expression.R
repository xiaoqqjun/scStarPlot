################################################################################
## Example Script: Gene Expression Visualization with scStarPlot (NEW in v0.2.0)
## This script demonstrates the new gene expression features
################################################################################

library(scStarPlot)
library(Seurat)
library(ggplot2)

# Load your Seurat object
# scedata <- readRDS("path/to/your/seurat_object.rds")

################################################################################
## Example 1: Basic Gene Expression Visualization
################################################################################

# Visualize a single gene with density overlay
p1 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "CD3D"  # Gene name instead of metadata column!
)

# The function automatically detects this is a gene and:
# - Uses gene expression for coloring
# - Adds density overlay
# - Creates beautiful visualization

print(p1)
save_density_dimplot(p1, "01_CD3D_expression_density.pdf", width = 10, height = 8)

################################################################################
## Example 2: Gene Expression Split by Condition
################################################################################

# Compare gene expression across different conditions
p2 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "CD8A",      # T cell marker gene
  split.by = "groups",    # Split by experimental groups
  ncol = 3
)

save_density_dimplot(p2, "02_CD8A_by_groups.pdf", width = 13, height = 4.5)

################################################################################
## Example 3: Multiple Marker Genes
################################################################################

# Visualize multiple marker genes
marker_genes <- c("CD3D", "CD8A", "CD4", "IL7R", "CCR7")

plots <- list()
for (gene in marker_genes) {
  plots[[gene]] <- plot_density_dimplot(
    seurat_object = scedata,
    group.by = gene,
    title = paste(gene, "Expression")
  )
  
  save_density_dimplot(
    plots[[gene]], 
    paste0("03_", gene, "_expression.pdf"),
    width = 10,
    height = 8
  )
}

################################################################################
## Example 4: Gene Expression with Custom Styling
################################################################################

# Customize the appearance for gene expression
p4 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "PECAM1",      # Endothelial marker
  density_alpha = 0.6,      # Adjust density transparency
  contour_alpha = 0.4,      # More visible contours
  color_palette = "magma",  # Different color scheme for density
  title = "PECAM1 Expression with Density"
)

save_density_dimplot(p4, "04_PECAM1_custom.pdf", width = 10, height = 8)

################################################################################
## Example 5: Compare Metadata vs Gene Expression
################################################################################

# Compare clustering (metadata) with marker expression (gene)
p5a <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "seurat_clusters",  # Metadata
  title = "Cell Clusters"
)

p5b <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "CD79A",             # B cell marker gene
  title = "CD79A Expression"
)

# Save both
save_density_dimplot(p5a, "05a_clusters.pdf", width = 10, height = 8)
save_density_dimplot(p5b, "05b_CD79A.pdf", width = 10, height = 8)

################################################################################
## Example 6: Cell Type Markers Across Conditions
################################################################################

# Visualize how marker expression differs across conditions
cell_type_markers <- list(
  "T cells" = c("CD3D", "CD3E"),
  "B cells" = c("CD79A", "MS4A1"),
  "Monocytes" = c("CD14", "FCGR3A"),
  "NK cells" = c("GNLY", "NKG7")
)

for (cell_type in names(cell_type_markers)) {
  for (marker in cell_type_markers[[cell_type]]) {
    p <- plot_density_dimplot(
      seurat_object = scedata,
      group.by = marker,
      split.by = "groups",
      ncol = 3,
      title = paste(cell_type, "-", marker)
    )
    
    filename <- paste0("06_", gsub(" ", "_", cell_type), "_", marker, ".pdf")
    save_density_dimplot(p, filename, width = 13, height = 4.5)
  }
}

################################################################################
## Example 7: Using Different Assays
################################################################################

# If you have multiple assays (e.g., RNA and SCT)
p7 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "CD3D",
  assay = "RNA",      # Specify assay
  slot = "data",      # Specify slot (data, counts, scale.data)
  title = "CD3D (RNA assay)"
)

save_density_dimplot(p7, "07_CD3D_RNA_assay.pdf", width = 10, height = 8)

################################################################################
## Example 8: High vs Low Expression Comparison
################################################################################

# Compare high vs low expression regions
p8 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "S100A8",      # Monocyte marker
  split.by = "treatment",    # Compare treatments
  ncol = 2,
  density_alpha = 0.7,
  bins = 150,                # Higher resolution
  title = "S100A8 Expression by Treatment"
)

save_density_dimplot(p8, "08_S100A8_treatment.pdf", width = 12, height = 6)

################################################################################
## Example 9: Batch Processing with Metadata Check
################################################################################

# Create visualizations for features, automatically handling genes vs metadata
features_to_plot <- c(
  "seurat_clusters",  # Metadata
  "cell_type",        # Metadata
  "CD3D",             # Gene
  "CD19",             # Gene
  "phase"             # Metadata
)

for (feature in features_to_plot) {
  tryCatch({
    p <- plot_density_dimplot(
      seurat_object = scedata,
      group.by = feature,
      title = paste("Visualization:", feature)
    )
    
    save_density_dimplot(
      p, 
      paste0("09_", feature, ".pdf"),
      width = 10,
      height = 8
    )
    
    message(paste("✓ Created plot for:", feature))
  }, error = function(e) {
    message(paste("✗ Could not plot:", feature, "-", e$message))
  })
}

################################################################################
## Example 10: Publication-Ready Gene Expression Figure
################################################################################

# Create a publication-ready figure
p10 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "PTPRC",         # CD45, pan-leukocyte marker
  split.by = "condition",
  ncol = 2,
  density_alpha = 0.5,
  contour_alpha = 0.3,
  color_palette = "viridis",
  title = ""                   # Remove title for publication
)

# Save at high resolution
save_density_dimplot(
  p10,
  "10_PTPRC_publication.pdf",
  width = 12,
  height = 6,
  dpi = 600
)

# Also save as TIFF for journals
save_density_dimplot(
  p10,
  "10_PTPRC_publication.tiff",
  width = 12,
  height = 6,
  dpi = 600
)

################################################################################
## Tips for Gene Expression Visualization
################################################################################

# 1. Gene names are case-sensitive! Use the exact name from your Seurat object
#    - Check with: rownames(scedata)
#    - Or use: grep("CD3", rownames(scedata), value = TRUE, ignore.case = TRUE)

# 2. If a feature is not found, the function will tell you whether to:
#    - Check metadata columns, or
#    - Check gene names in the assay

# 3. For large datasets, consider:
#    - Using normalized data (slot = "data")
#    - Increasing bins for smoother density (bins = 150)
#    - Adjusting point size (point_size = 0.5)

# 4. Gene expression coloring is automatic:
#    - Low expression: light grey/blue
#    - Medium expression: red
#    - High expression: yellow
#    - This follows standard Seurat FeaturePlot coloring

# 5. Combine with metadata split:
#    - group.by = gene name → colors by expression
#    - split.by = metadata → facets by condition
#    - This is very powerful for comparing expression across conditions!

print("All gene expression examples completed!")
print("Check your working directory for output files.")
print("")
print("Key features in v0.2.0:")
print("✓ Automatic detection of genes vs metadata")
print("✓ Gene expression coloring")
print("✓ Seamless integration with split.by")
print("✓ Support for multiple assays and slots")
