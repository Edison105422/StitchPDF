# PDF批量截取工具 (PDF Batch Crop Tool)

[English](#english) | [中文](#中文)

---

## 中文

一个功能强大的PDF区域批量截取工具，支持可视化选区、多选区截取、智能分页等功能。

### ✨ 主要特性

- 🖼️ **可视化操作**: 直观的PDF预览和鼠标框选
- 📐 **多选区支持**: 每页可设置多个截取区域
- ✏️ **编辑模式**: 精确调整选区位置和大小，支持Tab键切换
- 📄 **智能分页**: 根据纸张大小和间距自动分页排版
- 🎯 **特殊页面**: 支持为特定页面设置不同的截取区域
- ⌨️ **快捷键**: 丰富的键盘快捷键提升操作效率
- 🔍 **缩放功能**: 25%-500%自由缩放，便于精确选择
- 📏 **纸张选择**: 支持A4/A3/A5/Letter/Legal/自适应等多种纸张大小

### 📸 截图

![主界面](screenshots/main.png)
![编辑模式](screenshots/edit_mode.png)
![多选区](screenshots/multi_regions.png)

### 🚀 快速开始

#### 环境要求

- Python 3.7+
- Windows / macOS / Linux

#### 安装依赖

```bash
pip install -r requirements.txt
```

或使用conda:

```bash
conda install PyMuPDF Pillow
```

#### 运行程序

```bash
python pdf_crop_tool.py
```

### 📖 使用指南

#### 基本流程

1. **打开PDF文件**
   - 点击"打开PDF"按钮选择要处理的PDF文件

2. **设置默认区域**
   - 在PDF预览页面用鼠标拖动框选需要截取的区域
   - 点击"设置默认区域"按钮（替换现有区域）
   - 或点击"添加默认区域"按钮（添加新区域）

3. **编辑区域（可选）**
   - 按 `Space` 进入编辑模式
   - 按 `Tab` 切换到要编辑的区域
   - 拖动橙色控制点调整区域大小和位置
   - 按 `Delete` 删除当前区域
   - 按 `Enter` 应用到当前页 / `Esc` 退出编辑

4. **设置生成参数**
   - 页面范围: `1-10` 或 `all`
   - 间距: 设置截取区域之间的像素间距
   - 纸张大小: A4/A3/A5/Letter/Legal/自适应

5. **生成PDF**
   - 点击"预览PDF"查看效果
   - 点击"生成PDF"保存结果

#### 键盘快捷键

| 快捷键 | 功能 |
|--------|------|
| `Space` | 进入/退出编辑模式 |
| `Tab` | 切换选区（编辑模式） |
| `Delete` | 删除当前选区（编辑模式） |
| `Enter` | 应用编辑到当前页 |
| `Esc` | 退出编辑模式 |
| `←` / `→` | 上一页/下一页 |
| `↑` / `↓` | 向上/向下滚动 |
| `Page Up` / `Page Down` | 翻页 |
| `+` / `-` | 放大/缩小 |
| `0` | 重置缩放 |

### 🎯 应用场景

#### 场景1：试卷分题截取
一页试卷有3道题，需要分别截取：
1. 框选第一道题 → "设置默认区域"
2. 框选第二道题 → "添加默认区域"
3. 框选第三道题 → "添加默认区域"
4. 生成PDF，自动提取每页的3个题目

#### 场景2：表格多列截取
提取表格的不同列：
1. 框选第一列 → "设置默认区域"
2. 框选第二列 → "添加默认区域"
3. 生成PDF，按顺序提取所有列

#### 场景3：特殊页面处理
某页布局不同需要单独设置：
1. 翻到该页
2. 按 `Space` 进入编辑模式
3. 调整选区位置
4. 按 `Enter` 应用（该页使用特殊设置）

### 📦 依赖项

- **PyMuPDF (fitz)**: PDF渲染和处理
- **Pillow (PIL)**: 图像处理和PDF生成
- **tkinter**: GUI界面（Python内置）

### 🤝 贡献

欢迎提交Issue和Pull Request！

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启Pull Request

### 📝 更新日志

#### v2.0.0 (2025-01-09)
- ✨ 新增多选区功能
- ✨ 新增Tab键切换选区
- ✨ 新增Delete键删除选区
- 🎨 优化编辑模式视觉反馈
- 📦 重构数据结构以支持多选区

#### v1.0.0
- 🎉 初始版本发布
- ✨ 基础截取功能
- ✨ 编辑模式
- ✨ 智能分页

### 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

### 👨‍💻 作者

如有问题或建议，欢迎提Issue！

### 🙏 致谢

- PyMuPDF团队提供的优秀PDF处理库
- Pillow团队提供的图像处理库

---

## English

A powerful PDF batch cropping tool with visual selection, multi-region support, and intelligent pagination.

### ✨ Features

- 🖼️ **Visual Operation**: Intuitive PDF preview and mouse selection
- 📐 **Multi-Region Support**: Set multiple crop regions per page
- ✏️ **Edit Mode**: Precisely adjust region position and size with Tab switching
- 📄 **Smart Pagination**: Auto-layout based on paper size and spacing
- 🎯 **Special Pages**: Support different crop regions for specific pages
- ⌨️ **Shortcuts**: Rich keyboard shortcuts for efficiency
- 🔍 **Zoom**: 25%-500% zoom for precise selection
- 📏 **Paper Sizes**: Support A4/A3/A5/Letter/Legal/Adaptive sizes

### 🚀 Quick Start

#### Requirements

- Python 3.7+
- Windows / macOS / Linux

#### Install Dependencies

```bash
pip install -r requirements.txt
```

Or with conda:

```bash
conda install PyMuPDF Pillow
```

#### Run

```bash
python pdf_crop_tool.py
```

### 📖 User Guide

#### Basic Workflow

1. **Open PDF**: Click "打开PDF" to select a PDF file
2. **Set Default Region**: Drag to select area → Click "设置默认区域" or "添加默认区域"
3. **Edit (Optional)**: Press `Space` for edit mode, `Tab` to switch regions, drag handles to adjust
4. **Set Parameters**: Page range, spacing, paper size
5. **Generate**: Preview or generate final PDF

#### Keyboard Shortcuts

| Key | Function |
|-----|----------|
| `Space` | Toggle edit mode |
| `Tab` | Switch region (edit mode) |
| `Delete` | Delete current region (edit mode) |
| `Enter` | Apply edits to current page |
| `Esc` | Exit edit mode |
| `←` / `→` | Previous/Next page |
| `↑` / `↓` | Scroll up/down |
| `+` / `-` | Zoom in/out |
| `0` | Reset zoom |

### 🎯 Use Cases

- 📝 Extract individual questions from exam papers
- 📊 Extract multiple columns from tables
- 📄 Batch crop similar regions across pages
- 🎨 Handle special layouts on specific pages

### 📦 Dependencies

- **PyMuPDF (fitz)**: PDF rendering and processing
- **Pillow (PIL)**: Image processing and PDF generation
- **tkinter**: GUI framework (built-in)

### 🤝 Contributing

Issues and Pull Requests are welcome!

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

### 📝 Changelog

#### v2.0.0 (2025-01-09)
- ✨ Multi-region support
- ✨ Tab key region switching
- ✨ Delete key to remove regions
- 🎨 Enhanced edit mode visual feedback
- 📦 Refactored data structure

#### v1.0.0
- 🎉 Initial release

### 📄 License

This project is licensed under the MIT License - see [LICENSE](LICENSE) file

### 👨‍💻 Author

Feel free to open issues for questions or suggestions!

### 🙏 Acknowledgments

- PyMuPDF team for excellent PDF processing library
- Pillow team for image processing library
  - 点击"清除当前选区"删除当前页的特殊区域设置

## 使用场景示例

### 场景1：提取书籍正文
如果PDF是扫描的书籍，想要去除页边距和页眉页脚：
1. 打开PDF
2. 在第一页框选正文区域
3. 设置为默认区域
4. 生成PDF

### 场景2：混合内容提取
如果大部分页面格式相同，但有几页有特殊布局（如目录、图表）：
1. 设置默认区域（适用于大部分页面）
2. 逐一处理特殊页面，为它们设置独立区域
3. 设置合适的间距
4. 生成PDF

### 场景3：部分页面提取
只需要提取PDF的某些章节：
1. 设置默认区域
2. 在"页面范围"中输入需要的页码范围
3. 生成PDF

## 注意事项

1. **选区大小**：框选区域时，确保选区足够大（至少10x10像素）
2. **页面坐标**：页面范围输入时使用的是实际页码（从1开始），不是索引
3. **内存使用**：处理大型PDF或大量页面时，可能需要较多内存
4. **输出质量**：程序使用2倍缩放渲染，确保输出清晰
5. **文件保存**：建议保存到不同的文件名，避免覆盖原文件

## 技术特点

- 使用 **PyMuPDF (fitz)** 进行PDF处理，性能优异
- 使用 **Pillow (PIL)** 进行图像处理
- 使用 **Tkinter** 构建跨平台GUI界面
- 支持高DPI显示，适配不同分辨率屏幕
- 实时预览和交互式选区

## 常见问题

**Q: 为什么我的选区没有生效？**  
A: 确保在框选后点击了"设置默认区域"或"设置当前页区域"按钮。

**Q: 如何取消某个特殊页面的设置？**  
A: 跳转到该页面，点击"清除当前选区"按钮，或在右侧列表中选中该页并点击"删除选中"。

**Q: 生成的PDF为什么是图片格式？**  
A: 截取操作本质上是将PDF页面渲染为图像后裁剪，因此输出的PDF包含图像。这样可以确保格式的一致性和可控性。

**Q: 可以同时设置多个默认区域吗？**  
A: 只能有一个默认区域，但可以为多个页面分别设置特殊区域。

## 许可证

本项目仅供学习和个人使用。
