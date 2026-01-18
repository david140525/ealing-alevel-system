#!/bin/bash

# 英领A-Level成绩查询系统 GitHub 仓库初始化脚本
# Ealing A-Level Grade Management System - GitHub Repo Setup

echo "============================================"
echo "GitHub 仓库初始化脚本"
echo "============================================"
echo ""

# 设置变量
REPO_NAME="ealing-alevel-system"
GITHUB_USER="david140525"
REPO_URL="https://github.com/${GITHUB_USER}/${REPO_NAME}. git"

echo "📦 项目信息"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "仓库名: ${REPO_NAME}"
echo "GitHub用户: ${GITHUB_USER}"
echo "仓库地址: ${REPO_URL}"
echo ""

# 第1步: 创建本地仓库目录
echo "第1步: 创建本地仓库目录"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
mkdir -p ${REPO_NAME}
cd ${REPO_NAME}
echo "✓ 已创建目录:  $(pwd)"
echo ""

# 第2步: 初始化Git仓库
echo "第2步: 初始化Git仓库"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
git init
git config user.name "${GITHUB_USER}"
git config user.email "your-email@example.com"
echo "✓ Git仓库已初始化"
echo ""

# 第3步: 创建目录结构
echo "第3步: 创建目录结构"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
mkdir -p . github/workflows
mkdir -p . github/ISSUE_TEMPLATE
mkdir -p docs
mkdir -p scripts
mkdir -p includes
mkdir -p student
mkdir -p teacher
mkdir -p admin
mkdir -p api
mkdir -p assets/css
mkdir -p assets/js
mkdir -p assets/images
mkdir -p uploads
mkdir -p logs
mkdir -p tests

echo "✓ 目录结构已创建"
echo ""

# 第4步: 创建 . gitignore
echo "第4步: 创建 .gitignore"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
cat > .gitignore << 'EOF'
# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Logs
logs/
*. log
npm-debug.log*

# Dependency
vendor/
node_modules/

# Uploads
uploads/*
!uploads/.htaccess

# Environment
.env
.env.local
.env.*. local

# Temp
temp/
*.tmp

# Config (keep examples)
config.local.php
EOF

echo "✓ .gitignore 已创建"
echo ""

# 第5步: 创建 .env. example
echo "第5步:  创建 .env.example"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
cat > .env.example << 'EOF'
# Database Configuration
DB_HOST=localhost
DB_NAME=ealing_alevel
DB_USER=root
DB_PASS=root
DB_CHARSET=utf8mb4

# Application Configuration
APP_NAME="Ealing A-Level Grade Management System"
APP_URL=http://localhost/ealing-alevel-system/
APP_ENV=development
APP_DEBUG=true

# Session
SESSION_LIFETIME=3600
SESSION_COOKIE_SECURE=false

# Upload
MAX_UPLOAD_SIZE=10485760
EOF

echo "✓ .env.example 已创建"
echo ""

# 第6步: 创建主文档
echo "第6步: 创建主文档"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
cat > README.md << 'EOF'
# 英领Alevel成绩查询系统

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![PHP Version](https://img.shields.io/badge/php-%3E%3D7.4-blue.svg)](https://www.php.net)
[![MySQL](https://img.shields.io/badge/mysql-%3E%3D5.7-blue.svg)](https://www.mysql.com)

一个专为英领国际学校(Ealing International School)开发的A-Level成绩管理系统。

## 功能特性

- ✅ 三角色登录系统（学生、教师、管理员）
- ✅ UMS分数系统支持
- ✅ A* 等级自动计算
- ✅ Cash-in组合计算引擎
- ✅ CSV/Excel批量导入
- ✅ PDF报告导出
- ✅ 成绩统计分析
- ✅ 权限控制与审计

## 快速开始

### 环境要求
- PHP 7.4+
- MySQL 5.7+
- Apache/Nginx
- PhpStudy 或其他PHP集成环境

### 安装

1. **克隆仓库**
```bash
git clone https://github.com/david140525/ealing-alevel-system.git
cd ealing-alevel-system