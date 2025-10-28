#' Plot Cell Clusters with Density Distribution (Star Density Plot)
#'
#' @description
#' Creates a combined visualization of cell clusters and their density distribution
#' on UMAP/tSNE coordinates, producing a "starry sky" effect with density overlays.
#' Supports both metadata columns and gene expression for grouping.
#'
#' @param seurat_object A Seurat object containing dimensionality reduction coordinates
#' @param reduction Name of the dimensionality reduction to use (default: "umap")
#' @param group.by Column name in metadata OR gene name for cell grouping/clustering.
#'   If a gene name is provided, cells will be colored by expression level.
#' @param split.by Optional column name in metadata for faceting the plot
#' @param ncol Number of columns for faceting (default: 3)
#' @param density_alpha Transparency level for density fill (default: 0.5, range: 0-1)
#' @param contour_alpha Transparency level for contour lines (default: 0.3, range: 0-1)
#' @param contour_size Line width for density contours (default: 0.3)
#' @param color_palette Color palette for density ("viridis", "magma", "plasma", "inferno", "cividis")
#' @param point_size Size of scatter points (default: NULL, uses ggplot2 default)
#' @param title Plot title (default: "Cell Clusters with Density Distribution")
#' @param theme_style ggplot2 theme to use (default: theme_bw())
#' @param show_axis_text Whether to show axis text (default: FALSE)
#' @param show_grid Whether to show grid lines (default: FALSE)
#' @param bins Number of bins for density calculation (default: 100)
#' @param assay Assay to use for gene expression (default: NULL, uses default assay)
#' @param slot Slot to use for gene expression (default: "data")
#'
#' @return A ggplot2 object
#'
#' @import ggplot2
#' @import dplyr
#' @importFrom Seurat DimPlot Embeddings FetchData DefaultAssay
#' @importFrom rlang .data
#' @importFrom viridis scale_fill_viridis
#'
#' @export
#'
#' @examples
#' \dontrun{
#' # Basic usage with metadata
#' p <- plot_density_dimplot(
#'   seurat_object = scedata,
#'   group.by = "seurat_clusters"
#' )
#'
#' # Using gene expression
#' p <- plot_density_dimplot(
#'   seurat_object = scedata,
#'   group.by = "CD3D"  # Gene name
#' )
#'
#' # With split by condition
#' p <- plot_density_dimplot(
#'   seurat_object = scedata,
#'   group.by = "cell_type",
#'   split.by = "treatment",
#'   ncol = 2
#' )
#'
#' # Gene expression split by condition
#' p <- plot_density_dimplot(
#'   seurat_object = scedata,
#'   group.by = "CD8A",
#'   split.by = "treatment",
#'   ncol = 2
#' )
#'
#' # Customize appearance
#' p <- plot_density_dimplot(
#'   seurat_object = scedata,
#'   group.by = "clusters",
#'   density_alpha = 0.7,
#'   color_palette = "magma",
#'   title = "My Custom Title"
#' )
#' }
plot_density_dimplot <- function(seurat_object,
                                 reduction = "umap",
                                 group.by,
                                 split.by = NULL,
                                 ncol = 3,
                                 density_alpha = 0.5,
                                 contour_alpha = 0.3,
                                 contour_size = 0.3,
                                 color_palette = "viridis",
                                 point_size = NULL,
                                 title = "Cell Clusters with Density Distribution",
                                 theme_style = ggplot2::theme_bw(),
                                 show_axis_text = FALSE,
                                 show_grid = FALSE,
                                 bins = 100,
                                 assay = NULL,
                                 slot = "data") {
  
  # Input validation
  if (!inherits(seurat_object, "Seurat")) {
    stop("Input must be a Seurat object")
  }
  
  if (!reduction %in% names(seurat_object@reductions)) {
    stop(paste0("Reduction '", reduction, "' not found in Seurat object. ",
                "Available reductions: ", paste(names(seurat_object@reductions), collapse = ", ")))
  }
  
  # Check if group.by is in metadata or is a gene
  is_gene <- FALSE
  if (!group.by %in% colnames(seurat_object@meta.data)) {
    # Check if it's a gene in the assay
    if (is.null(assay)) {
      assay <- Seurat::DefaultAssay(seurat_object)
    }
    
    # Try to fetch the feature
    tryCatch({
      gene_data <- Seurat::FetchData(seurat_object, vars = group.by, slot = slot)
      is_gene <- TRUE
      message(paste0("Using '", group.by, "' as a gene/feature for visualization"))
    }, error = function(e) {
      stop(paste0("'", group.by, "' not found in metadata or as a gene/feature in assay '", 
                  assay, "'. Available metadata columns: ", 
                  paste(head(colnames(seurat_object@meta.data), 10), collapse = ", "),
                  ifelse(ncol(seurat_object@meta.data) > 10, ", ...", "")))
    })
  }
  
  if (!is.null(split.by) && !split.by %in% colnames(seurat_object@meta.data)) {
    stop(paste0("Column '", split.by, "' not found in metadata"))
  }
  
  # Validate numeric parameters
  if (density_alpha < 0 || density_alpha > 1) {
    stop("density_alpha must be between 0 and 1")
  }
  if (contour_alpha < 0 || contour_alpha > 1) {
    stop("contour_alpha must be between 0 and 1")
  }
  
  # Get reduction coordinates
  reduction_upper <- toupper(reduction)
  coord_data <- as.data.frame(Seurat::Embeddings(seurat_object, reduction))
  
  # Standardize column names
  if (ncol(coord_data) >= 2) {
    colnames(coord_data)[1:2] <- c("Dim_1", "Dim_2")
  } else {
    stop("Reduction must have at least 2 dimensions")
  }
  
  # Add grouping variable (metadata or gene expression)
  if (is_gene) {
    # Add gene expression data
    gene_expr <- Seurat::FetchData(seurat_object, vars = group.by, slot = slot)
    coord_data[[group.by]] <- gene_expr[[group.by]]
  } else {
    # Add metadata
    coord_data[[group.by]] <- seurat_object@meta.data[[group.by]]
  }
  
  # Add split.by if provided
  if (!is.null(split.by)) {
    coord_data[[split.by]] <- seurat_object@meta.data[[split.by]]
  }
  
  # Create base DimPlot
  # For genes, we use FeaturePlot-style visualization; for metadata, use DimPlot
  if (is_gene) {
    # Create a ggplot-based feature plot style
    base_plot <- ggplot2::ggplot(coord_data, ggplot2::aes(x = .data$Dim_1, y = .data$Dim_2))
    
    if (!is.null(split.by)) {
      base_plot <- base_plot + ggplot2::facet_wrap(as.formula(paste0("~", split.by)), ncol = ncol)
    }
    
    # Add points colored by expression
    base_plot <- base_plot + 
      ggplot2::geom_point(ggplot2::aes(color = .data[[group.by]]), 
                         size = ifelse(is.null(point_size), 0.5, point_size)) +
      ggplot2::scale_color_gradientn(
        colors = c("lightgrey", "blue", "red", "yellow"),
        name = group.by
      ) +
      ggplot2::labs(x = paste0(reduction_upper, "_1"), 
                   y = paste0(reduction_upper, "_2"))
    
  } else {
    # Use standard DimPlot for categorical data
    dimplot_args <- list(
      object = seurat_object,
      group.by = group.by,
      reduction = reduction
    )
    
    if (!is.null(split.by)) {
      dimplot_args$split.by <- split.by
      dimplot_args$ncol <- ncol
    }
    
    if (!is.null(point_size)) {
      dimplot_args$pt.size <- point_size
    }
    
    base_plot <- do.call(Seurat::DimPlot, dimplot_args)
  }
  
  # Apply theme
  base_plot <- base_plot + theme_style
  
  # Apply theme customizations
  theme_elements <- list()
  
  if (!show_grid) {
    theme_elements$panel.grid <- ggplot2::element_blank()
  }
  
  if (!show_axis_text) {
    theme_elements$axis.ticks <- ggplot2::element_blank()
    theme_elements$axis.text <- ggplot2::element_blank()
  }
  
  theme_elements$strip.background <- ggplot2::element_blank()
  theme_elements$strip.text <- ggplot2::element_text(face = "bold.italic", size = ggplot2::rel(1))
  
  base_plot <- base_plot + do.call(ggplot2::theme, theme_elements)
  
  # Add density layers
  final_plot <- base_plot +
    # Density fill
    ggplot2::stat_density_2d(
      data = coord_data,
      ggplot2::aes(x = .data$Dim_1, y = .data$Dim_2, fill = ggplot2::after_stat(density)),
      geom = "raster",
      contour = FALSE,
      alpha = density_alpha,
      bins = bins
    ) +
    # Density contours
    ggplot2::geom_density_2d(
      data = coord_data,
      ggplot2::aes(x = .data$Dim_1, y = .data$Dim_2),
      color = "black",
      size = contour_size,
      alpha = contour_alpha,
      bins = bins
    )
  
  # Apply color scale based on palette choice
  color_scale <- switch(
    tolower(color_palette),
    "viridis" = viridis::scale_fill_viridis(option = "viridis"),
    "magma" = viridis::scale_fill_viridis(option = "magma"),
    "plasma" = viridis::scale_fill_viridis(option = "plasma"),
    "inferno" = viridis::scale_fill_viridis(option = "inferno"),
    "cividis" = viridis::scale_fill_viridis(option = "cividis"),
    viridis::scale_fill_viridis(option = "viridis")  # default
  )
  
  final_plot <- final_plot + 
    color_scale +
    ggplot2::labs(title = title)
  
  return(final_plot)
}


