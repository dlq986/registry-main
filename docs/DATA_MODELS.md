# MCP Registry 数据模型参考

## 📖 文档概述

本文档详细描述了 MCP Registry 中使用的所有数据模型，包括字段定义、数据类型、约束条件和示例数据。

## 🏗️ 数据模型架构

### 核心实体关系

```
Server (基础服务器信息)
├── Repository (代码仓库信息)
├── VersionDetail (版本详情)
└── ServerDetail (扩展服务器信息)
    ├── Packages (包信息数组)
    └── Remotes (远程连接数组)
        ├── Package (包详情)
        │   ├── Arguments (参数数组)
        │   └── EnvironmentVariables (环境变量数组)
        └── Remote (远程连接)
            └── Headers (HTTP头信息)
```

## 📋 详细数据模型

### 1. Server 基础模型

**描述**: 表示 MCP 服务器的基础信息

**字段定义**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `id` | string (UUID) | 是 | 服务器唯一标识符 | `"01129bff-3d65-4e3d-8e82-6f2f269f818c"` |
| `name` | string | 是 | 服务器名称（反向DNS格式） | `"io.github.gongrzhe/redis-mcp-server"` |
| `description` | string | 是 | 服务器功能描述 | `"A Redis MCP server implementation..."` |
| `status` | ServerStatus | 否 | 服务器生命周期状态 | `"active"` |
| `repository` | Repository | 是 | 代码仓库信息 | 见 Repository 模型 |
| `version_detail` | VersionDetail | 是 | 版本详情信息 | 见 VersionDetail 模型 |
| `created_at` | string (ISO 8601) | 否 | 创建时间 | `"2025-05-17T17:34:22.912Z"` |
| `updated_at` | string (ISO 8601) | 否 | 更新时间 | `"2025-05-17T17:34:22.912Z"` |

