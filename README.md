# 🚀 MCP Registry

[![Go Version](https://img.shields.io/badge/Go-1.24+-blue.svg)](https://golang.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Active-brightgreen.svg)](PROJECT_STATUS.md)

**Model Context Protocol (MCP) 服务器注册表** - 一个用于管理和发现 MCP 服务器的完整解决方案。

## 🌟 项目特色

- 🔍 **服务器发现**: 支持分页查询的 MCP 服务器列表
- 📝 **服务器管理**: 完整的 CRUD 操作和版本管理
- 🔐 **认证系统**: GitHub OAuth 集成，安全的发布流程
- 📚 **API 文档**: 完整的 Swagger UI 和 OpenAPI 3.0 规范
- 🗄️ **数据存储**: MongoDB 支持，自动导入种子数据
- 🐳 **容器化**: Docker 支持，一键部署
- 🧪 **测试覆盖**: 完整的测试脚本和集成测试

## 🚀 快速开始

### 1. 克隆项目
```bash
git clone <repository-url>
cd registry-main
```

### 2. 启动服务
```bash
# 构建并启动所有服务
docker compose up --build -d

# 检查服务状态
docker compose ps
```

### 3. 访问服务
- **API 服务**: http://localhost:8080
- **Swagger UI**: http://localhost:8080/v0/swagger/
- **健康检查**: http://localhost:8080/v0/health

### 4. 测试 API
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

## 🔧 技术架构

### 🏗️ 系统架构
- **分层架构设计**: 清晰的职责分离
- **模块化组件**: 可扩展的服务接口
- **RESTful API**: 标准的 HTTP 接口设计

### 🗄️ 数据存储
- **MongoDB**: 生产环境数据存储
- **内存数据库**: 开发环境快速启动
- **自动数据导入**: 种子数据自动加载

### 🐳 部署支持
- **Docker 容器化**: 一致的运行环境
- **Docker Compose**: 本地开发环境
- **Kubernetes 就绪**: 生产环境部署

## 📚 完整文档

### 📖 文档导航
- **[📚 文档目录索引](DOCUMENTATION_INDEX.md)** - 快速查找所有文档
- **[📊 项目状态报告](PROJECT_STATUS.md)** - 实时项目状态
- **[🚀 快速开始指南](README_QUICK_START.md)** - 详细部署步骤

### 🔧 技术文档
- **[🏗️ 架构设计](docs/architecture.md)** - 系统架构和技术设计
- **[🎯 设计原则](docs/design_principles.md)** - 项目设计理念
- **[❓ FAQ](docs/faq.md)** - 常见问题解答

### 📚 API 文档
- **[🔌 API 完整文档](docs/API_DOCUMENTATION.md)** - 所有接口的详细说明
- **[📊 数据模型参考](docs/DATA_MODELS.md)** - 数据结构定义
- **[📖 文档索引](docs/README.md)** - 文档导航和快速查找

### 🧪 测试和开发
- **[🧪 API 测试脚本](scripts/test_all_endpoints.sh)** - 完整的 API 测试
- **[🔧 集成测试](tests/integration/)** - 端到端测试指南
- **[📋 Makefile](Makefile)** - 构建和测试命令

## 🎯 使用场景

### 🔍 服务器发现
```bash
# 获取服务器列表
curl "http://localhost:8080/v0/servers?limit=10"

# 获取特定服务器详情
curl "http://localhost:8080/v0/servers/{server_id}"
```

### 📝 服务器发布
```bash
# 发布新服务器（需要认证）
curl -X POST http://localhost:8080/v0/publish \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer <your_token>" \
  -d '{
    "name": "io.github.yourusername/your-server",
    "description": "Your server description",
    "repository": {
      "url": "https://github.com/yourusername/your-server",
      "source": "github",
      "id": "123456789"
    },
    "version_detail": {
      "version": "1.0.0",
      "release_date": "2025-08-12T06:00:00Z",
      "is_latest": true
    }
  }'
```

### 📊 系统监控
```bash
# 健康检查
curl http://localhost:8080/v0/health

# 版本信息
curl http://localhost:8080/v0/ping
```

## 🔧 开发指南

### 🛠️ 环境要求
- **Go**: 1.24.0+
- **Docker**: 20.10+
- **Docker Compose**: 2.0+
- **MongoDB**: 5.0+ (可选，支持内存数据库)

### 🚀 本地开发
```bash
# 构建应用
make build

# 运行测试
make test-all

# 代码检查
make lint

# 验证数据
make validate
```

### 🐳 Docker 开发
```bash
# 启动开发环境
make dev-compose

# 查看日志
docker compose logs registry

# 停止服务
docker compose down
```

## 📊 项目状态

### 🟢 当前状态
- **系统状态**: 正常运行
- **服务器数量**: 396 个 MCP 服务器
- **API 版本**: v0
- **数据状态**: 种子数据已导入

### 📈 性能指标
- **API 响应时间**: < 100ms
- **数据库连接**: 稳定
- **内存使用**: 正常
- **容器状态**: 健康

### 🔄 最近更新
- **最后部署**: 2025-08-12 14:40
- **数据导入**: 396 个服务器成功导入
- **API 测试**: 所有端点测试通过
- **文档更新**: 完整文档体系创建完成

## 🤝 贡献指南

### 🎯 贡献方式
1. **报告问题**: 在 GitHub 上创建 Issue
2. **功能建议**: 使用 GitHub Discussions
3. **代码贡献**: 提交 Pull Request
4. **文档改进**: 完善和翻译文档

### 🔧 开发流程
1. Fork 项目仓库
2. 创建功能分支
3. 提交代码变更
4. 创建 Pull Request

### 📋 贡献要求
- 遵循项目代码规范
- 添加必要的测试
- 更新相关文档
- 通过 CI/CD 检查

## 📞 获取帮助

### 🆘 常见问题
- 查看 [FAQ](docs/faq.md) 文档
- 搜索 GitHub Issues
- 检查项目 Wiki

### 💬 社区支持
- **GitHub Issues**: 技术问题和功能请求
- **GitHub Discussions**: 社区讨论和问答
- **项目 Wiki**: 详细的使用指南

### 📧 联系方式
- **项目维护**: 通过 GitHub 联系维护者
- **技术支持**: 创建 GitHub Issue
- **功能建议**: 使用 GitHub Discussions

## 📄 许可证

本项目采用 MIT 许可证，详见 [LICENSE](LICENSE) 文件。

## 🙏 致谢

感谢所有为 MCP Registry 项目做出贡献的开发者和用户！

---

## 🎯 下一步

- 🚀 **[快速开始](README_QUICK_START.md)** - 立即部署和体验
- 📊 **[查看状态](PROJECT_STATUS.md)** - 了解项目运行情况
- 📚 **[浏览文档](DOCUMENTATION_INDEX.md)** - 查找需要的文档
- 🔌 **[API 文档](docs/API_DOCUMENTATION.md)** - 开始 API 集成

---

**项目版本**: v0.1.0-dev  
**文档版本**: 1.0.0  
**最后更新**: 2025-08-12  
**维护状态**: 🟢 活跃维护中

> 💡 **提示**: 建议新用户从 [快速开始指南](README_QUICK_START.md) 开始，开发者可以直接查看 [API 完整文档](docs/API_DOCUMENTATION.md)。
