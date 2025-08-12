# MCP Registry API 完整文档

## 📖 文档概述

本文档详细描述了 MCP Registry 的所有 API 接口，包括请求参数、响应格式、错误码和示例代码。

**基础信息**:
- **API 版本**: v0
- **基础 URL**: `http://localhost:8080`
- **内容类型**: `application/json`
- **认证方式**: Bearer Token (JWT)

## 🔐 认证说明

### GitHub OAuth 认证

对于需要认证的接口（如发布服务器），需要在请求头中包含 Bearer Token：

```http
Authorization: Bearer <your_github_token>
```

### 认证流程

1. 通过 GitHub OAuth 获取访问令牌
2. 在请求头中添加 `Authorization: Bearer <token>`
3. 系统自动验证令牌的有效性

## 📋 API 接口列表

### 1. 健康检查接口

#### GET /v0/health

**描述**: 检查 API 服务的健康状态

**请求参数**: 无

**响应示例**:
```json
{
  "status": "ok",
  "github_client_id": "your_github_client_id"
}
```

**响应字段说明**:
| 字段 | 类型 | 描述 |
|------|------|------|
| `status` | string | 服务状态，固定值 "ok" |
| `github_client_id` | string | GitHub OAuth 客户端 ID |

**HTTP 状态码**: 200

---

### 2. 版本检查接口

#### GET /v0/ping

**描述**: 获取 API 版本信息

**请求参数**: 无

**响应示例**:
```json
{
  "status": "ok",
  "version": "0.1.0"
}
```

**响应字段说明**:
| 字段 | 类型 | 描述 |
|------|------|------|
| `status` | string | 服务状态，固定值 "ok" |
| `version` | string | API 版本号 |

**HTTP 状态码**: 200

---

### 3. 服务器列表接口

#### GET /v0/servers

**描述**: 获取已注册的 MCP 服务器列表，支持分页

**查询参数**:
| 参数名 | 类型 | 必需 | 描述 | 示例 |
|--------|------|------|------|------|
| `cursor` | string | 否 | 分页游标（UUID） | `"123e4567-e89b-12d3-a456-426614174000"` |
| `limit` | integer | 否 | 每页数量（1-100，默认30） | `10` |

**请求示例**:
```bash
# 获取第一页，每页10条
curl "http://localhost:8080/v0/servers?limit=10"

# 获取下一页
curl "http://localhost:8080/v0/servers?cursor=123e4567-e89b-12d3-a456-426614174000&limit=10"
```

**响应示例**:
```json
{
  "servers": [
    {
      "id": "00613acb-73e2-4f93-8b96-296df17316c8",
      "name": "io.github.kenjihikmatullah/productboard-mcp",
      "description": "Integrate the Productboard API into agentic workflows via MCP",
      "status": "active",
      "repository": {
        "url": "https://github.com/kenjihikmatullah/productboard-mcp",
        "source": "github",
        "id": "939104710"
      },
      "version_detail": {
        "version": "0.0.1-seed",
        "release_date": "2025-05-16T19:12:44Z",
        "is_latest": true
      },
      "created_at": "2025-05-17T17:34:22.912Z",
      "updated_at": "2025-05-17T17:34:22.912Z"
    }
  ],
  "metadata": {
    "next_cursor": "01129bff-3d65-4e3d-8e82-6f2f269f818c",
    "count": 1
  }
}
```

**响应字段说明**:

**servers 数组**:
| 字段 | 类型 | 描述 |
|------|------|------|
| `id` | string (UUID) | 服务器唯一标识符 |
| `name` | string | 服务器名称（反向DNS格式） |
| `description` | string | 服务器功能描述 |
| `status` | string | 服务器状态（active/deprecated） |
| `repository` | object | 代码仓库信息 |
| `version_detail` | object | 版本详情信息 |
| `created_at` | string (ISO 8601) | 创建时间 |
| `updated_at` | string (ISO 8601) | 更新时间 |

**repository 对象**:
| 字段 | 类型 | 描述 |
|------|------|------|
| `url` | string (URI) | 仓库URL |
| `source` | string | 仓库来源（如：github） |
| `id` | string | 仓库ID |

**version_detail 对象**:
| 字段 | 类型 | 描述 |
|------|------|------|
| `version` | string | 版本号 |
| `release_date` | string (ISO 8601) | 发布日期 |
| `is_latest` | boolean | 是否最新版本 |

**metadata 对象**:
| 字段 | 类型 | 描述 |
|------|------|------|
| `next_cursor` | string (UUID) | 下一页游标 |
| `count` | integer | 当前页记录数 |

**HTTP 状态码**:
- 200: 成功
- 400: 参数错误（无效的游标或限制值）
- 405: 方法不允许

---

### 4. 服务器详情接口

#### GET /v0/servers/{id}

**描述**: 根据 ID 获取特定服务器的详细信息

**路径参数**:
| 参数名 | 类型 | 必需 | 描述 | 示例 |
|--------|------|------|------|------|
| `id` | string (UUID) | 是 | 服务器ID | `"01129bff-3d65-4e3d-8e82-6f2f269f818c"` |