#' Save Density DimPlot
#'
#' @description
#' Convenience function to save the density dimplot with optimized parameters.
#'
#' @param plot ggplot2 object from plot_density_dimplot()
#' @param filename Output filename (supports .pdf, .png, .jpg, .tiff)
#' @param width Plot width in inches (default: 13)
#' @param height Plot height in inches (default: 4.5)
#' @param dpi Resolution for raster formats (default: 300)
#' @param ... Additional arguments passed to ggsave()
#'
#' @return Invisibly returns the filename
#'
#' @importFrom ggplot2 ggsave
#'
#' @export
#'
#' @examples
#' \dontrun{
#' p <- plot_density_dimplot(scedata, group.by = "clusters")
#' save_density_dimplot(p, "output.pdf")
#' save_density_dimplot(p, "output.png", width = 10, height = 8, dpi = 600)
#' }
save_density_dimplot <- function(plot,
                                 filename,
                                 width = 13,
                                 height = 4.5,
                                 dpi = 300,
                                 ...) {
  
  if (!inherits(plot, "ggplot")) {
    stop("Input must be a ggplot object")
  }
  
  ggplot2::ggsave(
    filename = filename,
    plot = plot,
    width = width,
    height = height,
    dpi = dpi,
    ...
  )
  
  message(paste0("Plot saved to: ", filename))
  invisible(filename)
}
