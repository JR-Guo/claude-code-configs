#!/bin/bash

# Claude Code Interactive Config Setup
# 交互式配置生成器

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Arrays to store selections
ALLOW_RULES=()
ASK_RULES=()
DENY_RULES=()

# Function to ask user for each rule
ask_rule() {
    local rule="$1"
    local description="$2"
    local default="$3"  # allow, ask, deny, skip

    echo ""
    echo -e "${BLUE}Rule:${NC} $rule"
    echo -e "${YELLOW}Description:${NC} $description"
    echo ""
    echo "  [a] allow  - 自动通过 / Auto-approve"
    echo "  [k] ask    - 每次确认 / Ask every time"
    echo "  [d] deny   - 禁止执行 / Block"
    echo "  [s] skip   - 跳过 / Skip"
    echo ""

    if [ -n "$default" ]; then
        echo -e "  Default: ${GREEN}$default${NC} (press Enter)"
    fi

    read -p "  Your choice [a/k/d/s]: " choice

    # Use default if empty
    if [ -z "$choice" ] && [ -n "$default" ]; then
        case "$default" in
            allow) choice="a" ;;
            ask) choice="k" ;;
            deny) choice="d" ;;
            skip) choice="s" ;;
        esac
    fi

    case "$choice" in
        a|A) ALLOW_RULES+=("$rule") && echo -e "  ${GREEN}✓ Added to allow${NC}" ;;
        k|K) ASK_RULES+=("$rule") && echo -e "  ${YELLOW}✓ Added to ask${NC}" ;;
        d|D) DENY_RULES+=("$rule") && echo -e "  ${RED}✓ Added to deny${NC}" ;;
        s|S) echo -e "  Skipped" ;;
        *) echo -e "  Skipped (invalid input)" ;;
    esac
}