**请求示例**:
```bash
curl "http://localhost:8080/v0/servers/01129bff-3d65-4e3d-8e82-6f2f269f818c"
```

**响应示例**:
```json
{
  "id": "01129bff-3d65-4e3d-8e82-6f2f269f818c",
  "name": "io.github.gongrzhe/redis-mcp-server",
  "description": "A Redis MCP server implementation for interacting with Redis databases. This server enables LLMs to interact with Redis key-value stores through a set of standardized tools.",
  "status": "active",
  "repository": {
    "url": "https://github.com/GongRzhe/REDIS-MCP-Server",
    "source": "github",
    "id": "907849235"
  },
  "version_detail": {
    "version": "0.0.1-seed",
    "release_date": "2025-05-16T19:13:21Z",
    "is_latest": true
  },
  "created_at": "2025-05-17T17:34:22.912Z",
  "updated_at": "2025-05-17T17:34:22.912Z",
  "packages": [
    {
      "registry_name": "docker",
      "name": "@gongrzhe/server-redis-mcp",
      "version": "1.0.0",
      "package_arguments": [
        {
          "description": "Docker image to run",
          "is_required": true,
          "format": "string",
          "value": "mcp/redis",
          "default": "mcp/redis",
          "type": "positional",
          "value_hint": "mcp/redis"
        },
        {
          "description": "Redis server connection string",
          "is_required": true,
          "format": "string",
          "value": "redis://host.docker.internal:6379",
          "default": "redis://host.docker.internal:6379",
          "type": "positional",
          "value_hint": "host.docker.internal:6379"
        }
      ]
    }
  ]
}
```

**响应字段说明**:

除了基础服务器信息外，还包含：

**packages 数组**:
| 字段 | 类型 | 描述 |
|------|------|------|
| `registry_name` | string | 包注册表名称（如：npm、pypi、docker） |
| `name` | string | 包名 |
| `version` | string | 包版本 |
| `runtime_hint` | string | 运行时提示 |
| `runtime_arguments` | array | 运行时参数 |
| `package_arguments` | array | 包参数 |
| `environment_variables` | array | 环境变量 |

**package_arguments 数组**:
| 字段 | 类型 | 描述 |
|------|------|------|
| `description` | string | 参数描述 |
| `is_required` | boolean | 是否必需 |
| `format` | string | 输入格式（string/number/boolean/filepath） |
| `value` | string | 参数值 |
| `default` | string | 默认值 |
| `type` | string | 参数类型（positional/named） |
| `value_hint` | string | 值提示 |
| `is_repeated` | boolean | 是否可重复 |

**HTTP 状态码**:
- 200: 成功
- 400: ID 格式错误
- 404: 服务器未找到
- 405: 方法不允许

---

### 5. 发布服务器接口

#### POST /v0/publish

**描述**: 发布新的 MCP 服务器到注册表

**认证**: 需要 Bearer Token

**请求头**:
```http
Content-Type: application/json
Authorization: Bearer <your_github_token>
```

**请求体**:
```json
{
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
  },
  "packages": [
    {
      "registry_name": "npm",
      "name": "@yourusername/your-server",
      "version": "1.0.0",
      "package_arguments": [
        {
          "description": "Configuration file path",
          "is_required": true,
          "format": "filepath",
          "value": "--config",
          "default": "--config",
          "type": "named",
          "name": "--config",
          "value_hint": "config.json"
        }
      ],
      "environment_variables": [
        {
          "description": "API Key for the service",
          "name": "API_KEY"
        }
      ]
    }
  ]
}
```

**请求字段说明**:

**必需字段**:
| 字段 | 类型 | 描述 |
|------|------|------|
| `name` | string | 服务器名称（反向DNS格式） |
| `description` | string | 服务器描述 |
| `repository` | object | 仓库信息 |
| `version_detail` | object | 版本信息 |

**repository 对象**:
| 字段 | 类型 | 必需 | 描述 |
|------|------|------|------|
| `url` | string (URI) | 是 | 仓库URL |
| `source` | string | 是 | 仓库来源 |
| `id` | string | 是 | 仓库ID |

**version_detail 对象**:
| 字段 | 类型 | 必需 | 描述 |
|------|------|------|------|
| `version` | string | 是 | 版本号 |
| `release_date` | string (ISO 8601) | 是 | 发布日期 |
| `is_latest` | boolean | 是 | 是否最新版本 |

**packages 数组**（可选）:
| 字段 | 类型 | 必需 | 描述 |
|------|------|------|------|
| `registry_name` | string | 是 | 注册表名称 |
| `name` | string | 是 | 包名 |
| `version` | string | 是 | 版本号 |
| `package_arguments` | array | 否 | 包参数 |
| `environment_variables` | array | 否 | 环境变量 |

**响应示例**:

**成功响应** (201):
```json
{
  "message": "Server publication successful",
  "id": "1234567890abcdef12345678"
}
```

**错误响应** (400):
```json
{
  "error": "Name is required"
}
```

**错误响应** (401):
```json
{
  "error": "Authentication is required for publishing"
}
```

**HTTP 状态码**:
- 201: 发布成功
- 400: 请求参数错误
- 401: 认证失败
- 405: 方法不允许
- 500: 服务器内部错误

