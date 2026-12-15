# TMS AI 智能助手模块 - 验收材料

## 项目背景

智运运输管理系统（TMS）是面向物流企业的 SaaS 系统，本仓库为该系统中 **AI 智能助手模块（tms-j6-ai）** 的独立跑通验收材料。

- 微服务：tms-j6-ai（端口 8085，上下文路径 /ai）
- 技术栈：Spring Boot / Spring Cloud Alibaba（Nacos）/ Spring AI Alibaba（DashScope）/ MCP 分布式工具聚合 / 多智能体协作
- 依赖服务：Nacos 3.1（配置中心+注册中心）、tms-mcp-gateway（MCP 工具网关）

## 模块能力

- **多智能体路由**：LlmRoutingAgent 识别用户意图后委派给通用问答 / 数据管理智能体，路由失败自动降级
- **通用聊天助手**：基于 DashScope DeepSeek-V4.1-Flash 大模型，支持多轮上下文
- **MCP 工具聚合**：通过 Nacos 服务发现聚合分布式 MCP Server 工具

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

## 源码目录

| 目录 | 说明 |
|---|---|
| src/tms-j6-ai | AI 智能助手模块（多智能体 + MCP 聚合 + Spring AI Alibaba），完整源码 |
| src/tms-driver-query | 司机查询三接口摘录：司机列表（13 项动态筛选 + 企业隔离 + 嵌套条件组防 OR 越权）、司机详情、司机导出（批量 IN + Map 组装将 N+1 由 1+2N 降为固定 3 次 SQL）；含 controller/service/mapper/XML/DTO/entity 全套文件 |

## 验收时间

2026-12-14
