# 贡献指南 (Contributing Guide)

感谢您考虑为 PDF批量截取工具 做出贡献！

## 如何贡献

### 报告Bug

如果您发现了bug，请创建一个Issue并包含以下信息：

- 清晰的标题和描述
- 重现步骤
- 预期行为和实际行为
- 截图（如果适用）
- 系统环境（操作系统、Python版本等）

### 提出新功能

如果您有新功能的想法：

1. 先创建一个Issue讨论该功能
2. 等待维护者反馈
3. 获得同意后再开始实现

### 提交代码

#### 1. Fork并克隆仓库

```bash
git clone https://github.com/your-username/pdf-crop-tool.git
cd pdf-crop-tool
```

#### 2. 创建分支

```bash
git checkout -b feature/your-feature-name
```

分支命名规范：
- `feature/xxx` - 新功能
- `bugfix/xxx` - bug修复
- `docs/xxx` - 文档更新
- `refactor/xxx` - 代码重构

#### 3. 进行更改

- 遵循现有代码风格
- 添加必要的注释
- 更新相关文档
- 测试您的更改

#### 4. 提交更改

```bash
git add .
git commit -m "feat: add amazing feature"
```

提交信息格式：
- `feat:` 新功能
- `fix:` bug修复
- `docs:` 文档更新
- `style:` 代码格式（不影响功能）
- `refactor:` 代码重构
- `test:` 测试相关
- `chore:` 构建过程或辅助工具的变动

#### 5. 推送并创建Pull Request

```bash
git push origin feature/your-feature-name
```

然后在GitHub上创建Pull Request。

### Pull Request指南

- PR标题应清晰描述更改内容
- 在描述中关联相关Issue（如 `Fixes #123`）
- 确保代码通过所有测试
- 更新相关文档
- 保持PR的改动范围合理（一个PR解决一个问题）

### 代码风格

- 使用4个空格缩进
- 遵循PEP 8规范
- 函数和类添加文档字符串
- 变量名使用有意义的名称

### 测试

在提交PR前，请确保：

- 程序能正常启动
- 基本功能正常工作
- 没有明显的错误或警告

### 文档

如果您的更改涉及用户可见的功能：

- 更新 `README.md`
- 更新使用指南
- 添加必要的截图

## 开发环境设置

### 1. 安装依赖

```bash
pip install -r requirements.txt
```

### 2. 运行程序

```bash
python pdf_crop_tool.py
```

### 3. 推荐的开发工具

- IDE: VS Code / PyCharm
- Python版本: 3.7+
- Git版本管理

## 代码审查流程

1. 提交Pull Request
2. 自动检查（如果有CI）
3. 维护者审查代码
4. 根据反馈进行修改
5. 审查通过后合并

## 许可证

通过贡献代码，您同意您的贡献将在MIT许可证下发布。

## 问题？

如有任何问题，请：
- 创建Issue
- 在Pull Request中提问

感谢您的贡献！🎉
