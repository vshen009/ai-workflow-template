#!/bin/bash

# AI Workflow Template 初始化脚本
# 用途：在当前项目中快速复制 .ai 文件夹结构

set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# 检查是否在 Git 仓库中
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    print_warning "当前目录不是 Git 仓库，建议先运行: git init"
fi

# 检查 .ai 文件夹是否已存在
if [ -d ".ai" ]; then
    print_warning ".ai 文件夹已存在"
    read -p "是否覆盖？(y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_info "操作已取消"
        exit 0
    fi
    rm -rf .ai
fi

# 创建 .ai 文件夹结构
print_info "正在创建 .ai 文件夹结构..."

mkdir -p .ai/prompts

# 创建 workflow.md
cat > .ai/workflow.md << 'EOF'
# AI Pair Workflow (Codex + Claude)

## Roles
- Claude: plan, constraints, architecture, review, docs
- Codex: implement, produce diff, fix build/test issues

## Steps
1) Claude writes ai/task-brief.md
2) Codex implements strictly per ai/task-brief.md (plan -> diff -> apply)
3) Run: lint + tests + build/typecheck
4) Claude reviews diff using ai/review-checklist.md
5) Codex fixes blockers only
6) Claude writes PR description + risk + rollback

## Hard rules
- No scope creep
- No drive-by formatting
- Every change must be verifiable (tests/logs)
EOF

# 创建 task-brief.md
cat > .ai/task-brief.md << 'EOF'
# 任务简报

## 当前任务

**日期**：[自动填充]
**任务**：[任务描述]

## 背景

[任务背景和上下文]

## 技术方案

[实现思路和步骤]

## 影响范围

[可能影响的模块/文件]

## 验收标准

[如何验证任务完成]

## 待办事项

- [ ] [待办事项 1]
- [ ] [待办事项 2]
EOF

# 创建 review-checklist.md
cat > .ai/review-checklist.md << 'EOF'
# 代码审查清单

## 提交前检查

- [ ] 代码符合项目规范
- [ ] 所有文件已保存
- [ ] 测试通过
- [ ] Git commit message 规范
- [ ] 分支策略正确（未直接提交到 main）

## 代码质量

- [ ] 无明显 bug
- [ ] 适当的错误处理
- [ ] 代码可读性良好
- [ ] 遵循现有代码风格

## 项目特定检查

- [ ] [添加项目特定的检查项]
- [ ] [例如：数据库迁移已测试]
- [ ] [例如：环境变量配置正确]

---
*本清单应定期更新，确保覆盖项目特定需求*
EOF

# 创建 decisions.md
cat > .ai/decisions.md << 'EOF'
# 架构决策记录 (ADR)

## 决策记录格式

每个决策记录应包含：

1. **日期**：决策日期
2. **背景**：为什么需要做这个决策
3. **决策**：具体做了什么决定
4. **后果**：带来的影响（正面和负面）

---

## 示例

### 001: [决策标题]

**日期**：YYYY-MM-DD
**状态**：已采纳 / 已废弃

**背景**：
- [问题描述]
- [约束条件]

**决策**：
[具体决策内容]

**后果**：
- ✅ [正面影响 1]
- ✅ [正面影响 2]
- ⚠️ [潜在负面影响]

---

*本文件由 AI 维护，记录重要架构决策*
EOF

# 创建 prompts/codex.txt
cat > .ai/prompts/codex.txt << 'EOF'
# Codex 短指令模板

## 常用指令

### 代码生成
```
创建一个 [功能描述] 函数，使用 [语言/框架]
```

### 代码修复
```
修复以下代码中的 [问题描述]
```

### 代码重构
```
重构 [代码片段]，使其更 [可读/高效/简洁]
```

### 测试编写
```
为 [函数/类] 编写单元测试
```
EOF

# 创建 prompts/claude.txt
cat > .ai/prompts/claude.txt << 'EOF'
# Claude 长指令模板

## 项目上下文

你正在协助开发 [项目名称] 项目。

### 项目特点
- 语言：[主要编程语言]
- 框架：[使用的框架]
- 部署：[部署方式]
- 团队规范：[特殊规范]

### 工作流程
1. [步骤 1]
2. [步骤 2]
3. [步骤 3]

### 核心模块
- [模块 1]：[功能描述]
- [模块 2]：[功能描述]
- [模块 3]：[功能描述]

## 任务指令模板

### 新功能开发
```
请实现 [功能描述]：
1. 分析需求并设计方案
2. 遵循现有代码风格
3. 确保向后兼容
4. 更新相关文档
```

### Bug 修复
```
请修复 [问题描述]：
1. 定位问题根源
2. 提供最小化修复方案
3. 添加必要的错误处理
4. 测试验证修复效果
```

### 代码审查
```
请审查以下代码：
- 检查代码质量和安全性
- 确保符合项目规范
- 提供改进建议
```

## 注意事项

- 优先解释而非仅执行代码
- 避免过度工程化
- 重要决策记录到 decisions.md
EOF

print_success ".ai 文件夹结构创建完成！"

# 显示结构
echo ""
print_info "已创建以下文件："
echo ""
ls -lh .ai/
echo ""

# 提示下一步
print_info "下一步："
echo "  1. 根据项目特点修改 .ai/prompts/claude.txt"
echo "  2. 在 .ai/review-checklist.md 添加项目特定检查项"
echo "  3. 在 .ai/decisions.md 记录初始架构决策"
echo ""
print_success "初始化完成！开始使用 AI 辅助开发吧 🚀"
