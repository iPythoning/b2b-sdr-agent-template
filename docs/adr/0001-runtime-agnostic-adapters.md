# ADR-0001：运行时无关的适配器层

- 日期：2026-12-06
- 状态：已采纳
- 决策者：agent（任务由 owner 发起）

## 背景

仓库原本以 OpenClaw 为默认运行时：`deploy/` 负责生成 `openclaw.json`、
安装 skills、启动 gateway；README 的快速开始也先讲 OpenClaw。但真正可复用的
资产是 `workspace/*.md`、`skills/*/SKILL.md`、`product-kb/` 和 HEARTBEAT 流程，
它们本身与运行时无关。结果是：

- 用 Claude Code、Codex、Cursor、Gemini CLI 或自建 Agent 循环的团队要自己猜
  怎么加载上下文，转化路径变长；
- 社区把模板当成 OpenClaw 专属 skill，而不是通用的 B2B SDR 资产；
- 每加一个运行时就要改 README 和部署脚本，耦合只会更深。

## 决策

新增运行时无关的适配器层：

1. `scripts/render-agent-context.sh` 把 7 层 Markdown、技能索引和产品目录渲染成
   单个上下文包，任何运行时都能当 system prompt 或项目指令加载。
2. `adapters/` 为 OpenClaw、Claude Code、Codex、Cursor、Gemini CLI、Hermes 和
   自建循环各写一份加载指南；运行时负责模型、渠道、调度和密钥。
3. OpenClaw 保留为**参考部署**（`deploy/`），不再是唯一入口；README 中英文把
   "任意 Agent 运行时"放在第一选项。

## 备选方案

- **继续只支持 OpenClaw**：部署路径最短，但把 Claude Code/Codex 用户挡在门外，
  与"开源、可审查、不锁定"的定位冲突。
- **为每个框架写原生集成**：维护成本高，且大多数框架只差一个 system prompt，
  不值得复制业务逻辑。
- **包一层 Agent 服务端**：会引入新的运行时和部署负担，偏离"纯 Markdown + Shell"
  的可审查优势。

## 后果

- 正面：同一份销售逻辑可在任意运行时复用；新增运行时只需加一份 adapter 文档和
  一次 `--runtime` 注册；README 的入口不再绑定单一产品。
- 负面 / 代价：渠道、调度、密钥仍需各运行时自行解决；`deploy/` 文档需要明确标注
  为 OpenClaw 参考部署，避免误解。
- 后续需要注意：修改 `workspace/` 后重新渲染上下文包；`adapters/` 中的命令要随
  各 CLI 的实际参数更新；技能脚本统一使用 `SDR_HOME`（回退 `OPENCLAW_HOME`）。
