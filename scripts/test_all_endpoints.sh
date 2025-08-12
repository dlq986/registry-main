#!/bin/bash

# MCP Registry API 测试脚本
# 测试所有可用的 API 端点

BASE_URL="http://localhost:8080"
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "🚀 开始测试 MCP Registry API 端点..."
echo "=================================="

# 测试健康检查端点
echo -e "\n${YELLOW}1. 测试健康检查端点${NC}"
echo "GET /v0/health"
response=$(curl -s -w "%{http_code}" "$BASE_URL/v0/health")
http_code="${response: -3}"
body="${response%???}"
if [ "$http_code" = "200" ]; then
    echo -e "${GREEN}✅ 健康检查通过${NC}"
    echo "响应: $body"
else
    echo -e "${RED}❌ 健康检查失败 (HTTP $http_code)${NC}"
fi

# 测试 ping 端点
echo -e "\n${YELLOW}2. 测试 ping 端点${NC}"
echo "GET /v0/ping"
response=$(curl -s -w "%{http_code}" "$BASE_URL/v0/ping")
http_code="${response: -3}"
body="${response%???}"
if [ "$http_code" = "200" ]; then
    echo -e "${GREEN}✅ Ping 端点正常${NC}"
    echo "响应: $body"
else
    echo -e "${RED}❌ Ping 端点失败 (HTTP $http_code)${NC}"
fi

# 测试服务器列表端点
echo -e "\n${YELLOW}3. 测试服务器列表端点${NC}"
echo "GET /v0/servers?limit=2"
response=$(curl -s -w "%{http_code}" "$BASE_URL/v0/servers?limit=2")
http_code="${response: -3}"
body="${response%???}"
if [ "$http_code" = "200" ]; then
    echo -e "${GREEN}✅ 服务器列表端点正常${NC}"
    server_count=$(echo "$body" | grep -o '"count":[0-9]*' | cut -d: -f2)
    echo "返回服务器数量: $server_count"
else
    echo -e "${RED}❌ 服务器列表端点失败 (HTTP $http_code)${NC}"
fi

# 测试服务器详情端点
echo -e "\n${YELLOW}4. 测试服务器详情端点${NC}"
echo "GET /v0/servers/{id}"
# 先获取一个服务器 ID
server_id=$(curl -s "$BASE_URL/v0/servers?limit=1" | grep -o '"id":"[^"]*"' | head -1 | cut -d'"' -f4)
if [ -n "$server_id" ]; then
    echo "使用服务器 ID: $server_id"
    response=$(curl -s -w "%{http_code}" "$BASE_URL/v0/servers/$server_id")
    http_code="${response: -3}"
    body="${response%???}"
    if [ "$http_code" = "200" ]; then
        echo -e "${GREEN}✅ 服务器详情端点正常${NC}"
        server_name=$(echo "$body" | grep -o '"name":"[^"]*"' | cut -d'"' -f4)
        echo "服务器名称: $server_name"
    else
        echo -e "${RED}❌ 服务器详情端点失败 (HTTP $http_code)${NC}"
    fi
else
    echo -e "${RED}❌ 无法获取服务器 ID${NC}"
fi

# 测试 Swagger 文档端点
echo -e "\n${YELLOW}5. 测试 Swagger 文档端点${NC}"
echo "GET /v0/swagger/doc.json"
response=$(curl -s -w "%{http_code}" "$BASE_URL/v0/swagger/doc.json")
http_code="${response: -3}"
if [ "$http_code" = "200" ]; then
    echo -e "${GREEN}✅ Swagger 文档端点正常${NC}"
else
    echo -e "${RED}❌ Swagger 文档端点失败 (HTTP $http_code)${NC}"
fi

# 测试根路径重定向
echo -e "\n${YELLOW}6. 测试根路径重定向${NC}"
echo "GET /"
response=$(curl -s -w "%{http_code}" "$BASE_URL/")
http_code="${response: -3}"
if [ "$http_code" = "302" ]; then
    echo -e "${GREEN}✅ 根路径重定向正常${NC}"
else
    echo -e "${RED}❌ 根路径重定向失败 (HTTP $http_code)${NC}"
fi

# 测试分页功能
echo -e "\n${YELLOW}7. 测试分页功能${NC}"
echo "GET /v0/servers?limit=1"
response=$(curl -s "$BASE_URL/v0/servers?limit=1")
next_cursor=$(echo "$response" | grep -o '"next_cursor":"[^"]*"' | cut -d'"' -f4)
if [ -n "$next_cursor" ]; then
    echo -e "${GREEN}✅ 分页功能正常${NC}"
    echo "下一页游标: $next_cursor"
    
    # 测试使用游标获取下一页
    echo "使用游标获取下一页..."
    next_response=$(curl -s "$BASE_URL/v0/servers?cursor=$next_cursor&limit=1")
    next_count=$(echo "$next_response" | grep -o '"count":[0-9]*' | cut -d: -f2)
    if [ "$next_count" = "1" ]; then
        echo -e "${GREEN}✅ 游标分页正常${NC}"
    else
        echo -e "${RED}❌ 游标分页失败${NC}"
    fi
else
    echo -e "${RED}❌ 分页功能异常${NC}"
fi

echo -e "\n=================================="
echo -e "${GREEN}🎉 API 测试完成！${NC}"
echo -e "访问 http://localhost:8080 查看 Swagger UI"
echo -e "访问 http://localhost:8080/v0/servers 查看服务器列表" 