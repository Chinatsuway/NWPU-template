# QMES Experiment Report 模板

一个简洁的实验报告/课程短报告 LaTeX 模板，基于 `article` 文档类定制，适用于 QMES/NPU 课程报告。

## 文件结构

```
QMES_experiment_report/
├── ReportThesis/
│   ├── qmes-experiment-report.cls  # 文档类
│   └── qmes-experiment-report.sty  # 摘要、颜色等环境定义
├── example.tex                  # 最小使用示例
├── example.pdf                  # 示例编译结果
└── Figures/                     # 图片目录（可选）
```

## 使用方法

1. 将 `QMES_experiment_report/` 整个目录复制到你的报告根目录下（或直接在该目录中编辑）。
2. 在该目录中新建 `.tex` 文件，例如 `main.tex`，并确保 `ReportThesis/` 子目录与其位于同一目录。
3. 在导言区使用：

```latex
\documentclass{ReportThesis/qmes-experiment-report}
```

4. 填写元信息：

```latex
\course{Lab Report}                       % 课程类型/名称
\coursetitle{Your Report Title}           % 报告标题
\teamNo{P7}                               % 小组/团队编号
\names{Dr. Name}                          % 作者名单
```

5. 在 `\begin{document}` 后调用 `\maketitle` 生成标题页。

## 主要命令与环境

### 元信息命令

| 命令 | 说明 |
|------|------|
| `\course{...}` | 页脚左侧显示的类别，如 Lab Report |
| `\coursetitle{...}` | 报告大标题 |
| `\teamNo{...}` | 小组/团队编号，显示在标题与页脚 |
| `\names{...}` | 作者名单 |

### 英文摘要

```latex
\begin{engabstract}
这里是摘要正文。
\keywords{keyword1, keyword2, keyword3}
\end{engabstract}
```

### 双栏正文

```latex
\begin{multicols}{2}
\section{Introduction}
...
\end{multicols}
```

### 组员贡献表

```latex
\addcontributor{姓名}{具体贡献}
\addcontributor{姓名}{具体贡献}
\groupcontributions
```

## 编译方式

使用 XeLaTeX 编译：

```bash
xelatex main.tex
```

若使用参考文献（`biblatex`），按常规流程：

```bash
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

## 注意事项

- 模板使用 `Liberation Sans` 作为主要西文字体，需确保系统已安装该字体。
- 图片默认搜索 `Figures/` 子目录，可在导言区通过 `\graphicspath{{...}}` 修改。
- 模板已预加载 `tikz`、`multicol`、`booktabs`、`hyperref` 等常用宏包。
