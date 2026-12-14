$host.UI.RawUI.WindowTitle = "TMS-AI-Module-Demo"
$ErrorActionPreference = 'Stop'
$base = "http://127.0.0.1:8085/ai"
Clear-Host
Write-Host ""
Write-Host "   ============================================================   " -ForegroundColor Cyan
Write-Host "      TMS 智能运输管理系统 - AI 智能助手模块 接口验证演示         " -ForegroundColor White
Write-Host "   ============================================================   " -ForegroundColor Cyan
Write-Host ""
Write-Host "   微服务: tms-j6-ai     端口: 8085     上下文路径: /ai" -ForegroundColor DarkCyan
Write-Host "   技术栈: Spring Boot / Spring Cloud Alibaba / Nacos / MCP / Spring AI" -ForegroundColor DarkCyan
Start-Sleep -Seconds 3

Write-Host ""
Write-Host "   [1/4] GET /ai/agents  智能体列表" -ForegroundColor Yellow
Write-Host "   ------------------------------------------------------------" -ForegroundColor DarkGray
$r1 = Invoke-WebRequest -Uri "$base/agents" -UseBasicParsing -TimeoutSec 15
$r1.Content | ConvertFrom-Json | ConvertTo-Json -Depth 10 | ForEach-Object { Write-Host "   $_" -ForegroundColor Green }
Start-Sleep -Seconds 8

Write-Host ""
Write-Host "   [2/4] GET /ai/tools  MCP 聚合工具列表" -ForegroundColor Yellow
Write-Host "   ------------------------------------------------------------" -ForegroundColor DarkGray
$r2 = Invoke-WebRequest -Uri "$base/tools" -UseBasicParsing -TimeoutSec 15
Write-Host "   $($r2.Content)" -ForegroundColor Green
Start-Sleep -Seconds 4

Write-Host ""
Write-Host "   [3/4] POST /ai/chat  通用聊天助手  (模型: DeepSeek-V4.1-Flash)" -ForegroundColor Yellow
Write-Host "   ------------------------------------------------------------" -ForegroundColor DarkGray
Write-Host "   >> 提问: 请用一句话介绍你自己" -ForegroundColor White
$r3 = Invoke-WebRequest -Uri "$base/chat" -Method Post -Body @{message="请用一句话介绍你自己";userId="demo-001"} -UseBasicParsing -TimeoutSec 90
$data3 = ($r3.Content | ConvertFrom-Json).data
Write-Host "   << AI 回答:" -ForegroundColor White
Write-Host "      $data3" -ForegroundColor Green
Start-Sleep -Seconds 8

Write-Host ""
Write-Host "   [4/4] POST /ai/smart  智能路由助手  (意图识别 + 智能体委派)" -ForegroundColor Yellow
Write-Host "   ------------------------------------------------------------" -ForegroundColor DarkGray
Write-Host "   >> 提问: 帮我查询一下司机数据" -ForegroundColor White
$r4 = Invoke-WebRequest -Uri "$base/smart" -Method Post -Body @{message="帮我查询一下司机数据";userId="demo-001"} -UseBasicParsing -TimeoutSec 90
$data4 = ($r4.Content | ConvertFrom-Json).data
if ($data4.Length -gt 100) { $data4 = $data4.Substring(0,100) + " ..." }
Write-Host "   << AI 回答(节选):" -ForegroundColor White
Write-Host "      $data4" -ForegroundColor Green
Start-Sleep -Seconds 8

Write-Host ""
Write-Host "   ============================================================   " -ForegroundColor Cyan
Write-Host "      验证完成: 4/4 接口全部 200 OK" -ForegroundColor White
Write-Host "   ============================================================   " -ForegroundColor Cyan
Start-Sleep -Seconds 4
exit
