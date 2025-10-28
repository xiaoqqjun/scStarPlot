# scStarPlot - 单细胞数据星空密度图 ✨

[English](README.md) | 简体中文

## 📖 简介

**scStarPlot** 是一个用于单细胞RNA测序数据可视化的R包，它通过在降维图（UMAP/tSNE）上叠加2D密度估计，创建美观的"星空"效果密度可视化图形。这个包帮助研究人员以更加直观和美观的方式展示细胞分布模式和聚类密度。

## ✨ v0.2.0 新功能

🎉 **支持基因表达可视化！** 现在可以直接在 `group.by` 参数中使用基因名称：

```r
# 使用基因表达进行可视化
plot_density_dimplot(scedata, group.by = "CD3D")  # 基因名称！

# 比较不同条件下的基因表达
plot_density_dimplot(scedata, group.by = "CD8A", split.by = "treatment")
```

函数会自动检测你提供的是元数据列还是基因名称！

## 🎨 主要特性

- 🎨 **美观的可视化**: 结合散点图和密度热图，呈现"星空"效果
- 🧬 **基因表达支持**: 直接使用基因名称进行可视化（v0.2.0新功能）
- 🔧 **高度可定制**: 完全控制颜色、透明度、轮廓线和主题
- 🔬 **Seurat无缝集成**: 直接使用Seurat对象
- 📊 **多面板支持**: 轻松按实验条件或样本分组进行分面
- 🌈 **多种调色板**: 支持所有viridis配色方案
- 📐 **灵活的参数**: 支持UMAP和tSNE两种降维方法

## 🚀 安装

### 从GitHub安装（推荐）

```r
# 首先安装devtools
install.packages("devtools")

# 从GitHub安装scStarPlot
devtools::install_github("xiaoqqjun/scStarPlot")
```

### 从本地安装（用于开发）

```r
devtools::install("path/to/scStarPlot")
```

## 📚 快速开始

### 基本用法

```r
library(scStarPlot)
library(Seurat)

# 创建密度图
p <- plot_density_dimplot(
  seurat_object = your_seurat_obj,
  group.by = "seurat_clusters"
)

# 保存图形
save_density_dimplot(p, "output.pdf")
```

### 完整示例（对应你的原始代码）

```r
library(scStarPlot)

# 这相当于你原来的代码
p <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "mono_cell_clusters",
  split.by = "groups",
  ncol = 3,
  density_alpha = 0.5,
  contour_alpha = 0.3,
  contour_size = 0.3,
  color_palette = "viridis",
  title = "Cell Clusters with Density Distribution"
)

# 保存
save_density_dimplot(
  plot = p,
  filename = "clusters_with_density_filled.pdf",
  width = 13,
  height = 4.5
)
```

## 🎨 使用示例

### 示例1: 基础密度图

```r
p1 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "cell_type",
  title = "细胞类型分布"
)
```

### 示例2: 按条件分组对比

```r
p2 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "clusters",
  split.by = "treatment",  # 按处理分组
  ncol = 3,                # 3列显示
  title = "不同处理条件下的细胞聚类"
)
```

### 示例3: 自定义样式

```r
p3 <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "clusters",
  density_alpha = 0.7,        # 更不透明的密度图
  contour_alpha = 0.5,        # 更明显的轮廓线
  color_palette = "magma",    # 不同的配色方案
  title = "高对比度可视化"
)
```

### 示例4: 使用tSNE降维

```r
p4 <- plot_density_dimplot(
  seurat_object = scedata,
  reduction = "tsne",
  group.by = "seurat_clusters"
)
```

## 📊 主要函数

### `plot_density_dimplot()` - 主要绘图函数

**必需参数：**
- `seurat_object`: Seurat对象
- `group.by`: 用于细胞分组的元数据列名

**常用可选参数：**
- `reduction`: 降维方法（默认："umap"）
- `split.by`: 用于分面的元数据列名
- `ncol`: 分面的列数（默认：3）
- `density_alpha`: 密度填充的透明度（0-1，默认：0.5）
- `contour_alpha`: 轮廓线的透明度（0-1，默认：0.3）
- `color_palette`: 配色方案（默认："viridis"）
- `bins`: 密度计算的bin数量（默认：100）

