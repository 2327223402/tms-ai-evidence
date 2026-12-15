# 智运运输管理系统（TMS）— 个人模块代码与验收材料

## 项目简介

智运运输管理系统是一款面向物流企业的 SaaS 软件系统，包含车务管理（司机、车辆、车队）、统一认证鉴权与 AI 智能助手等功能，基于 Spring Cloud 微服务架构，帮助物流企业统一管理运输资源、提升协作效率。

完整项目源码：**https://github.com/2327223402/smart-tms**

## 技术架构

Spring Boot · Spring Cloud Gateway · Nacos · OAuth2 · JWT · MyBatis-Plus · MySQL · Redis · Spring AI Alibaba · MCP · EasyExcel

## 核心功能

1. **多智能体路由**：LlmRoutingAgent 识别用户意图后委派通用问答、数据管理双 ReactAgent 协作，路由失败降级保障可用 → `src/tms-j6-ai`
2. **司机查询**：司机列表、详情、导出三接口；LambdaQueryWrapper 实现 13 项动态筛选与企业隔离，嵌套条件组防 OR 越权；批量 IN + Map 组装将 N+1 的 SQL 由 1+2N 降为固定 3 次 → `src/tms-driver-query`
3. **Excel 导出**：EasyExcel 注解式 11 列文件流导出，RFC 5987 中文文件名，先缓冲后输出保证失败返回 JSON 错误 → `src/tms-driver-query`

## 源码目录

| 目录 | 说明 |
|---|---|
| src/tms-j6-ai | AI 智能助手模块完整源码：智能体路由（RouterAgent/DataAgent/GeneralAgent）、MCP 工具聚合、DashScope 接入 |
| src/tms-driver-query | 司机查询三接口摘录：Controller / Service / Mapper / XML / DTO / Query / Entity 全套文件 |

## 接口清单（验收验证 4 个，全部 200 OK）

| # | 方法 | 路径 | 说明 |
|---|---|---|---|
| 1 | GET | /ai/agents | 智能体列表（智能路由/通用助手/数据管理/地图服务） |
| 2 | GET | /ai/tools | MCP 聚合工具列表 |
| 3 | POST | /ai/chat | 通用聊天助手（参数：message, userId） |
| 4 | POST | /ai/smart | 智能路由助手（意图识别 + 智能体委派） |

## 验收材料清单

| 文件 | 说明 |
|---|---|
| 验收演示录屏.mp4 | 55 秒演示：服务启动状态 → 4 个接口逐个调用 → 真实返回结果 |
| 接口截图1-智能体列表与工具.png | /ai/agents 与 /ai/tools 调用结果 |
| 接口截图2-聊天与智能路由.png | /ai/chat 与 /ai/smart 真实 AI 回答 |
| 接口响应报文.md | 4 个接口完整请求/响应报文（自证材料） |
| swagger-api-docs.json | Knife4j 导出的 OpenAPI 3.0 规范，可一键导入 Apifox |
| demo-api.ps1 | 演示脚本（可重复执行复现验收过程） |

## 验收时间

2026-12-14