# Function to generate JSON
generate_json() {
    local output="$1"

    echo "{" > "$output"
    echo '  "permissions": {' >> "$output"

    # Allow rules
    echo '    "allow": [' >> "$output"
    for i in "${!ALLOW_RULES[@]}"; do
        if [ $i -eq $((${#ALLOW_RULES[@]}-1)) ]; then
            echo "      \"${ALLOW_RULES[$i]}\"" >> "$output"
        else
            echo "      \"${ALLOW_RULES[$i]}\"," >> "$output"
        fi
    done
    echo '    ],' >> "$output"

    # Deny rules
    echo '    "deny": [' >> "$output"
    for i in "${!DENY_RULES[@]}"; do
        if [ $i -eq $((${#DENY_RULES[@]}-1)) ]; then
            echo "      \"${DENY_RULES[$i]}\"" >> "$output"
        else
            echo "      \"${DENY_RULES[$i]}\"," >> "$output"
        fi
    done
    echo '    ],' >> "$output"

    # Ask rules
    echo '    "ask": [' >> "$output"
    for i in "${!ASK_RULES[@]}"; do
        if [ $i -eq $((${#ASK_RULES[@]}-1)) ]; then
            echo "      \"${ASK_RULES[$i]}\"" >> "$output"
        else
            echo "      \"${ASK_RULES[$i]}\"," >> "$output"
        fi
    done
    echo '    ]' >> "$output"

    echo '  }' >> "$output"
    echo "}" >> "$output"
}

# Main script
clear
echo "╔════════════════════════════════════════════════════════════╗"
echo "║     Claude Code Interactive Config Setup                   ║"
echo "║     Claude Code 交互式权限配置                              ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "For each rule, choose:"
echo "  [a] allow  - Auto-approve (no confirmation)"
echo "  [k] ask    - Ask for confirmation each time"
echo "  [d] deny   - Block completely"
echo "  [s] skip   - Don't include this rule"
echo ""
echo "对于每条规则，选择："
echo "  [a] allow  - 自动通过（无需确认）"
echo "  [k] ask    - 每次询问确认"
echo "  [d] deny   - 完全禁止"
echo "  [s] skip   - 不包含此规则"
echo ""
read -p "Press Enter to start / 按回车开始..."

# ═══════════════════════════════════════════════════════════════
# SECTION: File Reading / 文件读取
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  FILE READING / 文件读取"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Read(**)" "Read all files / 读取所有文件" "allow"
ask_rule "Grep(**)" "Search file contents / 搜索文件内容" "allow"
ask_rule "Glob(**)" "Find files by pattern / 按模式查找文件" "allow"

# ═══════════════════════════════════════════════════════════════
# SECTION: Sensitive Files / 敏感文件
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  SENSITIVE FILES / 敏感文件"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Read(.env)" "Read .env file / 读取 .env 文件" "ask"
ask_rule "Read(.env.*)" "Read .env.* files / 读取 .env.* 文件" "ask"
ask_rule "Read(**/.env)" "Read nested .env files / 读取嵌套 .env 文件" "ask"
ask_rule "Read(~/.ssh/**)" "Read SSH keys / 读取 SSH 密钥" "ask"
ask_rule "Read(~/.aws/**)" "Read AWS credentials / 读取 AWS 凭证" "ask"
ask_rule "Read(**/*credential*)" "Read credential files / 读取凭证文件" "ask"
ask_rule "Read(**/*secret*)" "Read secret files / 读取秘密文件" "ask"
ask_rule "Read(**/*.key)" "Read key files / 读取密钥文件" "ask"
ask_rule "Read(**/*.pem)" "Read PEM files / 读取 PEM 文件" "ask"

# ═══════════════════════════════════════════════════════════════
# SECTION: Git Commands / Git 命令
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  GIT COMMANDS / Git 命令"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Bash(git status:*)" "git status" "allow"
ask_rule "Bash(git diff:*)" "git diff" "allow"
ask_rule "Bash(git log:*)" "git log" "allow"
ask_rule "Bash(git branch:*)" "git branch" "allow"
ask_rule "Bash(git add:*)" "git add" "allow"
ask_rule "Bash(git commit:*)" "git commit" "allow"
ask_rule "Bash(git checkout:*)" "git checkout" "allow"
ask_rule "Bash(git stash:*)" "git stash" "allow"
ask_rule "Bash(git fetch:*)" "git fetch" "allow"
ask_rule "Bash(git pull:*)" "git pull" "allow"
ask_rule "Bash(git clone:*)" "git clone" "allow"
ask_rule "Bash(git push:*)" "git push (推送到远程)" "ask"
ask_rule "Bash(git push --force:*)" "git push --force (强制推送)" "ask"
ask_rule "Bash(git reset --hard:*)" "git reset --hard (重置)" "ask"
ask_rule "Bash(git rebase:*)" "git rebase" "ask"

# ═══════════════════════════════════════════════════════════════
# SECTION: Node.js / npm
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  NODE.JS / npm"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Bash(npm run:*)" "npm run scripts / npm 运行脚本" "allow"
ask_rule "Bash(npm test:*)" "npm test / npm 测试" "allow"
ask_rule "Bash(npm install:*)" "npm install / npm 安装依赖" "allow"
ask_rule "Bash(npx:*)" "npx commands / npx 命令" "allow"
ask_rule "Bash(yarn:*)" "yarn commands / yarn 命令" "allow"
ask_rule "Bash(pnpm:*)" "pnpm commands / pnpm 命令" "allow"
ask_rule "Bash(npm publish:*)" "npm publish (发布包)" "ask"

# ═══════════════════════════════════════════════════════════════
# SECTION: Python
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  PYTHON"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Bash(python:*)" "python commands / python 命令" "allow"
ask_rule "Bash(python3:*)" "python3 commands / python3 命令" "allow"
ask_rule "Bash(pip install:*)" "pip install / pip 安装" "allow"
ask_rule "Bash(pip3 install:*)" "pip3 install / pip3 安装" "allow"
ask_rule "Bash(pytest:*)" "pytest / 测试" "allow"
ask_rule "Bash(uv:*)" "uv package manager / uv 包管理器" "allow"
ask_rule "Bash(conda:*)" "conda commands / conda 命令" "allow"
ask_rule "Bash(jupyter:*)" "jupyter notebook" "allow"

# ═══════════════════════════════════════════════════════════════
# SECTION: ML/AI Tools / 机器学习工具
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  ML/AI TOOLS / 机器学习工具"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Bash(torchrun:*)" "torchrun (distributed training)" "allow"
ask_rule "Bash(accelerate:*)" "HuggingFace accelerate" "allow"
ask_rule "Bash(deepspeed:*)" "DeepSpeed launcher" "allow"
ask_rule "Bash(wandb:*)" "Weights & Biases" "allow"
ask_rule "Bash(mlflow:*)" "MLflow" "allow"
ask_rule "Bash(tensorboard:*)" "TensorBoard" "allow"
ask_rule "Bash(huggingface-cli:*)" "HuggingFace CLI" "allow"
ask_rule "Bash(kaggle:*)" "Kaggle CLI" "allow"

# ═══════════════════════════════════════════════════════════════
# SECTION: System Commands / 系统命令
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  SYSTEM COMMANDS / 系统命令"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Bash(ls:*)" "ls (list files)" "allow"
ask_rule "Bash(pwd:*)" "pwd (print directory)" "allow"
ask_rule "Bash(cat:*)" "cat (print file)" "allow"
ask_rule "Bash(head:*)" "head (first lines)" "allow"
ask_rule "Bash(tail:*)" "tail (last lines)" "allow"
ask_rule "Bash(tree:*)" "tree (directory tree)" "allow"
ask_rule "Bash(find:*)" "find (search files)" "allow"
ask_rule "Bash(mkdir:*)" "mkdir (create directory)" "allow"
ask_rule "Bash(cp:*)" "cp (copy files)" "allow"
ask_rule "Bash(mv:*)" "mv (move files)" "allow"
ask_rule "Bash(rm:*)" "rm (remove files)" "ask"
ask_rule "Bash(rm -rf:*)" "rm -rf (recursive force delete)" "ask"
ask_rule "Bash(chmod:*)" "chmod (change permissions)" "ask"
ask_rule "Bash(sudo:*)" "sudo (superuser)" "ask"

# ═══════════════════════════════════════════════════════════════
# SECTION: Docker / 容器
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  DOCKER / 容器"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Bash(docker:*)" "docker commands / docker 命令" "allow"
ask_rule "Bash(docker-compose:*)" "docker-compose" "allow"

# ═══════════════════════════════════════════════════════════════
# SECTION: Cloud Storage / 云存储
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  CLOUD STORAGE / 云存储"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Bash(aws s3 cp:*)" "aws s3 cp (copy)" "allow"
ask_rule "Bash(aws s3 sync:*)" "aws s3 sync (sync)" "allow"
ask_rule "Bash(aws s3 ls:*)" "aws s3 ls (list)" "allow"
ask_rule "Bash(aws s3 rm:*)" "aws s3 rm (delete)" "ask"
ask_rule "Bash(gsutil:*)" "Google Cloud gsutil" "allow"
ask_rule "Bash(gcloud:*)" "Google Cloud CLI" "allow"

# ═══════════════════════════════════════════════════════════════
# SECTION: Network / 网络
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  NETWORK / 网络"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Bash(curl:*)" "curl (HTTP requests)" "allow"
ask_rule "Bash(wget:*)" "wget (download files)" "allow"
ask_rule "WebSearch" "Web search / 网络搜索" "allow"
ask_rule "WebFetch" "Fetch web pages / 获取网页" "allow"

# ═══════════════════════════════════════════════════════════════
# SECTION: Dangerous Commands / 危险命令
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  DANGEROUS COMMANDS / 危险命令 (recommend: deny)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

ask_rule "Bash(rm -rf /:*)" "rm -rf / (delete root)" "deny"
ask_rule "Bash(dd if=:*)" "dd (disk operations)" "deny"
ask_rule "Bash(mkfs:*)" "mkfs (format disk)" "deny"

# ═══════════════════════════════════════════════════════════════
# Generate output
# ═══════════════════════════════════════════════════════════════
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  GENERATING CONFIG / 生成配置"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Ask for output location
echo "Where to save the config? / 保存配置到哪里？"
echo ""
echo "  [1] .claude/settings.json (current project / 当前项目)"
echo "  [2] ~/.claude/settings.json (global / 全局)"
echo "  [3] Custom path / 自定义路径"
echo ""
read -p "  Your choice [1/2/3]: " output_choice

case "$output_choice" in
    1)
        mkdir -p .claude
        OUTPUT_FILE=".claude/settings.json"
        ;;
    2)
        mkdir -p ~/.claude
        OUTPUT_FILE="$HOME/.claude/settings.json"
        ;;
    3)
        read -p "  Enter path: " OUTPUT_FILE
        mkdir -p "$(dirname "$OUTPUT_FILE")"
        ;;
    *)
        mkdir -p .claude
        OUTPUT_FILE=".claude/settings.json"
        ;;
esac

generate_json "$OUTPUT_FILE"

echo ""
echo -e "${GREEN}✓ Config saved to: $OUTPUT_FILE${NC}"
echo ""
echo "Summary / 总结:"
echo -e "  Allow rules: ${GREEN}${#ALLOW_RULES[@]}${NC}"
echo -e "  Ask rules:   ${YELLOW}${#ASK_RULES[@]}${NC}"
echo -e "  Deny rules:  ${RED}${#DENY_RULES[@]}${NC}"
echo ""
echo "Done! / 完成！"
