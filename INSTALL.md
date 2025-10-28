# scStarPlot 包开发和安装指南

## 📦 包结构说明

```
scStarPlot/
├── R/                          # R代码目录
│   └── plot_density_dimplot.R  # 主函数文件
├── man/                        # 文档目录（自动生成）
├── tests/                      # 测试目录
│   └── testthat/
│       └── test-plot_density_dimplot.R
├── vignettes/                  # 使用教程
│   └── introduction.Rmd
├── examples/                   # 示例脚本
│   └── example_usage.R
├── DESCRIPTION                 # 包描述文件
├── NAMESPACE                   # 命名空间文件
├── LICENSE                     # 许可证文件
├── README.md                   # 说明文档
├── NEWS.md                     # 版本更新记录
└── .Rbuildignore              # 构建忽略文件
```

## 🚀 安装方法

### 方法1：从本地安装（推荐用于开发）

```r
# 安装 devtools（如果还没安装）
install.packages("devtools")

# 从本地目录安装
devtools::install("path/to/scStarPlot")

# 或者使用
devtools::load_all("path/to/scStarPlot")  # 用于开发测试
```

### 方法2：从GitHub安装（推荐用于正式发布）

首先需要将包上传到GitHub，然后：

```r
devtools::install_github("xiaoqqjun/scStarPlot")
```

### 方法3：构建源码包安装

```bash
# 在终端中，切换到包的父目录
cd /path/to/parent/directory

# 构建包
R CMD build scStarPlot

# 安装构建好的包
R CMD INSTALL scStarPlot_0.1.0.tar.gz
```

## 🛠️ 开发和测试流程

### 1. 生成文档

使用 roxygen2 生成函数文档：

```r
# 安装 roxygen2
install.packages("roxygen2")

# 生成文档
devtools::document("path/to/scStarPlot")
```

这会自动生成：
- `man/` 目录下的帮助文档
- 更新 `NAMESPACE` 文件

### 2. 检查包的完整性

```r
# 运行 R CMD check
devtools::check("path/to/scStarPlot")
```

这会检查：
- 代码语法错误
- 文档完整性
- 示例代码可运行性
- 依赖包是否正确声明

### 3. 运行测试

```r
# 运行所有测试
devtools::test("path/to/scStarPlot")

# 或者在加载包后运行
library(testthat)
library(scStarPlot)
test_check("scStarPlot")
```

### 4. 构建vignette

```r
# 构建vignette
devtools::build_vignettes("path/to/scStarPlot")

# 查看vignette
browseVignettes("scStarPlot")
```

## 📝 添加新功能的步骤

### 1. 编写新函数

在 `R/` 目录下创建或编辑 `.R` 文件：

```r
#' 函数标题
#'
#' @description 函数描述
#'
#' @param param1 参数1的描述
#' @param param2 参数2的描述
#'
#' @return 返回值描述
#'
#' @export
#'
#' @examples
#' \dontrun{
#' # 示例代码
#' }
my_new_function <- function(param1, param2) {
  # 函数代码
}
```

### 2. 更新文档

```r
devtools::document("path/to/scStarPlot")
```

### 3. 添加测试

在 `tests/testthat/` 下创建测试文件：

```r
test_that("my_new_function works correctly", {
  result <- my_new_function(param1 = "test", param2 = 123)
  expect_true(is.numeric(result))
})
```

### 4. 更新 NEWS.md

记录新功能：

```markdown
# scStarPlot 0.2.0

## New Features

* Added `my_new_function()` for doing XYZ
```

## 🔧 常见问题解决

### 问题1：NAMESPACE 冲突

**错误信息**：`object 'XXX' is not exported by 'namespace:YYY'`

**解决方法**：
```r
# 重新生成文档
devtools::document("path/to/scStarPlot")
```

### 问题2：依赖包未安装

**错误信息**：`there is no package called 'XXX'`

**解决方法**：
1. 在 `DESCRIPTION` 文件的 `Imports:` 中添加该包
2. 重新安装：`devtools::install("path/to/scStarPlot", dependencies = TRUE)`

### 问题3：示例代码报错

**解决方法**：
- 使用 `\dontrun{}` 包裹需要数据的示例
- 或者提供小型测试数据

### 问题4：检查时警告

运行 `devtools::check()` 后根据警告信息逐一修复：
- 未使用的导入：从 NAMESPACE 中移除
- 未文档化的参数：在 roxygen2 注释中添加
- 代码风格问题：使用 `styler` 包修复

## 📤 发布到GitHub

### 1. 初始化Git仓库

```bash
cd scStarPlot
git init
git add .
git commit -m "Initial commit"
```

### 2. 创建GitHub仓库

在GitHub网站上创建新仓库，然后：

```bash
git remote add origin https://github.com/xiaoqqjun/scStarPlot.git
git branch -M main
git push -u origin main
```

### 3. 添加GitHub Actions（可选）

创建 `.github/workflows/R-CMD-check.yaml` 以自动运行检查。

## 📚 进一步学习资源

1. **R Packages书籍**：https://r-pkgs.org/
2. **Roxygen2文档**：https://roxygen2.r-lib.org/
3. **Devtools文档**：https://devtools.r-lib.org/
4. **Testthat指南**：https://testthat.r-lib.org/

## ✅ 发布前检查清单

在正式发布前，确保：

- [ ] 所有函数都有完整的文档
- [ ] `devtools::check()` 无错误和警告
- [ ] 所有测试通过
- [ ] README.md 完整且准确
- [ ] 示例代码可以运行
- [ ] LICENSE 文件正确
- [ ] DESCRIPTION 中的版本号已更新
- [ ] NEWS.md 记录了所有更改
- [ ] 代码风格一致

## 🎯 使用示例

安装后的基本使用：

```r
library(scStarPlot)
library(Seurat)

# 加载你的Seurat对象
scedata <- readRDS("your_seurat_object.rds")

# 创建密度图
p <- plot_density_dimplot(
  seurat_object = scedata,
  group.by = "clusters",
  split.by = "condition",
  ncol = 3
)

# 保存图形
save_density_dimplot(p, "output.pdf", width = 13, height = 4.5)
```

## 💡 贡献指南

欢迎贡献！请：

1. Fork 这个仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的改动 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启一个 Pull Request

## 📞 获取帮助

如果遇到问题：

1. 查看 `?plot_density_dimplot` 获取函数帮助
2. 阅读 vignette：`vignette("introduction", package = "scStarPlot")`
3. 在GitHub上提交issue
4. 发送邮件至：xiaoqqjun@sina.com

---

**祝你使用愉快！** 🎉