---

### 6. Swagger 文档接口

#### GET /v0/swagger/

**描述**: 提供 Swagger UI 界面

**请求参数**: 无

**响应**: HTML 页面，重定向到 Swagger UI

**HTTP 状态码**: 302 (重定向)

---

#### GET /v0/swagger/doc.json

**描述**: 提供 OpenAPI 3.0 规范的 JSON 文档

**请求参数**: 无

**响应**: OpenAPI 3.0 规范的 JSON 文档

**HTTP 状态码**: 200

---

### 7. 根路径接口

#### GET /

**描述**: 根路径，自动重定向到 Swagger UI

**请求参数**: 无

**响应**: 重定向到 `/v0/swagger/index.html`

**HTTP 状态码**: 302 (重定向)

## 🔍 数据模型详解

### Server 基础模型

```json
{
  "id": "string (UUID)",
  "name": "string (反向DNS格式)",
  "description": "string",
  "status": "active | deprecated",
  "repository": "Repository 对象",
  "version_detail": "VersionDetail 对象",
  "created_at": "string (ISO 8601)",
  "updated_at": "string (ISO 8601)"
}
```

### ServerDetail 扩展模型

```json
{
  "Server 基础模型",
  "packages": ["Package 对象数组"],
  "remotes": ["Remote 对象数组"]
}
```

### Package 包模型

```json
{
  "registry_name": "string",
  "name": "string",
  "version": "string",
  "runtime_hint": "string (可选)",
  "runtime_arguments": ["Argument 对象数组 (可选)"],
  "package_arguments": ["Argument 对象数组 (可选)"],
  "environment_variables": ["KeyValueInput 对象数组 (可选)"]
}
```

### Argument 参数模型

```json
{
  "description": "string (可选)",
  "is_required": "boolean (默认 false)",
  "format": "string | number | boolean | filepath (默认 string)",
  "value": "string (可选)",
  "is_secret": "boolean (默认 false)",
  "default": "string (可选)",
  "choices": ["string 数组 (可选)"],
  "type": "positional | named",
  "name": "string (named 类型必需)",
  "is_repeated": "boolean (默认 false)",
  "value_hint": "string (可选)"
}
```

## ⚠️ 错误处理

### 错误响应格式

所有错误响应都使用以下格式：

```json
{
  "error": "错误描述信息"
}
```

### 常见错误码

| HTTP 状态码 | 错误类型 | 描述 |
|-------------|----------|------|
| 400 | Bad Request | 请求参数错误 |
| 401 | Unauthorized | 认证失败 |
| 404 | Not Found | 资源未找到 |
| 405 | Method Not Allowed | 请求方法不允许 |
| 500 | Internal Server Error | 服务器内部错误 |

### 错误示例

**400 - 参数错误**:
```json
{
  "error": "Invalid cursor parameter"
}
```

**404 - 服务器未找到**:
```json
{
  "error": "Server not found"
}
```

**500 - 服务器错误**:
```json
{
  "error": "Failed to publish server details"
}
```

## 📊 分页机制

### 游标分页

API 使用基于游标的分页机制，支持大数据集的高效查询。

**分页参数**:
- `cursor`: 分页游标（UUID 格式）
- `limit`: 每页数量（1-100，默认 30）

**分页流程**:
1. 首次请求不包含 `cursor` 参数
2. 响应中包含 `next_cursor` 字段
3. 使用 `next_cursor` 作为 `cursor` 参数请求下一页
4. 当没有 `next_cursor` 时表示已到最后一页

**分页示例**:
```bash
# 第一页
GET /v0/servers?limit=10

# 响应包含 next_cursor
{
  "servers": [...],
  "metadata": {
    "next_cursor": "abc123-def4-5678-9abc-def123456789",
    "count": 10
  }
}

# 下一页
GET /v0/servers?cursor=abc123-def4-5678-9abc-def123456789&limit=10
```

## 🔧 使用示例

### 完整的工作流程示例

#### 1. 检查服务状态
```bash
curl http://localhost:8080/v0/health
```

#### 2. 获取服务器列表
```bash
# 获取前10个服务器
curl "http://localhost:8080/v0/servers?limit=10"

# 获取下一页
curl "http://localhost:8080/v0/servers?cursor=<next_cursor>&limit=10"
```

#### 3. 获取特定服务器详情
```bash
curl "http://localhost:8080/v0/servers/<server_id>"
```

#### 4. 发布新服务器（需要认证）
```bash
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

## 📚 相关资源

- [项目状态报告](../PROJECT_STATUS.md)
- [快速开始指南](../README_QUICK_START.md)
- [架构设计](architecture.md)
- [设计原则](design_principles.md)
- [OpenAPI 规范](../internal/docs/swagger.yaml)

## 🔄 版本历史

- **v0.1.0**: 初始版本，包含基础 CRUD 操作
- **v0.2.0**: 计划添加高级搜索和过滤功能
- **v0.3.0**: 计划添加批量操作和导入导出功能

---

**文档版本**: 1.0.0  
**最后更新**: 2025-08-12  
**API 版本**: v0 