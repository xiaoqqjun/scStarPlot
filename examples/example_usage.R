################################################################################
## Example Script: Using scStarPlot Package
## This script demonstrates how to use scStarPlot for creating density plots
################################################################################

# Install and load required packages
# devtools::install_github("xiaoqqjun/scStarPlot")

library(scStarPlot)
library(Seurat)
library(ggplot2)

# If you have your own Seurat object, load it here
# scedata <- readRDS("path/to/your/seurat_object.rds")

################################################################################
## Example 1: Basic Usage
################################################################################

# Create a simple density plot
p1 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "mono_cell_clusters"
)

# View the plot
print(p1)

# Save the plot
save_density_dimplot(
  plot = p1,
  filename = "01_basic_density_plot.pdf",
  width = 10,
  height = 8
)

################################################################################
## Example 2: Split by Experimental Groups (Original Use Case)
################################################################################

# This recreates your original visualization
p2 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "mono_cell_clusters",
  split.by = "groups",
  ncol = 3,
  title = "Cell Clusters with Density Distribution"
)

# Save with original dimensions
save_density_dimplot(
  plot = p2,
  filename = "02_clusters_with_density_filled.pdf",
  width = 13,
  height = 4.5
)

################################################################################
## Example 3: Customized Appearance
################################################################################

# High contrast visualization with magma palette
p3 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "mono_cell_clusters",
  split.by = "groups",
  ncol = 3,
  density_alpha = 0.7,        # More opaque density
  contour_alpha = 0.5,        # More visible contours
  contour_size = 0.4,         # Thicker contour lines
  color_palette = "magma",    # Different color scheme
  title = "High Contrast Density Visualization"
)

save_density_dimplot(p3, "03_high_contrast.pdf", width = 13, height = 4.5)

################################################################################
## Example 4: Subtle Density Overlay
################################################################################

# For when you want to emphasize clusters more than density
p4 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "mono_cell_clusters",
  split.by = "groups",
  ncol = 3,
  density_alpha = 0.3,        # Very transparent density
  contour_alpha = 0.2,        # Subtle contours
  contour_size = 0.2,         # Thin lines
  color_palette = "viridis",
  title = "Subtle Density Overlay"
)

save_density_dimplot(p4, "04_subtle_density.pdf", width = 13, height = 4.5)

################################################################################
## Example 5: Different Color Palettes Comparison
################################################################################

# Create plots with different palettes
palettes <- c("viridis", "magma", "plasma", "inferno", "cividis")

for (pal in palettes) {
  p <- plot_density_dimplot(
    seurat_object = scedata,
    group.by = "mono_cell_clusters",
    color_palette = pal,
    title = paste("Palette:", pal)
  )
  
  save_density_dimplot(
    p, 
    filename = paste0("05_palette_", pal, ".pdf"),
    width = 10,
    height = 8
  )
}

################################################################################
## Example 6: High Resolution for Publication
################################################################################

# Create publication-quality figure
p6 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "mono_cell_clusters",
  split.by = "groups",
  ncol = 3,
  density_alpha = 0.5,
  color_palette = "viridis",
  title = ""  # No title for clean look
)

# Save at high resolution
save_density_dimplot(
  plot = p6,
  filename = "06_publication_figure.pdf",
  width = 13,
  height = 4.5,
  dpi = 600
)

# Also save as TIFF for journals
save_density_dimplot(
  plot = p6,
  filename = "06_publication_figure.tiff",
  width = 13,
  height = 4.5,
  dpi = 600
)

################################################################################
## Example 7: Single Panel, No Split
################################################################################

# When you don't need to split by groups
p7 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "mono_cell_clusters",
  title = "All Samples Combined"
)

save_density_dimplot(p7, "07_combined_samples.pdf", width = 10, height = 8)

################################################################################
## Example 8: Using with tSNE (if available)
################################################################################

# If your object has tSNE coordinates
if ("tsne" %in% names(scedata@reductions)) {
  p8 <- plot_density_dimplot(
    seurat_object = scedata,
    reduction = "tsne",
    group.by = "mono_cell_clusters",
    split.by = "groups",
    ncol = 3
  )
  
  save_density_dimplot(p8, "08_tsne_density.pdf", width = 13, height = 4.5)
}

################################################################################
## Example 9: Adjusting Density Resolution
################################################################################

# Smoother density map with more bins
p9 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "mono_cell_clusters",
  split.by = "groups",
  ncol = 3,
  bins = 150,  # Higher resolution (default is 100)
  title = "High Resolution Density"
)

save_density_dimplot(p9, "09_high_res_density.pdf", width = 13, height = 4.5)

################################################################################
## Example 10: Batch Processing Multiple Metadata Columns
################################################################################

# Create plots for multiple grouping variables
grouping_vars <- c("mono_cell_clusters", "cell_type", "phase")

for (var in grouping_vars) {
  if (var %in% colnames(scedata@meta.data)) {
    p <- plot_density_dimplot(
      seurat_object = scedata,
      group.by = var,
      split.by = "groups",
      ncol = 3,
      title = paste("Grouped by:", var)
    )
    
    save_density_dimplot(
      p,
      filename = paste0("10_grouped_by_", var, ".pdf"),
      width = 13,
      height = 4.5
    )
  }
}

################################################################################
## Tips and Best Practices
################################################################################

# 1. For large datasets (>100k cells), consider:
#    - Using smaller point_size
#    - Increasing bins for smoother appearance
#    - Adjusting density_alpha to prevent over-plotting

# 2. For publication figures:
#    - Use dpi = 600 or higher
#    - Choose color palettes appropriate for your journal
#    - Consider colorblind-friendly "cividis" palette

# 3. For presentations:
#    - Use high contrast settings (higher alpha values)
#    - Magma or plasma palettes often work well
#    - Larger fonts and clearer legends

# 4. File format recommendations:
#    - PDF: Best for vector graphics, scalable
#    - TIFF: Often required by journals
#    - PNG: Good for web display and presentations

print("All examples completed successfully!")
print("Check your working directory for output files.")
