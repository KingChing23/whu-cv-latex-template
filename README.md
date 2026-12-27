# whu-cv-latex-template

中文简历 LaTeX 模板，适合实习、校招和日常求职。内容写在 `whu.tex`，样式放在 `whu.cls`，改简历时不用碰排版代码。

![模板预览](./whu.png)

[查看示例 PDF](./whu.pdf)

## 特点

- 单页排版，头像可有可无。
- 标题和链接默认为蓝色，在 `whu.tex` 开头就能换成其他颜色。
- 自动选用系统里已安装的中文字体；都没有时，使用 TeX 发行版自带的 Fandol 字体。
- 电话、邮箱和主页在 PDF 中可以直接点击。
- 联系方式太长、一行放不下时，会自动换用小一号字。

## 快速开始

### 本地编译

1. 安装 [TeX Live](https://www.tug.org/texlive/) 或 [MacTeX](https://www.tug.org/mactex/)。
2. 下载本仓库，修改 `whu.tex`，并用自己的照片替换 `assets/profile-photo.png`。
3. 在仓库目录运行：

   ```bash
   xelatex whu.tex
   ```

使用 VS Code 的话，安装 [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop) 扩展后打开整个文件夹，保存 `whu.tex` 就会自动编译，编译配置已包含在仓库中。

### Overleaf

1. 在 GitHub 页面点击 **Code → Download ZIP**。
2. 在 Overleaf 选择 **New Project → Upload Project**，上传这个 ZIP。
3. 在项目设置中把 **Compiler** 改为 **XeLaTeX**，主文件选 `whu.tex`。

> 目前在 Windows 10 和 TeX Live 2026 上测试通过。macOS、Linux 和 Overleaf 会按同样的规则选择字体，但还没有逐一实测，遇到问题欢迎提交 [Issue](../../issues)。

## 文件说明

| 文件 | 作用 |
| --- | --- |
| `whu.tex` | 简历内容，平时只改这个文件 |
| `whu.cls` | 字体、间距、颜色和命令定义 |
| `whu.pdf`、`whu.png` | 示例 PDF 和预览图 |
| `assets/profile-photo.png` | 占位头像，请替换成自己的照片 |
| `fonts/` | 可选，用来放自备的中文字体 |

## 常用命令

| 命令 | 作用 |
| --- | --- |
| `\resumeheader{头像路径}{姓名}{信息表}` | 页眉，信息表每行三列 |
| `\info{标签}{内容}` | 信息表中的一格 |
| `\phone{号码}`、`\email{地址}` | 可点击的电话和邮箱，邮箱里的下划线不用转义 |
| `\edunote{说明}` | 学校下方的补充说明，如 GPA、排名、课程 |
| `\entry{标题}{时间}` | 一段实习或项目经历的标题行 |
| `\subhead{小标题}` | 项目背景、项目内容、项目成果等小标题 |
| `\skill{类别}{内容}` | 技能、证书、荣誉 |
| `compact` 环境 | 小一号字、单倍行距，用来把内容压进一页 |

`whu.tex` 中有每个命令的完整示例。

## 常见调整

- **不放头像**：把 `\resumeheader` 的第一个参数留空，写成 `\resumeheader{}{姓名}{...}`。
- **内容超出一页**：把更多内容放进 `compact` 环境，或者把文档类选项 `11pt` 改成 `10pt`，也可以在 `\begin{document}` 之前加一行 `\geometry{margin=1.2cm}` 缩小页边距。
- **换颜色**：取消 `whu.tex` 开头两行 `\definecolor` 的注释，修改 RGB 数值。`sectioncolor` 控制大小标题和横线，`linkcolor` 控制电话、邮箱和主页，都设为 `0,0,0` 就是全黑。
- **使用自备字体**：把宋体、黑体、楷体分别命名为 `STSong.ttf`、`STHeiti.ttf`、`STKaiti.ttf`，一起放进 `fonts/`，三个文件齐全才会生效。仓库不提供字体文件，请自行确认字体授权。

## 常见问题

- **报错 `XeTeX is required to compile this document`**：当前用的不是 XeLaTeX，换成 XeLaTeX 即可。
- **某个字没有显示**：通常是 Fandol 字体没有收录这个字，常见于姓名中的生僻字。安装其他中文字体，或按上面的方法使用自备字体。
- **编译时出现 `mktextfm STHeiti`**：这是在检测字体是否存在，不影响结果。

## 隐私提醒

填入真实信息后，请不要把它推送到公开仓库。照片、电话和邮箱一旦提交，即使之后删除，也会留在 Git 历史里。

## 致谢与许可

本模板基于 [kody1126/Chinese-resume-template-work](https://github.com/kody1126/Chinese-resume-template-work) 修改，感谢原作者 Kody。主要改动是把样式拆成独立文件、补充 Windows 和 Linux 的字体选择，以及支持不放头像的版式。

本项目以 [MIT License](./LICENSE) 开源。名称中的 `whu` 不代表官方身份，本项目不是武汉大学官方模板。