### `save_density_dimplot()` - 保存图形

**参数：**
- `plot`: ggplot对象
- `filename`: 输出文件名
- `width`: 图形宽度（英寸，默认：13）
- `height`: 图形高度（英寸，默认：4.5）
- `dpi`: 分辨率（默认：300）

## 🎨 配色方案

支持以下viridis配色方案：

| 方案 | 特点 | 适用场景 |
|------|------|----------|
| `viridis` | 平衡、通用 | 大多数情况 |
| `magma` | 暖色调、高对比 | 强调差异 |
| `plasma` | 明亮、鲜艳 | 演示展示 |
| `inferno` | 火焰风格 | 高温主题 |
| `cividis` | 色盲友好 | 发表论文 |

```r
# 尝试不同配色
plot_density_dimplot(scedata, group.by = "clusters", color_palette = "magma")
```

## 💡 使用技巧

### 1. 调整透明度以获得最佳效果

```r
# 较低的density_alpha（0.3-0.5）使聚类更清晰
p <- plot_density_dimplot(..., density_alpha = 0.3)

# 较高的density_alpha（0.6-0.8）强调密度差异
p <- plot_density_dimplot(..., density_alpha = 0.7)
```

### 2. 大数据集优化

```r
# 对于>10万个细胞的数据集
p <- plot_density_dimplot(
  seurat_object = large_data,
  group.by = "clusters",
  bins = 150,           # 增加bins以获得更平滑的效果
  point_size = 0.1      # 减小点的大小
)
```

### 3. 发表级图形

```r
# 创建高质量图形
p <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "cell_type",
  color_palette = "cividis",  # 色盲友好
  density_alpha = 0.5,
  title = ""  # 移除标题更简洁
)

# 保存高分辨率版本
save_density_dimplot(
  p,
  "publication_figure.tiff",
  width = 8,
  height = 6,
  dpi = 600
)
```

### 4. 批量处理

```r
# 为多个分组变量创建图形
groups <- c("clusters", "cell_type", "phase")

for (g in groups) {
  p <- plot_density_dimplot(
    seurat_object = scedata,
    group.by = g,
    split.by = "condition",
    ncol = 3
  )
  save_density_dimplot(p, paste0(g, "_density.pdf"), width = 13, height = 4.5)
}
```

## 🔧 依赖要求

- R >= 4.0.0
- Seurat >= 4.0.0
- ggplot2 >= 3.4.0
- dplyr >= 1.0.0
- viridis >= 0.6.0

## 📖 文档

- **快速开始**: 查看 [QUICKSTART.md](QUICKSTART.md)
- **安装指南**: 查看 [INSTALL.md](INSTALL.md)
- **详细教程**: 运行 `vignette("introduction", package = "scStarPlot")`
- **函数帮助**: 运行 `?plot_density_dimplot`

## 🤝 贡献

欢迎贡献代码和建议！

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m '添加某个很棒的特性'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

## 📝 更新日志

查看 [NEWS.md](NEWS.md) 了解版本更新历史。

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

## 👤 作者

- **你的名字** - [xiaoqqjun@sina.com](mailto:xiaoqqjun@sina.com)
- GitHub: [@xiaoqqjun](https://github.com/xiaoqqjun)

## 🐛 问题反馈

遇到问题？请在 [GitHub Issues](https://github.com/xiaoqqjun/scStarPlot/issues) 提交。

## 🙏 致谢

感谢单细胞研究社区的支持！ 🧬✨

## 📊 使用场景

- **探索性分析**: 可视化整体细胞分布模式
- **质量控制**: 识别密集区域和潜在异常
- **比较研究**: 比较不同条件下的密度模式
- **发表图形**: 创建可发表的、美观的图形
- **演示展示**: 引人注目的可视化效果

## 🔗 相关资源

- [Seurat官网](https://satijalab.org/seurat/)
- [ggplot2文档](https://ggplot2.tidyverse.org/)
- [R包开发指南](https://r-pkgs.org/)

---

**关键词**: 单细胞、RNA测序、可视化、密度图、UMAP、tSNE、Seurat、R包

**如果觉得这个包对你有帮助，请给个⭐️！**
