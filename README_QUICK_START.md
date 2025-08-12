# MCP Registry - 快速开始指南

## 🚀 项目简介

**MCP Registry** 是一个用于管理和发现 Model Context Protocol (MCP) 服务器的注册表服务。它提供了一个完整的 REST API 来发布、查询和管理 MCP 服务器元数据。

## ✨ 主要特性

- 🔍 **服务器发现**: 支持分页查询的服务器列表
- 📝 **服务器详情**: 获取特定服务器的完整信息
- 🔐 **认证系统**: 支持 GitHub OAuth 认证
- 📚 **API 文档**: 完整的 Swagger/OpenAPI 文档
- 🗄️ **数据存储**: MongoDB 支持，自动导入种子数据
- 🐳 **容器化**: 完整的 Docker 支持
- 📊 **健康监控**: 系统状态检查

## 🏃‍♂️ 快速开始

### 1. 克隆项目
```bash
git clone <repository-url>
cd registry-main
```

### 2. 启动服务
```bash
# 构建并启动所有服务
docker compose up --build -d

# 查看服务状态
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

## 📋 API 端点

| 端点 | 方法 | 描述 |
|------|------|------|
| `/v0/health` | GET | 健康检查 |
| `/v0/ping` | GET | 版本检查 |
| `/v0/servers` | GET | 服务器列表（分页） |
| `/v0/servers/{id}` | GET | 服务器详情 |
| `/v0/publish` | POST | 发布服务器 |
| `/v0/swagger/` | GET | Swagger UI |

## 🔧 配置

### 环境变量
```bash
# 数据库配置
MCP_REGISTRY_DATABASE_TYPE=mongodb
MCP_REGISTRY_DATABASE_URL=mongodb://mongodb:27017
MCP_REGISTRY_DATABASE_NAME=mcp-registry
MCP_REGISTRY_COLLECTION_NAME=servers_v2

# 种子数据
MCP_REGISTRY_SEED_FROM=/app/data/seed.json

# GitHub OAuth (可选)
MCP_REGISTRY_GITHUB_CLIENT_ID=your_client_id
MCP_REGISTRY_GITHUB_CLIENT_SECRET=your_client_secret
```

## 📊 当前状态

- **系统状态**: 🟢 正常运行
- **服务器数量**: 396 个 MCP 服务器
- **数据库**: MongoDB (运行中)
- **API 服务**: Registry API (运行中)

## 🛠️ 开发

### 构建应用
```bash
make build
```

### 运行测试
```bash
make test-all
```

### 代码检查
```bash
make lint
make validate
```

## 📚 更多信息

- [项目状态报告](PROJECT_STATUS.md)
- [架构设计](docs/architecture.md)
- [设计原则](docs/design_principles.md)
- [API 文档](internal/docs/swagger.yaml)

## 🆘 故障排除

### 常见问题

1. **服务无法启动**
   ```bash
   docker compose up --build -d
   ```

2. **API 无响应**
   ```bash
   docker compose ps
   curl http://localhost:8080/v0/health
   ```

3. **查看日志**
   ```bash
   docker compose logs registry
   docker compose logs mongodb
   ```

## 📞 支持

- **项目仓库**: [MCP Registry](https://github.com/modelcontextprotocol/registry)
- **文档**: [项目文档](docs/)
- **问题反馈**: GitHub Issues

---

**版本**: v0.1.0-dev  
**状态**: 🟢 系统正常运行 