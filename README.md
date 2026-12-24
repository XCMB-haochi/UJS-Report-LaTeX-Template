# 江苏大学课程报告 LaTeX 模板

**Jiangsu University (UJS/JSU) Course Report LaTeX Template**

适用于江苏大学本科生的课程报告和课程设计，最适配通信工程专业的排版规范。

**[下载最新版精简模板 ZIP](https://github.com/XCMB-haochi/UJS-Report-LaTeX-Template/releases/latest/download/ujsreport-template.zip)** · [查看配套 PDF 示例](https://github.com/XCMB-haochi/UJS-Report-LaTeX-Template/releases/latest/download/example.pdf) · [下载完整源码 ZIP](https://github.com/XCMB-haochi/UJS-Report-LaTeX-Template/archive/refs/heads/main.zip)

精简包仅保留编译和填写报告所需的文件。在已安装 TeX Live 的 Windows 环境下，解压后运行 `latexmk -xelatex example.tex` 即可编译。

完整仓库保留 `docs/` 中的学校及专业排版规范，作为模板的格式依据，方便核对学校报告要求；`refs/` 提供参考文献示例，预览图片和示例 PDF 用于检查排版效果。`refs/` 也是示例编译所需文件，已包含在精简包中。

## 预览

| 封面示例 | 正文排版 |
| --- | --- |
| ![](docs/images/preview-cover.png) | ![](docs/images/preview-body.png) |

| 目录 | 图片、算法与代码 | 参考文献 |
| --- | --- | --- |
| ![](docs/images/preview-toc.png) | ![](docs/images/preview-elements.png) | ![](docs/images/preview-references.png) |

## 使用方法

### 编辑器推荐

推荐使用 **VSCode + LaTeX Workshop 插件**，配置文件可参考 [https://rosetears.cn/archives/73/](https://rosetears.cn/archives/73/)（配置看起来很长是因为注释较多，实际使用体验非常好）。

### 编译（推荐）

使用 latexmk 一键编译：

```bash
latexmk -xelatex example.tex
```

清理常规辅助文件并保留 PDF：

```bash
latexmk -c example.tex
```

如需同时清理本示例生成的参考文献文件（`.bbl`）和正反向搜索索引（`.synctex.gz`），在 PowerShell 中运行以下命令。如果编译时指定了 `-outdir=out`，清理时也要加上相同的参数。

```powershell
latexmk -c -bibtex -e '$clean_ext .= q{ synctex.gz xdv};' example.tex
```

### 手动编译

```bash
xelatex example.tex
bibtex example
xelatex example.tex
xelatex example.tex
```

### 项目结构

```
├── example.tex          # 主文件
├── ujsreport.cls        # 模板文件
├── latexmkrc            # latexmk 编译配置
├── data/                # 章节内容
│   ├── abstract.tex     # 摘要
│   ├── chapter01.tex    # 第一章
│   ├── chapter02.tex    # 第二章
│   └── chapter03.tex    # 第三章
├── refs/
│   └── refs.bib         # 参考文献
└── figures/logo/        # 校徽
```

### 文档信息设置

在 `example.tex` 中修改：

```latex
\ctitle{通信系统原理与应用分析}       % 封面和正文首页的题目
\headertext{通信原理课程报告}         % 摘要、目录及正文偶数页
\ecourse{Principles of Communication Systems}
\studentid{学号}
\class{班级}
\author{姓名}
\reporttype{报告类型}
\date{2025年1月}
```

### 页眉设置

正文首页使用双行页眉，页码从 1 开始计数，首页隐藏页码。第二行使用略小的字号，年份默认取自 `\date` 中的首个四位数字，也可以用 `\reportyear{2025}` 单独指定。

![正文首页的双行页眉，左侧为姓名和日期，中间为题目和英文课程名，右侧为学号和年份](docs/images/header-first.png)

**偶数页**左侧为页码，右侧为课程报告名。

![正文第 2 页页眉](docs/images/header-even.png)

**后续奇数页**左侧为当前章名，右侧为页码。

![正文第 3 页页眉](docs/images/header-odd.png)

单面和双面模式均按正文页码交替。长章名可用 `\chapter[短标题]{完整标题}` 同时设置目录和页眉中的简称。

如需让所有后续奇数页显示同一标题，在导言区添加以下设置。删除该行或使用 `\oddheadertext{}` 即可恢复动态章名。

```latex
\oddheadertext{通信系统原理与应用分析}
```

## 推荐工作流

由于不同专业、不同课程乃至同一门课不同次作业的封面要求都不一样，本模板封面仅供参考。推荐的工作流程：

1. **撰写内容**：先用 Markdown 写好 `RAW.md`，再让 AI 将内容按照本仓库结构转化为 `.tex` 代码
2. **生成正文**：本模板仅用于提供封面以后的所有内容（摘要、目录、正文、参考文献），不符合要求封面可以在第4步时去掉~
3. **制作封面**：将老师发的 `.docx` 转为 PDF，使用 Adobe Illustrator 或 Adobe Acrobat 模板删去占位内容（比如张三/XXX这样的内容）并填入个人信息
   > 老师发的 docx 模板一般下划线都没设置好，用这种方式可以让信息正常居中在下划线上方，且下划线长度不变。也可以在 Word 里用表格达到同样效果，但直接改 PDF 也很方便（个人更推荐 Illustrator）
4. **合并 PDF**：用 Acrobat 或其他 PDF 编辑器将封面与正文拼接成完整报告

## 格式说明

- **正文**：小四号宋体，1.5倍行距
- **一级标题**：小三号黑体居中
- **二级标题**：四号黑体
- **三级标题**：小四号黑体
- **页眉**：摘要和目录居中显示课程报告名，正文首页双行三栏，后续页按奇偶交替，横线为 0.5 pt
- **页码**：前置部分为页脚居中的大写罗马数字，正文为页眉外侧的阿拉伯数字，正文首页隐藏
- **参考文献**：GB/T 7714 格式
- **图片、表格和算法**：优先使用 `[htbp]`，允许浮动以减少页尾留白；示例见 `data/chapter02.tex`。显式使用 `[h]` 或 `[H]` 会覆盖默认位置设置，除非确有需要，不要限制为单一位置。

## 注意事项

- **暂不支持 Overleaf**：由于字体依赖，目前仅支持本地编译
- **暂只支持 Windows**：模板使用 Windows 系统字体（SimSun、SimHei、KaiTi）
- **系统要求**：TeX Live 2020+ 或 MiKTeX，使用 XeLaTeX 引擎

## 参考规范

- 主要参考：`(日常)通信工程专业排版规范.docx`
- 补充参考：`江苏大学毕业设计（论文）写作规范.doc`

以上参考文档位于 `docs/` 目录。

## 参考仓库

- [tuna/thuthesis](https://github.com/tuna/thuthesis) - 清华大学学位论文模板
- [xtc-chen/UJS_Masterthesis](https://github.com/xtc-chen/UJS_Masterthesis) - 江苏大学硕士论文模板
- [zepinglee/gbt7714-bibtex-style](https://github.com/zepinglee/gbt7714-bibtex-style) - GB/T 7714 参考文献样式

## 致谢

本项目代码（包括本 README）主要由 [Claude Code](https://claude.ai/download) 生成。
