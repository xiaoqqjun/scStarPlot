# scStarPlot 快速开始指南 🚀

## 5分钟上手教程

### 第一步：安装包

```r
# 方法1：从本地安装（开发版）
devtools::install("path/to/scStarPlot")

# 方法2：从GitHub安装（发布版）
devtools::install_github("xiaoqqjun/scStarPlot")
```

### 第二步：加载包和数据

```r
library(scStarPlot)
library(Seurat)

# 加载你的Seurat对象
scedata <- readRDS("your_data.rds")
# 或者使用你已经加载的对象
```

### 第三步：创建第一个星空密度图

```r
# 最简单的用法
p <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "seurat_clusters"  # 替换为你的聚类列名
)

# 查看图形
print(p)
```

### 第四步：保存图形

```r
save_density_dimplot(
  plot = p,
  filename = "my_first_density_plot.pdf"
)
```

恭喜！你已经创建了第一个星空密度图！ 🎉

---

## 常用场景速查

### 场景1：比较不同实验条件

```r
p <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "cell_type",
  split.by = "treatment",  # 按处理分组
  ncol = 2                 # 2列显示
)
```

### 场景2：调整颜色和透明度

```r
p <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "clusters",
  density_alpha = 0.7,      # 增加密度透明度
  color_palette = "magma"   # 改变颜色方案
)
```

### 场景3：发表级图形

```r
p <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "cell_type",
  density_alpha = 0.5,
  color_palette = "viridis",
  title = ""  # 移除标题使图更干净
)

# 高分辨率保存
save_density_dimplot(
  plot = p,
  filename = "publication_figure.tiff",
  width = 10,
  height = 8,
  dpi = 600
)
```

### 场景4：多个分组变量批量处理

```r
# 为多个分组变量创建图形
groups <- c("clusters", "cell_type", "phase")

for (g in groups) {
  p <- plot_density_dimplot(
    seurat_object = scedata,
    group.by = g
  )
  save_density_dimplot(p, paste0(g, "_density.pdf"))
}
```

---

## 参数快速参考

### 必需参数
- `seurat_object`: 你的Seurat对象
- `group.by`: 分组变量（如 "seurat_clusters"）

### 常用可选参数

| 参数 | 默认值 | 说明 | 推荐值 |
|------|--------|------|--------|
| `reduction` | "umap" | 降维方法 | "umap" 或 "tsne" |
| `split.by` | NULL | 分面变量 | 实验条件列名 |
| `ncol` | 3 | 分面列数 | 2-4 |
| `density_alpha` | 0.5 | 密度透明度 | 0.3-0.7 |
| `color_palette` | "viridis" | 颜色方案 | "viridis", "magma", "plasma" |
| `title` | "..." | 图标题 | 自定义或 "" |

---

## 颜色方案预览

```r
# 尝试不同的颜色方案
palettes <- c("viridis", "magma", "plasma", "inferno", "cividis")

for (pal in palettes) {
  p <- plot_density_dimplot(
    seurat_object = scedata,
    group.by = "clusters",
    color_palette = pal,
    title = paste("Color:", pal)
  )
  print(p)
}
```

**颜色方案特点：**
- `viridis`: 平衡，适合大多数情况
- `magma`: 暖色调，高对比度
- `plasma`: 明亮，适合展示
- `inferno`: 火焰风格
- `cividis`: 色盲友好

---

## 常见问题快速解决

### Q1: 密度图太亮/太暗？
```r
# 调整 density_alpha
p <- plot_density_dimplot(..., density_alpha = 0.3)  # 更透明
p <- plot_density_dimplot(..., density_alpha = 0.7)  # 更不透明
```

### Q2: 看不清楚轮廓线？
```r
# 调整轮廓线参数
p <- plot_density_dimplot(
  ...,
  contour_alpha = 0.5,   # 增加透明度
  contour_size = 0.5     # 增加线宽
)
```

### Q3: 密度图太粗糙？
```r
# 增加bins数量
p <- plot_density_dimplot(..., bins = 150)  # 更平滑
```

### Q4: 想要更小的点？
```r
p <- plot_density_dimplot(..., point_size = 0.1)
```

### Q5: 图形尺寸不合适？
```r
# 调整保存尺寸
save_density_dimplot(p, "output.pdf", width = 15, height = 10)
```

---

## 下一步

- 📖 阅读完整文档：`?plot_density_dimplot`
- 📚 查看详细教程：`vignette("introduction", package = "scStarPlot")`
- 💻 查看更多示例：`examples/example_usage.R`
- 🐛 报告问题：GitHub Issues

---

## 实用技巧

### 技巧1：对比原图和密度图
```r
library(patchwork)

# 原始DimPlot
p1 <- DimPlot(scedata, group.by = "clusters")

# 密度图
p2 <- plot_density_dimplot(scedata, group.by = "clusters")

# 并排显示
p1 | p2
```

### 技巧2：为演示创建动画（需要额外包）
```r
# 为不同时间点创建图形
timepoints <- unique(scedata$timepoint)
plots <- list()

for (tp in timepoints) {
  plots[[tp]] <- plot_density_dimplot(
    subset(scedata, subset = timepoint == tp),
    group.by = "clusters",
    title = paste("Timepoint:", tp)
  )
}
```

### 技巧3：导出数据用于其他分析
```r
# 提取密度数据
library(Seurat)
coords <- as.data.frame(Embeddings(scedata, "umap"))
# 然后可以进行自定义分析
```

---

## 🎓 学习路径建议

1. **初学者**（10分钟）
   - 按照本指南创建第一个图
   - 尝试调整 `density_alpha` 和 `color_palette`

2. **进阶用户**（30分钟）
   - 学习使用 `split.by` 进行分组比较
   - 尝试所有颜色方案
   - 调整更多参数

3. **高级用户**（1小时）
   - 阅读完整vignette
   - 查看源代码理解实现
   - 为自己的工作流定制函数

4. **贡献者**
   - 阅读 `INSTALL.md` 了解开发流程
   - 查看 GitHub Issues
   - 提交改进建议

---

**现在就开始创建你的星空密度图吧！** ✨🔬
