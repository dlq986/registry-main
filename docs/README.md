# MCP Registry 项目文档

## 📖 文档概述

欢迎使用 MCP Registry 项目文档！本文档集合包含了项目的完整技术文档、API 参考、架构设计和使用指南。

## 🗂️ 文档目录

### 📋 项目概览
- **[项目状态报告](../PROJECT_STATUS.md)** - 项目当前状态和运行情况
- **[快速开始指南](../README_QUICK_START.md)** - 快速上手和部署指南

### 🔧 技术文档
- **[架构设计](architecture.md)** - 系统架构和技术设计
- **[设计原则](design_principles.md)** - 项目设计理念和约束条件
- **[FAQ](faq.md)** - 常见问题解答

### 📚 API 文档
- **[API 完整文档](API_DOCUMENTATION.md)** - 完整的 API 接口文档
- **[数据模型参考](DATA_MODELS.md)** - 详细的数据结构和模型定义
- **[OpenAPI 规范](../internal/docs/swagger.yaml)** - OpenAPI 3.0 规范文件

### 🚀 开发指南
- **[服务器规范](../docs/server-json/)** - MCP 服务器规范文档
- **[服务器注册表 API](../docs/server-registry-api/)** - 服务器注册表 API 规范

### 🧪 测试和验证
- **[集成测试](../tests/integration/)** - 集成测试指南
- **[测试脚本](../scripts/)** - 测试和验证脚本

## 🎯 快速导航

### 新用户入门
1. 阅读 [快速开始指南](../README_QUICK_START.md)
2. 查看 [项目状态报告](../PROJECT_STATUS.md)
3. 了解 [架构设计](architecture.md)

### 开发者参考
1. 查看 [API 完整文档](API_DOCUMENTATION.md)
2. 参考 [数据模型参考](DATA_MODELS.md)
3. 阅读 [设计原则](design_principles.md)

### API 集成
1. 使用 [API 完整文档](API_DOCUMENTATION.md) 了解接口
2. 参考 [OpenAPI 规范](../internal/docs/swagger.yaml)
3. 查看 [数据模型参考](DATA_MODELS.md) 了解数据结构

## 🔍 文档特点

### 📖 完整性
- 覆盖所有 API 接口和参数
- 详细的数据模型定义
- 完整的示例代码

### 🎯 实用性
- 即用即查的 API 参考
- 真实的数据示例
- 常见使用场景说明

### 🔄 维护性
- 结构化的文档组织
- 版本化的内容管理
- 自动化的文档生成

## 📊 项目信息

| 项目信息 | 详情 |
|----------|------|
| **项目名称** | MCP Registry |
| **项目描述** | Model Context Protocol 服务器注册表 |
| **技术栈** | Go, MongoDB, Docker |
| **API 版本** | v0 |
| **文档版本** | 1.0.0 |
| **最后更新** | 2025-08-12 |

## 🚀 快速开始

### 1. 启动服务
```bash
# 克隆项目
git clone <repository-url>
cd registry-main

# 启动服务
docker compose up --build -d

# 检查状态
docker compose ps
```

### 2. 访问服务
- **API 服务**: http://localhost:8080
- **Swagger UI**: http://localhost:8080/v0/swagger/
- **健康检查**: http://localhost:8080/v0/health

### 3. 测试 API
```bash
# 运行完整测试
./scripts/test_all_endpoints.sh

# 手动测试
curl http://localhost:8080/v0/health
curl "http://localhost:8080/v0/servers?limit=3"
```

## 📋 核心功能

### 🔍 服务器发现
- 支持分页的服务器列表查询
- 基于游标的高效分页机制
- 灵活的查询参数支持

### 📝 服务器管理
- 完整的服务器 CRUD 操作
- 版本管理和生命周期控制
- 包信息和依赖管理

### 🔐 认证系统
- GitHub OAuth 集成
- Bearer Token 认证
- 安全的发布流程

### 📚 API 文档
- 完整的 Swagger UI 支持
- OpenAPI 3.0 规范
- 交互式 API 测试

## 🔧 技术特性

### 🏗️ 架构设计
- 分层架构设计
- 模块化组件结构
- 可扩展的服务接口

### 🗄️ 数据存储
- MongoDB 支持
- 内存数据库（开发环境）
- 自动数据导入

### 🐳 部署支持
- Docker 容器化
- Docker Compose 编排
- Kubernetes 就绪

### 🧪 测试覆盖
- 单元测试
- 集成测试
- API 测试脚本

## 📚 学习路径

### 🥇 初学者
1. **了解概念**: 阅读 [设计原则](design_principles.md)
2. **快速体验**: 按照 [快速开始指南](../README_QUICK_START.md) 部署
3. **查看状态**: 了解 [项目状态报告](../PROJECT_STATUS.md)

### 🥈 开发者
1. **深入架构**: 学习 [架构设计](architecture.md)
2. **API 集成**: 参考 [API 完整文档](API_DOCUMENTATION.md)
3. **数据模型**: 理解 [数据模型参考](DATA_MODELS.md)

### 🥉 高级用户
1. **自定义开发**: 基于现有架构扩展功能
2. **性能优化**: 分析系统瓶颈和优化点
3. **贡献代码**: 参与项目开发和维护

## 🔄 文档维护

### 📝 更新频率
- **API 文档**: 随代码变更实时更新
- **架构文档**: 重大变更时更新
- **示例代码**: 定期验证和更新

### 🐛 问题反馈
如果您发现文档中的问题或有改进建议，请：
1. 在 GitHub 上创建 Issue
2. 提供具体的文档位置和问题描述
3. 建议的改进方案

### 🤝 贡献指南
欢迎贡献文档改进：
1. Fork 项目仓库
2. 创建功能分支
3. 提交 Pull Request

## 📞 获取帮助

### 🆘 常见问题
- 查看 [FAQ](faq.md) 文档
- 搜索 GitHub Issues
- 检查项目 Wiki

### 💬 社区支持
- **GitHub Issues**: 技术问题和功能请求
- **GitHub Discussions**: 社区讨论和问答
- **项目 Wiki**: 详细的使用指南

### 📧 联系方式
- **项目维护者**: 通过 GitHub 联系
- **技术支持**: 创建 GitHub Issue
- **功能建议**: 使用 GitHub Discussions

## 📄 许可证

本项目采用 MIT 许可证，详见 [LICENSE](../LICENSE) 文件。

---

**文档版本**: 1.0.0  
**最后更新**: 2025-08-12  
**维护状态**: 🟢 活跃维护中

> 💡 **提示**: 建议将本文档作为项目的入口点，根据您的需求选择合适的文档进行阅读。