**完整示例**:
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
  "updated_at": "2025-05-17T17:34:22.912Z"
}
```

---

### 2. Repository 模型

**描述**: 表示代码仓库的元数据信息

**字段定义**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `url` | string (URI) | 是 | 仓库的完整URL | `"https://github.com/GongRzhe/REDIS-MCP-Server"` |
| `source` | string | 是 | 仓库托管服务 | `"github"` |
| `id` | string | 是 | 仓库的唯一标识符 | `"907849235"` |

**完整示例**:
```json
{
  "url": "https://github.com/GongRzhe/REDIS-MCP-Server",
  "source": "github",
  "id": "907849235"
}
```

**支持的仓库源**:
- `github`: GitHub 仓库
- `gitlab`: GitLab 仓库
- `bitbucket`: Bitbucket 仓库
- `gitea`: Gitea 仓库

---

### 3. VersionDetail 模型

**描述**: 表示 MCP 服务器的版本信息

**字段定义**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `version` | string | 是 | 版本号（语义化版本） | `"0.0.1-seed"` |
| `release_date` | string (ISO 8601) | 是 | 发布日期 | `"2025-05-16T19:13:21Z"` |
| `is_latest` | boolean | 是 | 是否为最新版本 | `true` |

**完整示例**:
```json
{
  "version": "0.0.1-seed",
  "release_date": "2025-05-16T19:13:21Z",
  "is_latest": true
}
```

**版本号格式**:
- 标准语义化版本: `1.0.0`
- 预发布版本: `1.0.0-alpha.1`
- 种子版本: `0.0.1-seed`
- 开发版本: `1.0.0-dev`

---

### 4. ServerDetail 模型

**描述**: 扩展的服务器信息，包含包和远程连接详情

**继承关系**: 继承自 Server 模型

**额外字段**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `packages` | Package[] | 否 | 包信息数组 | 见 Package 模型 |
| `remotes` | Remote[] | 否 | 远程连接数组 | 见 Remote 模型 |

**完整示例**:
```json
{
  "id": "01129bff-3d65-4e3d-8e82-6f2f269f818c",
  "name": "io.github.gongrzhe/redis-mcp-server",
  "description": "A Redis MCP server implementation...",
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
        }
      ]
    }
  ],
  "remotes": [
    {
      "transport_type": "sse",
      "url": "https://mcp-redis.example.com/sse",
      "headers": [
        {
          "name": "Authorization",
          "description": "Bearer token for authentication"
        }
      ]
    }
  ]
}
```

---

### 5. Package 模型

**描述**: 表示 MCP 服务器的包信息

**字段定义**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `registry_name` | string | 是 | 包注册表名称 | `"npm"`, `"pypi"`, `"docker"` |
| `name` | string | 是 | 包在注册表中的名称 | `"@gongrzhe/server-redis-mcp"` |
| `version` | string | 是 | 包版本号 | `"1.0.0"` |
| `runtime_hint` | string | 否 | 运行时提示 | `"npx"`, `"docker"`, `"python"` |
| `runtime_arguments` | Argument[] | 否 | 运行时参数数组 | 见 Argument 模型 |
| `package_arguments` | Argument[] | 否 | 包参数数组 | 见 Argument 模型 |
| `environment_variables` | KeyValueInput[] | 否 | 环境变量数组 | 见 KeyValueInput 模型 |

**完整示例**:
```json
{
  "registry_name": "docker",
  "name": "@gongrzhe/server-redis-mcp",
  "version": "1.0.0",
  "runtime_hint": "docker",
  "runtime_arguments": [
    {
      "description": "Docker run command",
      "is_required": true,
      "format": "string",
      "value": "run",
      "default": "run",
      "type": "positional",
      "value_hint": "run"
    }
  ],
  "package_arguments": [
    {
      "description": "Docker image to run",
      "is_required": true,
      "format": "string",
      "value": "mcp/redis",
      "default": "mcp/redis",
      "type": "positional",
      "value_hint": "mcp/redis"
    }
  ],
  "environment_variables": [
    {
      "description": "Redis connection string",
      "name": "REDIS_URL",
      "is_required": true,
      "format": "string",
      "value": "redis://localhost:6379"
    }
  ]
}
```

**支持的注册表类型**:
- `npm`: Node.js 包管理器
- `pypi`: Python 包索引
- `docker`: Docker Hub
- `nuget`: .NET 包管理器
- `maven`: Java Maven 仓库
- `cargo`: Rust Cargo 包管理器

---

### 6. Argument 模型

**描述**: 表示命令行参数或输入参数

**字段定义**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `description` | string | 否 | 参数描述 | `"Configuration file path"` |
| `is_required` | boolean | 否 | 是否必需（默认 false） | `true` |
| `format` | Format | 否 | 输入格式（默认 string） | `"filepath"` |
| `value` | string | 否 | 参数值 | `"--config"` |
| `is_secret` | boolean | 否 | 是否敏感信息（默认 false） | `true` |
| `default` | string | 否 | 默认值 | `"config.json"` |
| `choices` | string[] | 否 | 可选值列表 | `["json", "yaml", "toml"]` |
| `type` | ArgumentType | 是 | 参数类型 | `"named"` |
| `name` | string | 否 | 参数名（named 类型必需） | `"--config"` |
| `is_repeated` | boolean | 否 | 是否可重复（默认 false） | `false` |
| `value_hint` | string | 否 | 值提示 | `"config.json"` |

**完整示例**:

**位置参数 (Positional)**:
```json
{
  "description": "Configuration file path",
  "is_required": true,
  "format": "filepath",
  "type": "positional",
  "value_hint": "config.json"
}
```

**命名参数 (Named)**:
```json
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
```

**支持的格式类型**:
- `string`: 字符串
- `number`: 数字
- `boolean`: 布尔值
- `filepath`: 文件路径

**参数类型**:
- `positional`: 位置参数
- `named`: 命名参数（如 --flag）

---

### 7. KeyValueInput 模型

**描述**: 表示键值对输入，用于环境变量和HTTP头

**继承关系**: 继承自 InputWithVariables 模型

**字段定义**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `name` | string | 是 | 键名 | `"API_KEY"` |
| `description` | string | 否 | 描述 | `"API Key for authentication"` |
| `is_required` | boolean | 否 | 是否必需 | `true` |
| `format` | Format | 否 | 输入格式 | `"string"` |
| `value` | string | 否 | 值 | `"your_api_key"` |
| `is_secret` | boolean | 否 | 是否敏感信息 | `true` |
| `default` | string | 否 | 默认值 | `""` |
| `choices` | string[] | 否 | 可选值列表 | `[]` |

**完整示例**:
```json
{
  "name": "API_KEY",
  "description": "API Key for authentication",
  "is_required": true,
  "format": "string",
  "is_secret": true,
  "default": ""
}
```

---

### 8. Remote 模型

**描述**: 表示远程连接配置

**字段定义**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `transport_type` | TransportType | 是 | 传输协议类型 | `"sse"` |
| `url` | string (URI) | 是 | 远程服务器URL | `"https://mcp-redis.example.com/sse"` |
| `headers` | Input[] | 否 | HTTP头信息数组 | 见 Input 模型 |

**完整示例**:
```json
{
  "transport_type": "sse",
  "url": "https://mcp-redis.example.com/sse",
  "headers": [
    {
      "name": "Authorization",
      "description": "Bearer token for authentication",
      "is_required": true,
      "format": "string",
      "is_secret": true
    }
  ]
}
```

**支持的传输类型**:
- `streamable`: 流式传输
- `sse`: Server-Sent Events

---

### 9. Input 模型

**描述**: 基础输入模型

**字段定义**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `description` | string | 否 | 输入描述 | `"API Key for authentication"` |
| `is_required` | boolean | 否 | 是否必需（默认 false） | `true` |
| `format` | Format | 否 | 输入格式（默认 string） | `"string"` |
| `value` | string | 否 | 输入值 | `"your_api_key"` |
| `is_secret` | boolean | 否 | 是否敏感信息（默认 false） | `true` |
| `default` | string | 否 | 默认值 | `""` |
| `choices` | string[] | 否 | 可选值列表 | `[]` |
| `template` | string | 否 | 模板字符串 | `"Bearer {token}"` |
| `properties` | map[string]Input | 否 | 嵌套属性 | `{}` |

**完整示例**:
```json
{
  "description": "API Key for authentication",
  "is_required": true,
  "format": "string",
  "is_secret": true,
  "default": "",
  "template": "Bearer {token}"
}
```

---

### 10. InputWithVariables 模型

**描述**: 支持变量的输入模型

**继承关系**: 继承自 Input 模型

**额外字段**:

| 字段名 | 类型 | 必需 | 描述 | 示例值 |
|--------|------|------|------|--------|
| `variables` | map[string]Input | 否 | 变量映射 | 见示例 |

**完整示例**:
```json
{
  "description": "Database connection string",
  "is_required": true,
  "format": "string",
  "template": "postgresql://{username}:{password}@{host}:{port}/{database}",
  "variables": {
    "username": {
      "description": "Database username",
      "is_required": true,
      "format": "string"
    },
    "password": {
      "description": "Database password",
      "is_required": true,
      "format": "string",
      "is_secret": true
    },
    "host": {
      "description": "Database host",
      "is_required": true,
      "format": "string",
      "default": "localhost"
    },
    "port": {
      "description": "Database port",
      "is_required": true,
      "format": "number",
      "default": "5432"
    },
    "database": {
      "description": "Database name",
      "is_required": true,
      "format": "string"
    }
  }
}
```

---

## 🔄 枚举类型定义

### ServerStatus

```go
type ServerStatus string

