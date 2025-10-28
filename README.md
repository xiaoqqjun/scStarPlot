# scStarPlot <img src="man/figures/logo.png" align="right" height="139" />

<!-- badges: start -->
[![R-CMD-check](https://github.com/xiaoqqjun/scStarPlot/workflows/R-CMD-check/badge.svg)](https://github.com/xiaoqqjun/scStarPlot/actions)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub release](https://img.shields.io/github/v/release/xiaoqqjun/scStarPlot)](https://github.com/xiaoqqjun/scStarPlot/releases)
<!-- badges: end -->

## Overview

**scStarPlot** creates beautiful "starry sky" density visualizations for single-cell RNA-seq data by overlaying 2D density estimation on dimensionality reduction plots (UMAP/tSNE). This package helps reveal cell distribution patterns and cluster density in an aesthetically pleasing and informative way.

## ✨ What's New in v0.2.0

🎉 **Gene Expression Support!** You can now use gene names directly in the `group.by` parameter:

```r
# Visualize gene expression with density overlay
plot_density_dimplot(scedata, group.by = "CD3D")  # Gene name!

# Compare gene expression across conditions
plot_density_dimplot(scedata, group.by = "CD8A", split.by = "treatment")
```

The function automatically detects whether you're providing a metadata column or gene name!

## Features

✨ **Beautiful Visualizations**: Combines scatter plots with density heatmaps for a "starry sky" effect

📊 **Flexible Customization**: Full control over colors, transparency, contours, and themes

🔬 **Seurat Integration**: Seamlessly works with Seurat objects

📐 **Multi-panel Support**: Easy faceting by experimental conditions or sample groups

🎨 **Multiple Color Palettes**: Supports all viridis color schemes

## Installation

You can install the development version from GitHub:

```r
# Install devtools if you haven't already
install.packages("devtools")

# Install scStarPlot
devtools::install_github("xiaoqqjun/scStarPlot")
```

## Quick Start

```r
library(scStarPlot)
library(Seurat)

# Basic usage
p <- plot_density_dimplot(
  seurat_object = your_seurat_obj,
  group.by = "seurat_clusters"
)

# Save the plot
save_density_dimplot(p, "output.pdf")
```

## Examples

### Basic Plot

```r
# Simple density overlay on UMAP
p1 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "cell_type",
  title = "Cell Type Distribution"
)
```

### Gene Expression Visualization (NEW in v0.2.0!)

```r
# Visualize gene expression with density
p_gene <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "CD3D",  # Gene name - automatically detected!
  title = "CD3D Expression"
)

# Compare gene expression across conditions
p_gene_split <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "CD8A",
  split.by = "treatment",
  ncol = 2
)
```

### Split by Condition

```r
# Compare across experimental conditions
p2 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "cell_clusters",
  split.by = "treatment",
  ncol = 3,
  title = "Clusters Across Treatments"
)
```

### Custom Styling

```r
# Adjust colors and transparency
p3 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "clusters",
  density_alpha = 0.7,        # More opaque density
  contour_alpha = 0.5,        # More visible contours
  color_palette = "magma",    # Different color scheme
  title = "High Contrast Visualization"
)
```

### Use with tSNE

```r
# Works with any dimensionality reduction
p4 <- plot_density_dimplot(
  seurat_object = scedata,
  reduction = "tsne",
  group.by = "seurat_clusters"
)
```

## Function Parameters

### Main Function: `plot_density_dimplot()`

| Parameter | Description | Default |
|-----------|-------------|---------|
| `seurat_object` | Seurat object with dimensionality reduction | Required |
| `reduction` | Name of reduction to use | "umap" |
| `group.by` | Metadata column OR gene name for grouping | Required |
| `split.by` | Metadata column for faceting | NULL |
| `ncol` | Number of columns for facets | 3 |
| `density_alpha` | Transparency of density fill (0-1) | 0.5 |
| `contour_alpha` | Transparency of contour lines (0-1) | 0.3 |
| `contour_size` | Width of contour lines | 0.3 |
| `color_palette` | Viridis palette name | "viridis" |
| `point_size` | Size of scatter points | NULL |
| `title` | Plot title | "Cell Clusters with Density Distribution" |
| `show_axis_text` | Show axis labels | FALSE |
| `show_grid` | Show grid lines | FALSE |
| `bins` | Number of bins for density | 100 |
| `assay` | Assay to use for gene expression | NULL (default) |
| `slot` | Slot to use for gene expression | "data" |

**NEW in v0.2.0**: `group.by` now accepts gene names! The function automatically detects whether you're providing a metadata column or gene name.

### Save Function: `save_density_dimplot()`

| Parameter | Description | Default |
|-----------|-------------|---------|
| `plot` | ggplot object to save | Required |
| `filename` | Output file path | Required |
| `width` | Plot width (inches) | 13 |
| `height` | Plot height (inches) | 4.5 |
| `dpi` | Resolution for raster formats | 300 |

## Color Palettes

Available color palettes (from viridis package):

- `"viridis"` - Default, good for general use
- `"magma"` - Warm colors, high contrast
- `"plasma"` - Bright, vibrant colors
- `"inferno"` - Fire-like colors
- `"cividis"` - Colorblind-friendly

```r
# Try different palettes
plot_density_dimplot(scedata, group.by = "clusters", color_palette = "magma")
plot_density_dimplot(scedata, group.by = "clusters", color_palette = "plasma")
```

## Tips for Best Results

1. **Adjust transparency**: Lower `density_alpha` (0.3-0.5) for clearer cell clusters
2. **Increase bins**: Use `bins = 150` for smoother density maps with large datasets
3. **Custom dimensions**: Adjust `width` and `height` based on number of panels
4. **High-res exports**: Set `dpi = 600` for publication-quality figures

## Use Cases

- **Exploratory Analysis**: Visualize overall cell distribution patterns
- **Quality Control**: Identify dense regions and potential artifacts
- **Comparative Studies**: Compare density patterns across conditions
- **Publication Figures**: Create publication-ready, aesthetically pleasing plots
- **Presentations**: Eye-catching visualizations for talks and posters

## Comparison with Standard Plots

| Feature | Standard DimPlot | scStarPlot |
|---------|------------------|------------|
| Cell density information | ❌ | ✅ |
| Distribution patterns | Limited | ✅ |
| Aesthetic appeal | Basic | ✅ |
| Cluster boundaries | Sharp | ✅ Smooth |
| Overlap visualization | Difficult | ✅ Clear |

## Requirements

- R >= 4.0.0
- Seurat >= 4.0.0
- ggplot2 >= 3.4.0
- dplyr >= 1.0.0
- viridis >= 0.6.0

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Citation

If you use scStarPlot in your research, please cite:

```
@software{scStarPlot,
  author = {xiaoqqjun},
  title = {scStarPlot: Star Density Plots for Single-Cell Data},
  year = {2025},
  url = {https://github.com/xiaoqqjun/scStarPlot}
}
```

## License

MIT License - see [LICENSE](LICENSE) file for details

## Contact

- **Author**: xiaoqqjun
- **Email**: xiaoqqjun@sina.com
- **Issues**: [GitHub Issues](https://github.com/xiaoqqjun/scStarPlot/issues)

## Acknowledgments

Built with love for the single-cell community! 🧬✨

---

**Keywords**: single-cell, RNA-seq, visualization, density plot, UMAP, tSNE, Seurat, R package
