# scStarPlot 0.2.0

## New Features

* **Gene Expression Support**: `plot_density_dimplot()` now supports gene names in the `group.by` parameter
  - Automatically detects whether `group.by` is a metadata column or gene name
  - Cells are colored by gene expression levels when a gene is provided
  - Works seamlessly with `split.by` for condition comparisons
  - Added `assay` and `slot` parameters for flexible data access
* Enhanced error messages to guide users when features are not found
* Improved documentation with gene expression examples

## Bug Fixes

* None in this release

## Documentation

* Updated all examples to include gene expression usage
* Added new vignette sections for gene-based visualization
* Updated README with gene expression examples

---

# scStarPlot 0.1.0 (Initial Release)

## New Features

* Initial release of scStarPlot package
* `plot_density_dimplot()`: Main function for creating density overlay plots
  - Support for UMAP and tSNE visualizations
  - Customizable density and contour parameters
  - Multiple viridis color palette options
  - Faceting support via `split.by` parameter
  - Full theme customization
* `save_density_dimplot()`: Convenience function for saving plots
  - Support for multiple file formats (PDF, PNG, TIFF, JPG)
  - Customizable dimensions and resolution

## Documentation

* Comprehensive README with examples
* Detailed function documentation with roxygen2
* Introductory vignette with use cases
* Example scripts for common scenarios

## Dependencies

* Compatible with Seurat >= 4.0.0
* Requires R >= 4.0.0
* Uses modern ggplot2 features

---

# Future Plans (Roadmap)

## Version 0.3.0 (Planned)

* Add support for 3D density visualization
* Include pre-computed density options for large datasets
* Add animation support for time-series data
* Implement interactive plotly version

## Version 0.4.0 (Planned)

* Add more customization options for contour styling
* Include additional color palette support
* Add batch processing utilities
* Implement density comparison statistics