const (
    ServerStatusActive     ServerStatus = "active"     // 活跃状态
    ServerStatusDeprecated ServerStatus = "deprecated" // 已弃用
)
```

### AuthMethod

```go
type AuthMethod string

const (
    AuthMethodGitHub AuthMethod = "github" // GitHub OAuth认证
    AuthMethodNone   AuthMethod = "none"   // 无认证
)
```

### Format

```go
type Format string

const (
    FormatString   Format = "string"    // 字符串
    FormatNumber   Format = "number"    // 数字
    FormatBoolean  Format = "boolean"   // 布尔值
    FormatFilePath Format = "file_path" // 文件路径
)
```

### ArgumentType

```go
type ArgumentType string

const (
    ArgumentTypePositional ArgumentType = "positional" // 位置参数
    ArgumentTypeNamed      ArgumentType = "named"      // 命名参数
)
```

### TransportType

```go
type TransportType string

const (
    TransportTypeStreamable TransportType = "streamable" // 流式传输
    TransportTypeSSE        TransportType = "sse"        // Server-Sent Events
)
```

---

## 📊 数据验证规则

### 字段验证

| 字段 | 验证规则 |
|------|----------|
| `id` | 必须是有效的 UUID v4 格式 |
| `name` | 必须是反向DNS格式（如：io.github.username/server） |
| `url` | 必须是有效的 URI 格式 |
| `version` | 建议使用语义化版本格式 |
| `release_date` | 必须是有效的 ISO 8601 日期时间格式 |
| `limit` | 必须是 1-100 之间的整数 |

### 业务规则

1. **服务器名称唯一性**: 在同一版本下，服务器名称必须唯一
2. **版本管理**: 每个服务器可以有多个版本，但只有一个最新版本
3. **认证要求**: 发布服务器需要有效的 GitHub 认证
4. **数据完整性**: 必需字段不能为空

---

## 🔧 数据导入导出

### 种子数据格式

种子数据使用 JSON 格式，包含服务器数组：

```json
[
  {
    "id": "uuid",
    "name": "io.github.username/server",
    "description": "Server description",
    "repository": {...},
    "version_detail": {...},
    "packages": [...]
  }
]
```

### 数据导出

支持通过 API 导出数据：

```bash
# 导出所有服务器
curl "http://localhost:8080/v0/servers?limit=1000" > servers.json

# 导出特定服务器
curl "http://localhost:8080/v0/servers/{id}" > server.json
```

---

## 📚 相关文档

- [API 完整文档](API_DOCUMENTATION.md)
- [项目状态报告](../PROJECT_STATUS.md)
- [快速开始指南](../README_QUICK_START.md)
- [架构设计](architecture.md)
- [设计原则](design_principles.md)

---

**文档版本**: 1.0.0  
**最后更新**: 2025-08-12  
**数据模型版本**: v0 