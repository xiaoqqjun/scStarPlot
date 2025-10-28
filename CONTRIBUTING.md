# 贡献指南 (Contributing to scStarPlot)

首先，感谢你考虑为 scStarPlot 做出贡献！ 🎉

## 贡献方式

### 报告Bug 🐛

如果你发现了bug，请在GitHub上创建一个issue，并包含以下信息：

1. **清晰的标题**: 简要描述问题
2. **重现步骤**: 详细说明如何重现问题
3. **期望行为**: 你期望发生什么
4. **实际行为**: 实际发生了什么
5. **环境信息**: 
   - R版本
   - scStarPlot版本
   - 操作系统
   - 相关包的版本（Seurat, ggplot2等）

**示例：**
```markdown
**描述**
当使用 split.by 参数时，图形显示不正确

**重现步骤**
1. 加载数据：`scedata <- readRDS("test.rds")`
2. 运行：`plot_density_dimplot(scedata, group.by = "clusters", split.by = "condition")`
3. 观察错误

**期望结果**
应该显示分开的面板

**实际结果**
所有数据显示在一个面板中

**环境**
- R版本: 4.3.0
- scStarPlot版本: 0.1.0
- 操作系统: macOS 13.0
```

### 建议新功能 💡

我们欢迎新功能的建议！请创建一个issue并包含：

1. **功能描述**: 详细说明你想要的功能
2. **使用场景**: 说明这个功能如何使用
3. **示例代码**: 提供期望的API使用示例（伪代码）

**示例：**
```markdown
**功能建议**
添加对3D密度可视化的支持

**使用场景**
对于有3D UMAP/tSNE坐标的数据，能够创建3D密度图

**示例代码**
```r
plot_density_dimplot_3d(
  seurat_object = scedata,
  group.by = "clusters",
  reduction = "umap3d"
)
```
```

### 改进文档 📚

文档改进包括：
- 修正拼写错误或语法错误
- 添加更多示例
- 改进函数说明
- 添加教程或使用案例

直接提交Pull Request即可！

## 代码贡献流程

### 1. 设置开发环境

```bash
# Fork仓库并克隆到本地
git clone https://github.com/xiaoqqjun/scStarPlot.git
cd scStarPlot

# 创建开发分支
git checkout -b feature/your-feature-name
```

### 2. 安装开发依赖

```r
# 安装开发所需的包
install.packages(c("devtools", "roxygen2", "testthat", "knitr"))

# 加载包进行开发
devtools::load_all()
```

### 3. 进行修改

- **代码风格**: 遵循tidyverse风格指南
- **函数文档**: 使用roxygen2格式编写文档
- **测试**: 为新功能添加测试

### 4. 编写测试

```r
# 在 tests/testthat/ 目录下创建测试文件
# 文件名格式: test-功能名.R

test_that("new feature works correctly", {
  # 测试代码
  result <- your_new_function(param1 = "test")
  expect_true(is.numeric(result))
})
```

### 5. 更新文档

```r
# 生成文档
devtools::document()

# 构建vignettes（如果修改了）
devtools::build_vignettes()
```

### 6. 检查包

```r
# 运行完整检查
devtools::check()

# 应该没有ERROR、WARNING或NOTE
```

### 7. 提交代码

```bash
# 添加修改的文件
git add .

# 提交（使用清晰的提交信息）
git commit -m "Add feature: 3D density visualization"

# 推送到你的fork
git push origin feature/your-feature-name
```

### 8. 创建Pull Request

1. 在GitHub上打开你的fork
2. 点击"New Pull Request"
3. 填写PR模板：
   - 描述你的更改
   - 关联相关的issue
   - 列出测试情况
   - 添加截图（如果适用）

## 代码风格指南

### R代码风格

遵循 [tidyverse风格指南](https://style.tidyverse.org/)：

```r
# 好的例子 ✅
my_function <- function(param1, param2) {
  if (param1 > 0) {
    result <- param1 + param2
    return(result)
  }
}

# 不好的例子 ❌
my_function<-function(param1,param2){
if(param1>0){
result=param1+param2
return(result)}}
```

### 命名规范

- **函数**: 使用蛇形命名法 `plot_density_dimplot()`
- **变量**: 使用蛇形命名法 `cell_data`
- **常量**: 使用全大写 `MAX_BINS`

### 注释

```r
# 单行注释解释"为什么"，而不是"是什么"

# 好的例子 ✅
# 增加bins以避免大数据集上的过度平滑
bins <- bins * 1.5

# 不好的例子 ❌
# 将bins乘以1.5
bins <- bins * 1.5
```

### 文档字符串

```r
#' 函数简短描述
#'
#' 更详细的描述，可以有多行
#' 说明函数的作用和使用场景
#'
#' @param param1 参数1的描述
#' @param param2 参数2的描述
#'
#' @return 返回值的描述
#'
#' @examples
#' \dontrun{
#' result <- my_function(1, 2)
#' }
#'
#' @export
```

## Pull Request 检查清单

在提交PR前，确保：

- [ ] 代码遵循项目的风格指南
- [ ] 已添加或更新相关文档
- [ ] 已添加或更新相关测试
- [ ] 所有测试通过（`devtools::test()`）
- [ ] `devtools::check()` 无错误、警告或注释
- [ ] 提交信息清晰且有描述性
- [ ] PR描述清楚地说明了更改内容
- [ ] 已更新 NEWS.md（如果适用）

## 测试指南

### 编写测试

```r
# 使用 testthat 框架
test_that("function handles edge cases", {
  # 测试正常情况
  result <- plot_density_dimplot(mock_data, group.by = "clusters")
  expect_s3_class(result, "ggplot")
  
  # 测试错误处理
  expect_error(
    plot_density_dimplot("not_seurat", group.by = "clusters"),
    "Input must be a Seurat object"
  )
  
  # 测试边界条件
  expect_error(
    plot_density_dimplot(mock_data, group.by = "clusters", density_alpha = 1.5),
    "density_alpha must be between 0 and 1"
  )
})
```

### 运行测试

```r
# 运行所有测试
devtools::test()

# 运行特定测试文件
testthat::test_file("tests/testthat/test-plot_density_dimplot.R")
```

## 版本控制

### 分支命名

- `feature/描述`: 新功能
- `bugfix/描述`: Bug修复
- `docs/描述`: 文档更新
- `refactor/描述`: 代码重构

### 提交信息格式

```
类型: 简短描述（不超过50字符）

更详细的解释（如果需要）
可以包含多行

Fixes #123
```

**类型**:
- `feat`: 新功能
- `fix`: Bug修复
- `docs`: 文档更新
- `style`: 代码格式化（不改变代码逻辑）
- `refactor`: 代码重构
- `test`: 添加测试
- `chore`: 构建过程或辅助工具的变动

## 发布流程（仅维护者）

1. 更新版本号（DESCRIPTION）
2. 更新 NEWS.md
3. 运行完整检查
4. 创建Git tag
5. 推送到GitHub
6. 创建GitHub release

## 寻求帮助

如果你在贡献过程中遇到问题：

1. 查看现有的issues和PRs
2. 阅读[R包开发指南](https://r-pkgs.org/)
3. 在issue中提问
4. 发送邮件至: xiaoqqjun@sina.com

## 行为准则

请注意，本项目遵守[贡献者公约行为准则](CODE_OF_CONDUCT.md)。
参与本项目即表示你同意遵守其条款。

## 致谢

感谢所有贡献者！你们的贡献让这个项目变得更好。 🙏

---

再次感谢你的贡献！ 🎉
