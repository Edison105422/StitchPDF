# 项目结构说明

```
PDF批量截取/
│
├── pdf_crop_tool.py          # 主程序文件
├── requirements.txt          # Python依赖列表
│
├── README.md                 # 项目说明（中英双语）
├── LICENSE                   # MIT许可证
├── CHANGELOG.md              # 更新日志
├── CONTRIBUTING.md           # 贡献指南
├── 多选区功能说明.md         # 详细功能说明
│
├── .gitignore               # Git忽略规则
├── init-git.ps1             # Windows Git初始化脚本
├── push-to-github.ps1       # Windows Git推送脚本
├── init-git.sh              # Linux/macOS Git初始化脚本
├── push-to-github.sh        # Linux/macOS Git推送脚本
│
├── .github/                 # GitHub配置
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.md    # Bug报告模板
│   │   └── feature_request.md # 功能请求模板
│   └── pull_request_template.md # PR模板
│
└── screenshots/             # 截图文件夹
    ├── README.md            # 截图说明
    ├── main.png             # 主界面截图（待添加）
    ├── edit_mode.png        # 编辑模式截图（待添加）
    └── multi_regions.png    # 多选区截图（待添加）
```

## 文件说明

### 核心文件

#### pdf_crop_tool.py
- **用途**: 主程序文件，包含所有功能实现
- **大小**: ~1300行代码
- **主要类**: PDFCropTool
- **依赖**: PyMuPDF, Pillow, tkinter

#### requirements.txt
- **用途**: 列出所有Python依赖包
- **内容**: PyMuPDF==1.23.8, Pillow==10.1.0

### 文档文件

#### README.md
- **用途**: 项目主页，中英双语
- **包含**: 功能介绍、安装说明、使用指南、快捷键列表、应用场景

#### LICENSE
- **用途**: MIT开源许可证
- **说明**: 允许自由使用、修改和分发

#### CHANGELOG.md
- **用途**: 记录所有版本的更新内容
- **格式**: 遵循 Keep a Changelog 规范

#### CONTRIBUTING.md
- **用途**: 贡献者指南
- **包含**: 如何报告Bug、提出功能、提交代码

#### 多选区功能说明.md
- **用途**: 详细的功能使用说明
- **内容**: 多选区功能的详细介绍和使用方法

### GitHub配置

#### .github/ISSUE_TEMPLATE/
- **bug_report.md**: Bug报告模板，帮助用户规范地报告问题
- **feature_request.md**: 功能请求模板，收集用户需求

#### .github/pull_request_template.md
- **用途**: PR模板，规范代码提交流程
- **包含**: 变更说明、测试清单、检查项

### 脚本文件

#### init-git.ps1 / init-git.sh
- **用途**: 初始化Git仓库
- **功能**: 
  - 初始化Git
  - 添加所有文件
  - 创建初始提交
  - 显示后续步骤

#### push-to-github.ps1 / push-to-github.sh
- **用途**: 推送到GitHub
- **功能**:
  - 添加远程仓库
  - 切换到main分支
  - 推送代码

### 其他文件

#### .gitignore
- **用途**: 指定Git忽略的文件
- **忽略内容**:
  - Python缓存文件 (__pycache__, *.pyc)
  - 虚拟环境 (venv/, env/)
  - IDE配置 (.vscode/, .idea/)
  - 测试PDF文件
  - 系统文件 (.DS_Store)

#### screenshots/
- **用途**: 存放README中使用的截图
- **需要**: 3张主要功能截图
- **格式**: PNG，高分辨率

## 开发说明

### 代码结构

```python
class PDFCropTool:
    def __init__(self, root)              # 初始化
    def setup_ui(self)                    # 创建UI
    def render_page(self)                 # 渲染PDF页面
    def update_display(self)              # 更新显示
    def toggle_edit_mode(self, event)     # 切换编辑模式
    def switch_crop_box(self, event)      # 切换选区（Tab键）
    def delete_current_crop(self, event)  # 删除选区（Delete键）
    def collect_cropped_images(self)      # 收集截取图像
    def paginate_images(self, ...)        # 智能分页
    def generate_pdf(self)                # 生成PDF
    # ... 更多方法
```

### 数据结构

- `default_crop_boxes`: List[Tuple] - 默认选区列表
- `crop_boxes`: Dict[int, List[Tuple]] - 特殊页面选区
- `temp_crop_boxes`: List[Tuple] - 编辑模式临时选区
- `current_crop_index`: int - 当前编辑的选区索引

### 坐标系统

- PDF坐标: (x0, y0, x1, y1) - 左上角到右下角
- 显示坐标: 根据zoom_level转换
- 基础缩放: 2.0x（用于高质量渲染）

## 版本管理

### 版本号规则
- 主版本号.次版本号.修订号
- 例如: 2.0.0

### 提交信息格式
- feat: 新功能
- fix: Bug修复
- docs: 文档更新
- style: 代码格式
- refactor: 重构
- test: 测试
- chore: 构建/工具

## 发布流程

1. 更新 CHANGELOG.md
2. 更新版本号
3. 创建Git tag
4. 推送到GitHub
5. 创建GitHub Release
6. 上传可执行文件（可选）

## 贡献者

查看 GitHub Contributors 页面获取完整贡献者列表。

## 许可证

MIT License - 详见 LICENSE 文件
