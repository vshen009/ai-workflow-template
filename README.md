# AI Workflow Template

> 标准化的 AI 辅助开发工作流程，适用于 Claude Code / GitHub Copilot / Cursor 等 AI 编程工具

## 📋 简介

这套模板提供了一套完整的 AI 协作开发规范，包括：

- **工作流程**：AI 协作的标准步骤和规则
- **任务管理**：任务简报模板
- **代码审查**：审查清单
- **决策记录**：架构决策记录（ADR）
- **提示词模板**：给不同 AI 工具的指令模板

## 🚀 快速开始

### 方法 1：一键初始化（推荐）

```bash
curl -s https://raw.githubusercontent.com/vshen009/ai-workflow-template/main/init.sh | bash
```

### 方法 2：手动复制

```bash
# 克隆模板仓库
git clone https://github.com/vshen009/ai-workflow-template.git temp

# 复制 .ai 文件夹到你的项目
cp -r temp/.ai ./

# 清理临时文件
rm -rf temp
```

### 方法 3：使用 GitHub Template

1. 访问 [ai-workflow-template](https://github.com/vshen009/ai-workflow-template)
2. 点击 "Use this template" 创建新仓库
3. 克隆新仓库到本地

## 📁 文件结构

```
.ai/
├── workflow.md          # AI 协作工作流程（核心）
├── task-brief.md        # 任务简报模板
├── review-checklist.md  # 代码审查清单
├── decisions.md         # 架构决策记录（ADR）
└── prompts/
    ├── codex.txt        # GitHub Copilot 指令模板
    └── claude.txt       # Claude Code 指令模板
```

## 📖 使用指南

### 1. 工作流程（workflow.md）

定义了 AI 协作的核心流程：

```
1. Claude 写任务简报 → task-brief.md
2. Codex 按简报实现代码
3. 运行测试和类型检查
4. Claude 用清单审查代码
5. Codex 修复阻塞性问题
6. Claude 写 PR 描述和风险评估
```

**适用场景**：
- 新功能开发
- Bug 修复
- 代码重构
- 架构调整

### 2. 任务简报（task-brief.md）

每次开发任务前，先让 AI 填写任务简报：

```markdown
## 任务目标
[简洁描述要做什么]

## 技术方案
[实现思路和步骤]

## 影响范围
[可能影响哪些模块/文件]

## 验收标准
[如何验证任务完成]
```

### 3. 代码审查清单（review-checklist.md）

提交代码前，逐项检查：

- ✅ 代码符合规范
- ✅ 测试通过
- ✅ 无明显 bug
- ✅ Git message 规范
- ⚠️ 项目特定检查项

### 4. 决策记录（decisions.md）

记录重要的架构和技术决策（ADR 格式）：

```markdown
### 001: 使用 SQLite 作为数据库

**日期**：2025-01-XX
**背景**：需要存储和去重数据
**决策**：使用 SQLite 而非 PostgreSQL
**后果**：
  ✅ 简单可靠，无需额外服务
  ⚠️ 不适合高并发写入
```

### 5. 提示词模板（prompts/）

#### codex.txt
给 GitHub Copilot 的短指令模板，适合快速生成代码片段。

#### claude.txt
给 Claude Code 的长指令模板，包含完整的项目上下文和任务描述。

## 🎯 最佳实践

### ✅ 推荐做法

1. **每个项目都初始化 .ai 文件夹**
2. **每次任务先写 task-brief.md**
3. **重要决策记录到 decisions.md**
4. **提交前用 review-checklist.md 检查**
5. **定期更新 prompts 模板**

### ❌ 避免做法

1. 不要跳过任务简报直接写代码
2. 不要让 AI 修改超出任务范围的代码
3. 不要忘记记录重要决策
4. 不要提交未经验证的代码

## 🔧 自定义

根据项目特点，你可以修改：

1. **review-checklist.md**：添加项目特定的检查项
2. **prompts/claude.txt**：添加项目上下文（技术栈、规范等）
3. **decisions.md**：添加初始的架构决策示例

## 📚 相关资源

- [Claude Code 官方文档](https://docs.anthropic.com/claude-code)
- [ADR 记录规范](https://adr.github.io/)
- [GitHub Copilot 最佳实践](https://docs.github.com/en/copilot)

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可

MIT License

---

**Created by**: Vincent
**Last updated**: 2026-02-02
