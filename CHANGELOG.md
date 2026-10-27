# Changelog

All notable changes to this project will be documented in this file.

## [unreleased]

### <!-- 1 -->🐛 Bug Fixes

- 13 篇微信队列草稿的相对链接改绝对 URL（draft/add 45166 invalid content 根因，二分定位确认）

### <!-- 10 -->📦 Miscellaneous

- Add Buy Me a Coffee placements
- Add Buy Me a Coffee link

### <!-- 4 -->📝 Documentation

- **handoff:** Record Node 24 pin and gitserver source
- **handoff:** 项目速览路径跟随一一对应搬迁
- AGENTS.md 增补工程原则与安全红线（完整版）
- **handoff:** 补入从仓库自身提取的冷启动上下文
- **handoff:** 迁入跨会话记忆中的项目知识
- HANDOFF 路径改为绝对路径
- 部署跨 agent 交接协议（AGENTS.md + HANDOFF + ADR + 厂商指针）

### <!-- 7 -->🏗️ Chores

- **node:** Pin Node 24 for local, CI\n\nNode 20 reached EOL 2026-04-30; Node 22 is in maintenance.\nNo hardcoded node-version remains where .node-version exists.
- Add .node-version (Node 22) for local fnm auto-switch
- Add git-cliff changelog generation
- **sync:** 2026-06-14 run — no new release, WeChat queue still failing (HTTP 500)
- **sync:** Hourly drain run #11 — no new release, wechat queue unchanged
- **sync:** No new release v2026.6.6 + wechat queue drain run #10
- **sync:** Hourly drain run #10 2026-06-14 — no new release, WeChat still HTTP 500
- **sync:** Hourly drain run #9 — no new release, WeChat queue still failing
- **sync:** Hourly drain run #8 — no new release, WeChat queue unchanged (HTTP 500)
- **sync:** Hourly drain run #8 — no new release, wechat queue HTTP 500 persists
- **sync:** Hourly drain run #7 — no new release, WeChat HTTP 500 persists
- **sync:** Hourly drain run #6 — no new release, wechat queue HTTP 500 persists
- **sync:** Hourly drain run #5 — no new release, wechat still failing
- **sync:** Hourly drain run #4 — no new release, WeChat queue unchanged
- **sync:** 2026-06-14 hourly drain — no new release, WeChat queue still failing (HTTP 500)
- **sync:** Hourly drain 2026-06-14, no new release, WeChat queue unchanged
- **sync:** Hourly drain run#6 — no new release, wechat queue 1→1
- **sync:** Hourly drain run #5 — no new release, wechat queue size 1
- **sync:** Hourly drain 2026-06-13 run#5 — no new release, wechat queue still 1 (HTTP 500)
- **sync:** Hourly drain 2026-06-13 run#4 — no new release, wechat queue still 1 (HTTP 500)
- **sync:** 2026-06-13 hourly drain run #3 — no new release, wechat queue size=1
- **sync:** 2026-06-13 hourly drain — no new release, wechat queue size=1
- **sync:** Hourly drain 2026-06-13 run#2 — no new release, wechat queue size 1
- **sync:** Hourly drain 2026-06-13 — no new release, wechat queue still 1
- **sync:** Hourly run 2026-06-13, no new release, wechat queue unchanged
- **sync:** Hourly drain 2026-06-13 — no new release, wechat queue still failing (v2026.6.6)
- **sync:** Hourly drain 2026-06-13 — no new release, wechat queue size 1
- **sync:** Hourly drain 2026-06-13 10:05 UTC — no new release, wechat still pending
- **sync:** Hourly drain 2026-06-13 — no new release, wechat still pending
- **sync:** Hourly drain 2026-06-13 — no new release, wechat still pending
- **sync:** Hourly drain 2026-06-13 07:05 UTC — no new release, wechat queue unchanged
- **sync:** Hourly drain 2026-06-13 — no new release, wechat queue unchanged
- **sync:** No new release + wechat queue drain attempt 2026-06-13
- **sync:** Release v2026.6.6 + wechat queue update
- **sync:** Hourly drain run #36 — no new release (v2026.6.5), wechat queue empty
- **sync:** Hourly drain run #35 — no new release (v2026.6.5)
- **sync:** Hourly drain run #34 — no new stable release
- **sync:** Run #33 — no new release (v2026.6.5), wechat queue empty
- **sync:** Run #31 — no new release, empty wechat queue
- **sync:** Hourly drain run #32 — no new release (v2026.6.5)
- **sync:** Run #31 — no new release, wechat queue empty
- **sync:** Run #30 — no new release, wechat queue empty
- **sync:** No new release + wechat queue fully drained (run #29)
- **sync:** Wechat queue drain run #28 — 12 repushed, queue 13→1
- **sync:** V2026.6.5 README announcement + blog published
- **sync:** No new release — wechat queue drain 20→13 (run #27)
- **sync:** 2026-06-10 run — no new release, wechat queue 20 (403 persists)
- **sync:** No new release 2026-06-09 run8 + wechat queue update
- **sync:** No new release v2026.6.5 + wechat queue update (run 7)
- **sync:** Release v2026.6.5 + wechat queue update
- **sync:** Wechat queue drain run #25 — 19/19 still 403, no new release
- **sync:** 2026-06-09 run 6 — no new stable release, wechat queue 19→19
- **sync:** No new release 2026-06-09 run 5 + wechat queue update
- **sync:** Run 4 check 2026-06-09 — no new stable release, WeChat queue 19→19
- **sync:** 2026-06-09 run #24 — no new release, WeChat queue 19→19 (appsecret outage)
- **sync:** No new release 2026-06-09 run 3 + wechat queue update
- **sync:** No new release 2026-06-09 run #23 + wechat queue drain
- **sync:** No new release 2026-06-09 run2 + wechat queue drain (all 403)
- **sync:** No new release — wechat queue drain run #22 (19 still queued)
- **sync:** 2026-06-09 queue drain — no new release, WeChat 403 persists
- **sync:** Wechat queue drain run #21 — 19 still pending (CF 1010)
- **sync:** No new release — wechat queue drain run #20 (19 still pending)
- **sync:** No new release 2026-06-08 + wechat queue drain (all 403)
- **sync:** Wechat queue drain run #19 — 403 still active, queue unchanged
- **sync:** Wechat queue drain 2026-06-08 run#3 — no new release, 19 still pending
- **sync:** Wechat queue drain run #18 — no new release (v2026.6.1), 19 queued, all blocked by CF/1010
- **sync:** Hourly queue drain 2026-06-08 run#2 — no new release, WeChat queue 19 pending
- **sync:** Wechat queue drain run #17 — 2026-06-08
- **sync:** Wechat queue drain run #16 — 19 still pending (403)
- **sync:** 2026-06-08 queue drain — no new release, 19 WeChat items still pending (appsecret 40125)
- **sync:** Hourly run #15 — no new release, WeChat queue still 403
- **sync:** Drain run #15 — no new release, WeChat queue 19 (appsecret 40125 still broken)
- **sync:** Drain run #14 — no new release, WeChat queue 19 (appsecret 40125 still broken)
- **sync:** Wechat queue drain run #13 — 19 still pending (appsecret 40125)
- **sync:** Hourly WeChat drain run #12 — no new release, queue 19/19 still pending
- **sync:** Hourly WeChat drain run #11 — no new release, queue 19/19 still pending
- **sync:** Wechat queue drain run #10 — no new release (v2026.6.1 current)
- **sync:** Wechat queue drain run #9 — no new release (v2026.6.1 current)
- **sync:** Wechat queue drain attempt #26 — no new release, 19 still pending
- **sync:** Wechat queue drain run #8 — appsecret still broken (19 queued)
- **sync:** 2026-06-07 run — no new release, WeChat queue 19 (403 still)
- **sync:** Wechat queue drain 2026-06-07 run#6 — no new release

## [3.8.0] - 2026-06-07

### <!-- 7 -->🏗️ Chores

- Release v3.8.0 deploy doctor

## [3.7.0] - 2026-06-07

### <!-- 10 -->📦 Miscellaneous

- Add Buy Me a Coffee + AutoGlobal sponsor links

### <!-- 4 -->📝 Documentation

- **readme:** Bump WhatsApp Onboarding add-on banner to v0.5

### <!-- 7 -->🏗️ Chores

- Release v3.7.0 template validation
- **sync:** Hourly drain run #25 — no new release, wechat queue 19/19 still failing (403)
- **sync:** Hourly queue drain run #5 — no new release, wechat 403 ongoing
- **sync:** Hourly queue drain run #4 — no new release, WeChat 403 persists
- **sync:** Wechat queue drain run #3 — 19 still pending (403)
- **sync:** 2026-06-07 run #2 — no new release, wechat queue still 19 (403)
- **sync:** 2026-06-07 hourly drain — no new release, wechat queue 19→19
- **sync:** Hourly queue drain attempt #24 — appsecret 40125 still broken
- **sync:** No-op drain run #23 — appsecret still down, queue 19 unchanged
- **sync:** Wechat queue drain attempt 2026-06-06 (appsecret still broken)
- **sync:** Drain run attempt #22 — no new release, wechat queue 19 (403 ongoing)
- **sync:** Drain run #21 — no new release, WeChat queue 19 (appsecret 403)
- **sync:** Hourly run 2026-06-06 run#3 — no new release, wechat queue 19→19
- **sync:** No new release + wechat queue drain attempt #20 (2026-06-06)
- **sync:** 2026-06-06 run — no new release, wechat queue 19 (403)
- **sync:** Drain run #19 — no new release, WeChat queue 19→19
- **sync:** Hourly drain run — no new release, WeChat queue 19/19 still pending
- **sync:** No new release 2026-06-06 run#2 + wechat queue update
- **sync:** No new release + wechat queue drain attempt #17
- **sync:** Hourly WeChat queue drain attempt #16 — no new release
- **sync:** No new release 2026-06-06 + wechat queue drain
- **sync:** Hourly drain run #15 — no new release, WeChat queue 19→19 (403)
- **sync:** Hourly drain run #14 — no new release, WeChat queue 19→19
- **sync:** Hourly run 2026-06-05 run#5 — no new release, WeChat queue unchanged
- **sync:** No new release — WeChat drain attempt #13 (19 still queued, 403)
- **sync:** Hourly drain run — no new release, WeChat queue 19 unchanged
- **sync:** Drain WeChat queue attempt #11 — no new release (v2026.6.1 current)
- **sync:** 2026-06-05 run — no new release, wechat queue 19 still pending
- **sync:** Hourly run 2026-06-05 #3 — no new release, wechat queue still 19 (403)
- **sync:** Wechat queue drain attempt #10 — no new release, 19 still pending
- **sync:** Hourly run 2026-06-05 #2 — no new release, wechat queue 19 still pending
- **sync:** 2026-06-05 hourly drain run — no new release, wechat queue 19→19 (403)
- **sync:** 2026-06-05 drain run — no new release, WeChat queue 19/19 still pending (appsecret 40125)
- **sync:** Hourly drain attempt #8 — no new release, wechat queue 19→19 (403)
- **sync:** Hourly drain run #7 — no new release, WeChat 403 persists
- **sync:** No new release 2026-06-04 run#2 + wechat queue update
- **sync:** Hourly drain run 2026-06-04 attempt #6 — no new release, wechat queue 19→19
- **sync:** Hourly run 2026-06-04 — no new release, wechat queue 19 (403)
- **sync:** Hourly drain run #5 — no new release, wechat queue 19→19 (403)
- **sync:** Hourly drain run #4 — no new release, WeChat queue 19→19 (403)
- **sync:** Drain run #3 — no new release, wechat queue 19 (403 still)
- **sync:** 2026-06-04 drain run #2 — no new release, wechat queue 19 (403)
- **sync:** No new release 2026-06-04 + wechat queue update
- **sync:** 2026-06-04 drain run — no new release, wechat queue 19/19 still 403
- **sync:** Hourly drain run 2026-06-04 — no new release, wechat queue 19 (403)
- **sync:** Drain run 2026-06-03 — no new release, wechat queue 19→19
- **sync:** Hourly drain 2026-06-03 — no new release, wechat queue 19 (all 403)
- **sync:** Hourly drain run 2026-06-03 — no new release, wechat queue 19 (appsecret 403)
- **sync:** Hourly drain run 2026-06-03 — no new release, wechat queue 19 still pending
- **sync:** Release v2026.6.1 + wechat queue update
- **sync:** No new release 2026-06-03 run #6 + wechat queue update
- **sync:** Hourly run #5 — no new release, wechat queue 18 still pending
- **sync:** Hourly run 2026-06-03 #4 — no new release, queue 18→18
- **sync:** Hourly run 2026-06-03 #3 — no new release, WeChat queue 18→18
- **sync:** Hourly run 2026-06-03 #2 — no new release, WeChat queue 18→18
- **sync:** 2026-06-03 hourly run — no new stable release, wechat queue 18/18 pending
- **sync:** 2026-06-03 hourly run — no new release, wechat queue 18 (403 ongoing)
- **sync:** Wechat queue drain attempt 2026-06-02 — no new release
- **sync:** Hourly run 2026-06-02 #18 — no new release, wechat queue 18 still pending
- **sync:** Hourly run 2026-06-02 #17 — no new release, wechat queue 18 still pending
- **sync:** Hourly run 2026-06-02 #16 — no new release, wechat queue 18/18
- **sync:** Hourly run 2026-06-02 run-15 — no new release, wechat queue 18→18
- **sync:** Hourly run 2026-06-02 run14 — no new release, wechat queue 18→18 (403 appsecret outage)
- **sync:** Hourly run 2026-06-02 thirteenth — no new release, queue 18→18
- **sync:** No new release 2026-06-02 run3 + wechat queue state
- **sync:** No new release 2026-06-02 run #12 + wechat queue update
- **sync:** Hourly run 2026-06-02 — no new release, wechat queue 18 (403 ongoing)
- **sync:** 2026-06-02 run2 — no new release, WeChat queue 18→18 (403 outage)
- **sync:** Hourly run 2026-06-02 — no new release, WeChat queue still 403
- **sync:** 2026-06-02 hourly run — no new release, wechat queue 18→18
- **sync:** Hourly run 2026-06-01 ninth — no new release, wechat queue 18/18
- **sync:** No new release v2026.5.28, wechat queue update (run18)
- **sync:** Hourly run 2026-06-01 eighth — no new release, wechat queue 18→18
- **sync:** 2026-06-01 run #7 — no new release, wechat queue 18 (403 persists)
- **sync:** Hourly run 2026-06-01 sixth — no new release, wechat queue 18→18 (403 outage)
- **sync:** Hourly run 2026-06-01 — no new release, WeChat queue 18→18
- **sync:** Run17 — no new release, WeChat queue drain attempted (18 still pending, 403)
- **sync:** Run16 no new release + wechat queue update
- **sync:** Hourly run 2026-06-01 — no new release, wechat queue 18→18
- **sync:** Wechat queue drain attempt 2026-06-01 (third run)
- **sync:** 2026-06-01 hourly run — no new release, wechat queue 18→18
- **sync:** 2026-06-01 run — no new release, wechat queue 18→18 (403 ongoing)
- **sync:** Wechat queue drain attempt + log update 2026-05-31
- **sync:** Run 2026-05-31 — no new stable release, wechat queue 18 (appsecret outage)
- **sync:** No new release 2026-05-31 — wechat queue 18 (403 ongoing)
- **sync:** Run15 — no new release, wechat queue 18→18 (CF-1010)
- **sync:** No new release v2026.5.28 + wechat queue drain attempt
- **sync:** No new release v2026.5.28, wechat queue 18→18 (appsecret 403)
- **sync:** Run14 — no new release, WeChat queue 18→18 (403 ongoing)
- **sync:** No new release check 2026-05-31 + wechat queue 18→18
- **sync:** Run13 2026-05-31 — no new release, wechat queue 18→18
- **sync:** No new release — drain attempt 2026-05-31, queue=18
- **sync:** 2026-05-31 run12 — no new release, wechat queue 18→18
- **sync:** Run11 2026-05-31 — no new release + wechat queue update
- **sync:** Run10 no-new-release, wechat queue 18→18 (403 ongoing)
- **sync:** Run9 queue drain — no new release, 18 pending wechat
- **sync:** Run8 — no new release, wechat queue drain 18→18 (403 ongoing)
- **sync:** Release v2026.5.28 + wechat queue update
- **sync:** Hourly run #11 — no new release, wechat queue 17 items (403 WAF)
- **sync:** Hourly run — no new release, wechat queue 17/17 still pending
- **sync:** Run #9 — no new release, wechat queue 17→17 (403 outage)
- **sync:** Run #8 — no new release, wechat queue 17→17 (403 outage)
- **sync:** No new release v2026.5.27 + wechat queue update (17 pending, 403 ongoing)
- **sync:** 2026-05-30 run6 — no new release, WeChat queue 17→17 (appsecret 40125 outage)
- **sync:** 2026-05-30 run5 — no new release, wechat queue 17 (403 outage)
- **sync:** Wechat queue re-push attempt 2026-05-30 (403 outage, 17 still pending)
- **sync:** No new release v2026.5.27 + wechat queue update (run3)
- **sync:** No new release 2026-05-30 run2 + wechat queue update
- **sync:** 2026-05-30 run — no new release, wechat queue 17→17 (appsecret outage)
- **sync:** 2026-05-29 hourly run — no new release, wechat queue 17 (403 outage)
- **sync:** 2026-05-29 run — no new release, wechat queue still pending (17)
- **sync:** Run log 2026-05-29 - no new release, wechat queue 17 (403 ongoing)
- **sync:** No new release — wechat queue drain 2026-05-29
- **sync:** No new release 2026-05-29 + wechat queue update
- **sync:** No new release + wechat queue update 2026-05-29
- **sync:** Hourly run #6 — no new release, wechat queue 17→17 (403 outage)
- **sync:** Hourly run #5 2026-05-29 — no new release, wechat queue 17 (403 outage)
- **sync:** Hourly run 2026-05-29 — no new release, wechat queue 17 (403 outage)
- **sync:** Hourly run 2026-05-29 (third) — no new release, WeChat queue drain (still 403)
- **sync:** Hourly run 2026-05-29 (no new release) + wechat queue update
- **sync:** No new release v2026.5.27 + wechat queue update (17 pending)
- **sync:** Hourly run 2026-05-28, no new release, wechat queue 17 unchanged
- **sync:** No new release v2026.5.27 + wechat queue update
- **sync:** Release v2026.5.27 + wechat queue update
- **sync:** 2026-05-28 run — blog v2026.5.26 published, wechat queue 16 (appsecret outage)
- **sync:** No new release 2026-05-28 + wechat queue update
- **sync:** 2026-05-28 hourly run — no new release, wechat queue 16
- **sync:** Hourly run 2026-05-27 — no new release, wechat queue 16 pending
- **sync:** Release v2026.5.26 + wechat queue update
- **sync:** No new release 2026-05-27 + wechat queue update
- **sync:** No new release 2026-05-27 + wechat queue drain (15 still failing)
- **sync:** 2026-05-27 hourly run — no new release + wechat queue update
- **sync:** 2026-05-27 hourly run — no new release, wechat queue unchanged (15 pending, 403 outage)
- **sync:** Hourly run 2026-05-26, no new release, wechat queue 15/15 still failing
- **sync:** 2026-05-26 12:09 UTC — no new release, WeChat queue 15→15 (CF 1010)
- **sync:** No new release — wechat queue 15→15 (appsecret outage)
- **sync:** Hourly run 2026-05-26 — no new release, WeChat queue drain (15 still pending, 403)
- **sync:** 2026-05-26 hourly run — no new release, wechat queue 15 pending (403)
- **sync:** Hourly run 2026-05-25 — no new release, wechat queue drain attempted
- **sync:** 2026-05-25 run-3 — no new release, WeChat queue 15→15 (403 ongoing)
- **sync:** No new release 2026-05-25 + wechat queue update
- **sync:** 2026-05-25 run-1 — no new release, wechat queue 15/15 pending
- **sync:** Update sync-log and READMEs for v2026.5.22 + 2026-05-25 runs
- **sync:** 2026-05-25 run-2 — no new release, wechat queue 15→15 (appsecret outage)
- **sync:** 2026-05-25 run — no new release, wechat queue 15→15
- **sync:** 2026-05-24 run-3 — no new release, wechat queue 15→15 (403 outage)
- **sync:** 2026-05-24 run-2 — no new release, WeChat queue 15 (appsecret outage)
- **sync:** 2026-05-24 run — no new release, wechat queue 15 (appsecret outage)
- **sync:** Release v2026.5.22 + wechat queue update
- **sync:** No new release 2026-05-23 run-2 + wechat queue update
- **sync:** No new release 2026-05-23 run#5 + wechat queue update
- **sync:** 2026-05-23 run — no new release, WeChat queue still at 14 (403)
- **sync:** 2026-05-23 run #4 — no new release, WeChat queue 14→14
- **sync:** 2026-05-23 run #3 — no new release, WeChat queue 14→14
- **sync:** 2026-05-23 run #2 — no new release, WeChat queue 14→14
- **sync:** 2026-05-23 run — no new release, wechat queue 14 still pending
- **sync:** Queue drain run 2026-05-22 — no new release, queue 14→14
- **sync:** No new release v2026.5.20, WeChat queue drain 14→14 (appsecret outage)
- **sync:** No new release — wechat queue drain attempt (14 still pending, 403)
- **sync:** No new release check 2026-05-22 + wechat queue drain
- **sync:** Release v2026.5.20 + wechat queue update

## [whatsapp-onboarding-v0.5] - 2026-05-21

### <!-- 0 -->🚀 Features

- **whatsapp-onboarding:** V0.5 — Path D PulseAgent fetch

### <!-- 4 -->📝 Documentation

- **readme:** Bump WhatsApp Onboarding add-on banner to v0.4

## [whatsapp-onboarding-v0.4] - 2026-05-21

### <!-- 0 -->🚀 Features

- **whatsapp-onboarding:** V0.4 — iOS + Android backup extractors

### <!-- 4 -->📝 Documentation

- **readme:** Bump WhatsApp Onboarding add-on banner to v0.3

## [whatsapp-onboarding-v0.3] - 2026-05-21

### <!-- 0 -->🚀 Features

- **whatsapp-onboarding:** V0.3 — Layer B miner + MemOS upsert + Layer C embed

### <!-- 4 -->📝 Documentation

- **readme:** Bump WhatsApp Onboarding add-on banner to v0.2

## [whatsapp-onboarding-v0.2] - 2026-05-21

### <!-- 0 -->🚀 Features

- **whatsapp-onboarding:** V0.2 customer delivery kit

### <!-- 4 -->📝 Documentation

- **readme:** Add WhatsApp Onboarding v0.1 add-on banner

### <!-- 7 -->🏗️ Chores

- **whatsapp-onboarding:** Add scripts/requirements.txt

## [whatsapp-onboarding-v0.1] - 2026-05-21

### <!-- 0 -->🚀 Features

- **whatsapp-onboarding:** Legacy WhatsApp account -> AI handoff spec v0.1
- **sync:** Run 82 — OpenClaw v2026.5.2 — ClawHub, WhatsApp targeting, session scale
- **sync:** V2026.4.25 upstream sync — TTS upgrade, OTel expansion, iframe browser automation
- **sync:** V2026.4.23 → v2026.4.24 — Google Meet AI, realtime voice, DeepSeek V4 Flash default
- **deepseek-v4:** Day 1 支持 DeepSeek V4 1M 上下文（分发 template）
- **skills:** Expand SKILLS_CORE with capability-evolver & common utilities
- **sync:** Run #110 — full sync v2026.4.9→v2026.4.11, blogs published

### <!-- 1 -->🐛 Bug Fixes

- **install:** Make `curl | bash` actually let user pick the free path
- **sync:** Restore full sync-log.md (was truncated), 2026-05-10 run logged

### <!-- 10 -->📦 Miscellaneous

- Run 49 — no new release, WeChat still 40125
- Publish v2026.4.27 EN+ZH blogs; WeChat still blocked (40125)
- OpenClaw v2026.4.27 — DeepInfra, bounded memory search, enterprise proxy
- OpenClaw v2026.4.26 — QQBot group chat, Google Live voice, migrate CLI, Cerebras
- Update state → v2026.4.20, add blog drafts
- OpenClaw v2026.4.20 — security hardening + SDR pipeline improvements
- Competitor intel: 2026-04-19 daily report

OpenClaw v2026.4.19-beta.1 (cross-agent routing fixes); Apollo adds
Gumloop integration post (third AI platform embed in one week); no new
content from Instantly/Smartlead/Salesforge; Reachy.ai day 13.

https://claude.ai/code/session_011uv8ufzqQkKtA4BmdmnD45
- Openclaw v2026.4.11 — Teams delegated OAuth, Feishu channel, Memory Palace
- Openclaw v2026.4.9 — security, session routing, memory REM backfill
- Update README.zh-CN.md
- Sync v2026.4.8: blog published, sync state updated

- .sync/last-release: v2026.4.8 (confirmed)
- .sync/sync-log.md: logged run #2 (blog re-publish with improved content)
- .sync/blog-drafts/: EN + ZH drafts for v2026.4.8
  - EN: openclaw-v2026-4-8-security-claude-thinking (postId: de954cdd)
  - ZH: openclaw-v2026-4-8-security-claude-thinking (postId: de954cdd)
- WeChat: failed 40125 appsecret — fix in PulseAgent dashboard
- Sync v2026.4.8: Slack proxy, Claude thinking, security notice

- workspace/TOOLS.md: security upgrade banner (5 CVEs, upgrade now)
- workspace/TOOLS.md: Claude thinking blocks preserved (Opus 4.5+/Claude 4)
- workspace/TOOLS.md: compaction provider config example
- workspace/TOOLS.md: Slack channel section with proxy env setup
- workspace/TOOLS.md: Slack SecretRef token fix note

Upstream: openclaw/openclaw v2026.4.8
- Openclaw v2026.4.8 — security fixes, channel fixes, Claude thinking-block fix

### <!-- 4 -->📝 Documentation

- **deepseek-v4:** Clarify catalog-only support (default not switched)
- Add Running on Kimi K2.6 guide
- **readme:** Add ClawHub hint and Community section
- Add Hermes Agent install option (Option A2) to Quick Start
- Add Product Hunt launch badge to README

### <!-- 7 -->🏗️ Chores

- **sync:** 2026-05-21 run — no new release, wechat queue 13→13 (403)
- **sync:** Release v2026.5.19 + wechat queue update
- **sync:** No new release + wechat queue update 2026-05-20 run#5
- **sync:** No new release 2026-05-20 run#6 + wechat queue update
- **sync:** No new release run #5 2026-05-20 + wechat queue update
- **sync:** No new release — wechat queue drain run #4 (12 still pending, 403)
- **sync:** No new release 2026-05-20 run#4 + wechat queue drain
- **sync:** 2026-05-20 run #3 — no new release, wechat queue 12 (403 persists)
- **sync:** Hourly run 2026-05-20 run#2 — no new release, WeChat queue 12→12
- **sync:** Wechat queue drain 2026-05-20 — no new release, queue 12 still pending (appsecret outage)
- **sync:** No new release 2026-05-19 + wechat queue reformat
- **sync:** No new release 2026-05-19 run#3 + wechat queue update
- **sync:** 2026-05-19 run #2 — no new release, WeChat queue drain (12 still failing 403)
- **sync:** 2026-05-19 no new release, wechat queue drain attempted (12 still queued)
- **sync:** Release v2026.5.18 + wechat queue update
- **sync:** No new release + wechat queue update 2026-05-18T12
- **sync:** No new release 2026-05-18 + wechat queue update
- **sync:** No new release 2026-05-18 + wechat queue drain (11→11)
- **sync:** Hourly queue drain 2026-05-18 ~09:00 UTC — no new release
- **sync:** 2026-05-18 queue drain — no new release, WeChat appsecret outage ongoing
- **sync:** 2026-05-18 queue drain — no new release, wechat queue 11→11
- **sync:** No new release 2026-05-17 ~12:13 UTC + wechat queue update
- **sync:** No new release — wechat queue drain (11→11, 403 outage ongoing)
- **sync:** 2026-05-17 run — no new release, WeChat queue 11 (appsecret outage persists)
- **sync:** 2026-05-17 no new release — WeChat queue drain (11 still pending, 403)
- **sync:** Run 129 — no new release, wechat queue 11→11 (403 outage)
- **sync:** 2026-05-17 run — no new release, WeChat queue 11→11 (403 outage)
- **sync:** 2026-05-17 queue drain — no new release, WeChat 403 ongoing (11 queued)
- **sync:** Queue drain attempt 2026-05-16 ~16:30 UTC — no new release, WeChat 403 ongoing (11 queued)
- **sync:** Queue drain only — no new release (v2026.5.12 current, betas skipped)
- **sync:** Run 128 — no new release, WeChat queue 11→11 (403 appsecret outage)
- **sync:** No new release check 2026-05-16T08:06Z + wechat queue drain (11→11, 403 ongoing)
- **sync:** Run 127 — no new release, wechat queue drain (11 still blocked 403)
- **sync:** Wechat queue reformat + drain attempt 2026-05-16
- **sync:** 2026-05-15 queue drain – no new release, WeChat 403 ongoing
- **sync:** No new release 2026-05-15 + wechat queue update
- **sync:** Run 126 — no new release, wechat queue 11→11 (appsecret 40125 still broken)
- **sync:** Run 125 — queue drain (11 still pending, appsecret 40125 outage)
- **sync:** Run 124 queue drain — no new release, wechat 40125 outage ongoing
- **sync:** Run 123 — no new release (v2026.5.12 current) + wechat queue update
- **sync:** Run 122 — no new release, wechat queue 11 items pending (403)
- **sync:** Release v2026.5.12 + wechat queue update
- **sync:** Run 121 — no new release, wechat queue drain (all 403)
- **sync:** Clean up run 119/120 duplicate log entries
- **sync:** Run 120 — no new release, WeChat queue 10→10 (403 ongoing)
- **sync:** Run 121 — no new release, wechat queue drain (10→10, appsecret outage)
- **sync:** Run 120 — no new release, WeChat queue 10→10 (403 ongoing)
- **sync:** Run 119 — no new release, wechat queue drain (10→10, 403 ongoing)
- **sync:** Run 118 — no new release, wechat queue drain (10→10, 403 ongoing)
- **sync:** Run 117 — no new release, queue drain attempted (10→10, appsecret 40125 outage)
- **sync:** Run 116 — no new release (v2026.5.7), WeChat queue 10→10 (403 ongoing)
- **sync:** Run 115 — no new release, wechat queue 10→10 (403 outage)
- **sync:** Run 114 — no new release, wechat queue 10→10 (403 ongoing)
- **sync:** Run 113 — no new release, wechat queue 10→10 (403 ongoing); ff-merge orphaned commits
- **sync:** Run 112 — no new release, wechat queue 10→10 (403 ongoing)
- **sync:** Run 111 — no new release, WeChat queue drain (10→10, 403 ongoing)
- **sync:** Run 110 — no new release, queue drain 2026-05-13
- **sync:** Run 109 — no new release, wechat queue 10→10 (403 ongoing)
- **sync:** Run 108 - wechat queue drain (10 still pending, appsecret 403)
- **sync:** Run 107 - no new release, wechat queue drain (10→10, 403 ongoing)
- **sync:** Run 106 — no new release, WeChat queue drain (10→10, appsecret 40125 ongoing)
- **sync:** Run 105 — no new release, queue 10→10 (403 ongoing)
- **sync:** Run 104 — no new release, WeChat queue drain (10→10, 403 ongoing)
- **sync:** Run 103 — no new release, WeChat queue drain (10→10, 403 ongoing)
- **sync:** Run 102 — no new release, wechat queue 10→10 (403 ongoing); recover orphaned commits
- **sync:** Run 101 — no new release, wechat queue 10→10 (403 ongoing)
- **sync:** Run 100 — no new release, wechat queue 10→10 (403 ongoing)
- **sync:** Run 99 — no new release, wechat queue 10→10 (403 ongoing)
- **sync:** Run 98 — no new release, wechat queue drain (10→10, 403 ongoing)
- **sync:** Run 97 — no new release, wechat queue drain (10→10, 403 ongoing)
- **sync:** Run 96 — no new release, wechat queue 10→10 (403 outage)
- **sync:** Run 95 — no new release, wechat queue still 10 (403)
- **sync:** 2026-05-10 tenth run — no new release, wechat queue 10→10 (403 ongoing)
- **sync:** 2026-05-10 run — no new release, wechat queue 10→10 (403 ongoing)
- **sync:** 2026-05-09 eighth run — no new release, WeChat queue 10→10 (403 outage)
- **sync:** 2026-05-09 seventh run — no new release, WeChat queue 10→10 (403 outage)
- **sync:** No new release 2026-05-09 + trim sync-log to last 600 lines
- **sync:** 2026-05-08 fifth run — no new release, WeChat queue 10→10 (403 outage)
- **sync:** No new release v2026.5.7 + wechat queue update (2026-05-08 run 4)
- **sync:** 2026-05-08 run 3 — no new release, WeChat queue 10→10 (403 still active)
- **sync:** 2026-05-08 run 2 — no new release, queue drain attempt (10→10)
- **sync:** 2026-05-08 run — no new release, WeChat queue drain attempted (403 still active)
- **sync:** Release v2026.5.7 + wechat queue update
- **sync:** 2026-05-07 tenth run — no new release, WeChat queue 9→9 (403 outage)
- **sync:** 2026-05-07 fifth run — no new release, WeChat queue 9→9 (403/1010 outage)
- **sync:** 2026-05-07 ninth run — no new release, wechat queue 9→9
- **sync:** 2026-05-07 eighth run — no new release, wechat queue 9→9 (403 outage)
- **sync:** Queue drain run 2026-05-07 (seventh) — no new release
- **sync:** No new release — wechat queue drain attempt (run 6, 2026-05-07)
- **sync:** Hourly run 2026-05-07 fifth — no new release, queue 9 unchanged
- **sync:** 2026-05-07 fourth run — no new release, WeChat queue 9→9 (403)
- **sync:** 2026-05-07 third run — no new release, wechat queue 9→9 (403 outage)
- **sync:** Hourly queue drain 2026-05-07 — no new release, appsecret outage ongoing (9→9)
- **sync:** Hourly queue drain 2026-05-07 — no new release, WeChat 403 ongoing
- **sync:** 2026-05-06 queue drain — no new release, WeChat 403 ongoing (9 queued)
- **sync:** Release v2026.5.6 + wechat queue update
- **sync:** Wechat queue drain attempt 2026-05-06 — appsecret 40125 still failing (8 queued)
- **sync:** Hourly run 2026-05-06 (5th) — no new release, WeChat queue 8→8
- **sync:** Hourly run — no new release, WeChat queue drain (8→8, appsecret outage)
- **sync:** 2026-05-06 run (3rd) - no new release, WeChat queue 8→8
- **sync:** Hourly queue drain — no new release (v2026.5.5 current), WeChat 8→8 (appsecret outage)
- **sync:** Release v2026.5.5 + wechat queue update
- **sync:** No new release, wechat queue 7→7 (403 appsecret)
- **sync:** Run 84 — no new release, wechat queue 7→7 (403 appsecret)
- **sync:** Hourly run 2026-05-06 — no new release, WeChat queue 7→7 (403)
- **sync:** Run 84 — v2026.5.4 blog backfill + README banner refresh
- **sync:** Run 83 — no new release, wechat queue still 7 (403)
- **sync:** 2026-05-06 run — no new release, WeChat queue drain (7 still pending 403)
- **sync:** Run 82 — no new release, wechat queue 7→7 (403 appsecret outage)
- **sync:** Run 81 — no new release, wechat queue 7→7
- **sync:** Run 80 – no new release, wechat queue 7→7 (403 appsecret outage)
- **sync:** Run 79 – no new release, wechat queue 7→7 (CF 1010 ongoing)
- **sync:** No new release + wechat queue drain attempt (run 78)
- **sync:** No new release — WeChat queue drain 7→7 (403, appsecret outage)
- **sync:** No new release — wechat queue 7→7 (appsecret outage)
- **sync:** No new release 2026-05-05 + wechat queue update
- **sync:** Release v2026.5.4 + wechat queue update
- **sync:** Run 76 — no new release, wechat queue 6→6 (403)
- **sync:** Run 75 — no new release, wechat queue 6→6
- **sync:** Run 75 — no new stable release, wechat queue 6/6 still pending (403)
- **sync:** Run 74 — no new release, wechat queue still 6 (403)
- **sync:** Run 73 — no new release, wechat queue still 6 (403)
- **sync:** Run 72 — no new release, wechat queue 6→6 (appsecret outage)
- **sync:** Run 71 — no new release, wechat queue 6→6 (appsecret 40125 outage)
- **sync:** Run 70 no-op — wechat queue 6→6 (403 persists)
- **sync:** Run 69 — no new release, wechat queue 6→6 (appsecret outage)
- **sync:** Run 68 — no new release, wechat queue 6→6 (appsecret 403)
- **sync:** No new release, wechat queue drain attempt (run 67)
- **sync:** Run 66 — no new release, wechat queue 6→6
- **sync:** Run 65 — no new release, WeChat queue drain (6→6, 403 persists)
- **sync:** Release v2026.5.3-1 + wechat queue update
- **sync:** Run 66 — no new release, wechat queue 5→5 (403 persists)
- **sync:** Run 65 — no new release + wechat queue update
- **sync:** Run 64 — no new release, wechat queue still blocked (HTTP 403)
- **sync:** No new release — wechat queue drain run 64 (5 still failing 403)
- **sync:** No new release — wechat queue drain run 63 (5 still failing 403)
- **sync:** Run 62 — no new release, WeChat queue still 5 (403 outage)
- **sync:** Release v2026.5.3 + wechat queue update
- **sync:** Run 63 — no new stable release, wechat queue 4→4
- **sync:** 2026-05-04 run — no new stable release, WeChat queue 4→4 (403)
- **sync:** Run 62 — no new release, wechat queue 4/4 still failing (403)
- **sync:** Run 60 — no new release, wechat queue unchanged (403)
- **sync:** Run 61 — no new release, wechat queue unchanged (4 pending, HTTP 403 ongoing)
- **sync:** Run 60 — no new release, wechat queue unchanged
- **sync:** Run 59 — no new release, wechat queue unchanged
- **sync:** Run 58 — no new release, wechat queue 4/4 still pending
- **sync:** No new release check 2026-05-03 run 57 + wechat queue update
- **sync:** Run 56 — no new release, WeChat queue 4/4 still pending
- **sync:** Queue drain 2026-05-03 — no new release, wechat 403 persists
- **sync:** Seed wechat-pending queue + drain attempt 2026-05-03
- **sync:** Run 94 — no new stable release (v2026.5.2 unchanged)
- **sync:** Run 93 — no new stable release (v2026.5.2 unchanged)
- **sync:** Run 92 — no new stable release (v2026.5.2 unchanged)
- **sync:** Run 91 — no new release (v2026.5.2 unchanged)
- **sync:** Run 90 — no new stable release (v2026.5.2 unchanged)
- **sync:** Run 89 — no new release (v2026.5.2 unchanged)
- Run 88 — no new release (v2026.5.2), WeChat 40125 persists
- **sync:** Run 55 — no new release (v2026.5.2 unchanged)
- Run 87 — no new release (v2026.5.2 unchanged)
- **sync:** Run 86 — no new release, WeChat 40125 persists
- **sync:** Run 85 — no new release (v2026.5.2 unchanged)
- **sync:** Run 54 — no new release (v2026.5.2 unchanged)
- **sync:** Run 84 — no new release, WeChat 40125 persists
- **sync:** Run 83 — no new stable release (v2026.5.2 unchanged); WeChat still 40125
- **sync:** Run 81 — no new stable release (v2026.5.2 still in beta)
- **sync:** Run 80 — no new stable release (v2026.4.29 unchanged)
- **sync:** Run 79 — no new stable release (v2026.4.29 unchanged)
- **sync:** Run 53 — no new stable release (v2026.4.29 unchanged)
- **sync:** Run 52 — no new release (v2026.4.29), WeChat still 40125
- Log run 78 — no new release (v2026.4.29 unchanged)
- **sync:** Run 77 — no new release (v2026.4.29 unchanged)
- Run 76 — no new release (v2026.4.29 unchanged)
- **sync:** Run 75 — no new release; WeChat 40125 persists
- **sync:** Run 74 — no new release (v2026.4.29 already processed)
- Run 73 sync check — no new release (v2026.4.29)
- **sync:** Run 51 — no new release, WeChat still 40125
- Log run 72 — no new release (v2026.4.29 already processed)
- Log run 71 — no new stable release (v2026.4.29)
- Log run 70 — no new release (v2026.4.29 already processed)
- **sync:** Log run 69 — no new release (v2026.4.29 already processed)
- Log run 68 — no new release (v2026.4.29 already processed)
- Run 67 — no new stable release (v2026.4.29 unchanged)
- Run 66 — no new stable release (v2026.4.29 already processed)
- **sync:** Run 65 — no new release (v2026.4.29 already processed)
- **sync:** Run 64 — no new release; WeChat re-push still 40125
- Log run 63 — no new stable release (v2026.4.29)
- **sync:** Run 62 — no new release (v2026.4.29 already processed)
- **sync:** Run 61 — no new release (v2026.4.29 unchanged)
- **sync:** Run 60 — no new stable release, WeChat still 40125
- **sync:** Run 59 — no new release, WeChat still 40125
- **sync:** Run 58 — no new release, WeChat still 40125
- **sync:** Run 57 — no new release, WeChat 40125 still pending
- **sync:** Run 56 — no new release, WeChat still 40125
- **sync:** Run 55 — no new release, WeChat still failing (40125)
- **sync:** Run 54 — no new release, WeChat still 40125
- **sync:** Run 53 — no new release, WeChat still 40125
- **sync:** Run 52 — no new release (v2026.4.29), WeChat 40125 persists
- **sync:** Run 51 — no new release, WeChat still failing (40125)
- **sync:** Run 50 — no new release (v2026.4.29 current)
- **sync:** Run 47 — no new release (v2026.4.29 == last-release)
- **sync:** Run 48 — no new release (v2026.4.29 already processed)
- **sync:** Run 47 — v2026.4.29 people memory wiki, NVIDIA provider, follow-up commitments
- **sync:** Run 46 — no new release; WeChat Cloudflare 1010 (2nd consecutive IP block)
- **sync:** Run 45 — no new stable release (2026.4.29-beta.1 skipped); WeChat 40125 persists (run 15)
- **sync:** Run 44 — no new release; WeChat now 403/Cloudflare 1010
- **sync:** Run 43 — no new release; WeChat 40125 persists (13th consecutive)
- **sync:** Run 42 — no new release (v2026.4.27), WeChat 40125 failure #12
- Run 41 — no new release, WeChat 40125 persists (11th failure)
- **sync:** Run 40 — no new release (v2026.4.27 unchanged)
- **sync:** Run 39 — no new release, log WeChat 40125 (9th consecutive)
- **sync:** Run 38 — no new release; WeChat 40125 persists (8th failure)
- Log run 36 — no new release (v2026.4.26 unchanged)
- **sync:** Run 35 — no new release; WeChat 40125 persists (5th run)
- **sync:** Run 34 — no new release (v2026.4.26 unchanged)
- **sync:** Run 33 — no new release, WeChat retries suspended
- **sync:** Run 32 — no new release, WeChat 40125 persists (4th retry)
- **sync:** Run 31 — no new release, WeChat 40125 persists (3rd consecutive)
- **sync:** Run 30 — no new release, WeChat retry still 40125
- **sync:** Run 29 — blog API recovered, 4 backlog drafts published
- **sync:** Run 28 — no new release; blogs re-confirmed live; WeChat 40125 persists
- **sync:** Run 27 — re-publish 6 pending blog drafts (v2026.4.24–v2026.4.26)
- **sync:** Run 26 — no new release, blogs live, WeChat error 1010 (IP whitelist)
- **sync:** Publish 4 backlogged blog posts (v2026.4.25 + v2026.4.26, EN+ZH) — blog API restored
- **sync:** Run 24 — no new release, blog API still HTTP 500 (24 consecutive failures)
- **sync:** Run 23 — no new release, blog API still HTTP 500
- **sync:** Run 23 — no new release, APIs still down
- **sync:** Run 22 — no new release (v2026.4.26 unchanged)
- **sync:** Log run 22 — blog API still HTTP 500, no new release (v2026.4.26)
- **sync:** Log run 21 — blog API still HTTP 500, WeChat 40125 appsecret (no new release)
- **sync:** Log run 20 — no new release (v2026.4.26 unchanged)
- Log run 19 — blog API + WeChat still down, no new release
- Log run 18 — blog API + WeChat still down, no new release
- Log run 17 — blog+WeChat APIs still down, no new release
- **sync:** Log run 16 — blog API + WeChat retry, both still failing
- **sync:** Log run 15 — v2026.4.26 synced, blog/WeChat APIs still down
- Log run 14 — blog API HTTP 500, WeChat appsecret invalid
- **sync:** Log run 13 — blog/WeChat APIs still down for v2026.4.25
- **sync:** Log release check run 11 — no new stable (v2026.4.25 still in beta)
- **sync:** Log run 10 — no new stable release (v2026.4.25 still in beta)
- Log run 9 — no new stable release (v2026.4.25 still in beta)
- **sync:** Log run 8 — no new stable release (v2026.4.25 still in beta)
- **sync:** No-op run 7 — v2026.4.24 still latest stable
- **sync:** Run 6 — no new release, WeChat retry failed (40125)
- **sync:** Log no-op run 5 — v2026.4.24 still latest stable
- **sync:** 2026-04-27 run 4 — blog republished (EN+ZH updated), WeChat retry failed
- **sync:** Log release check 2026-04-27 run 3 — no new stable release
- **sync:** Log 2026-04-27 check — no new stable release (v2026.4.25 in beta.10)
- **sync:** Log no-new-release check + WeChat retry #44 (v2026.4.24)
- **sync:** 2026-04-27 no-op check + WeChat retry #43
- **sync:** Log WeChat retry #42 — no new release (v2026.4.24)
- **sync:** Log no-op check + WeChat retry #41 (v2026.4.24)
- **sync:** Log 2026-04-26 release check — no new stable release
- **sync:** Log no-op check + WeChat retry #40 (v2026.4.24)
- **sync:** Log no-op check + WeChat retry #39 (v2026.4.24)
- **sync:** No-op check + WeChat retry #38 (v2026.4.24)
- **sync:** Log no-op check + WeChat retry #37 (v2026.4.24)
- **sync:** Log 2026-04-26 no-new-release check (v2026.4.24)
- **sync:** Log 2026-04-26 no-new-release check + WeChat retry failure
- Log no-op check + WeChat retry #36 (v2026.4.24)
- **sync:** No-op check + WeChat retry #35 — v2026.4.24 already synced, appsecret still invalid (2026-04-26)
- **sync:** No-op check #34 — v2026.4.23 still latest (2026-04-25T19:00Z)
- **sync:** No-op check + WeChat retry #33 — appsecret still invalid (2026-04-25)
- **sync:** No-op check #32 — v2026.4.23 unchanged (2026-04-25)
- No-op check #31 — v2026.4.23 still latest (2026-04-25T16:00Z)
- **sync:** No-op check #30 — v2026.4.23 still latest stable (2026-04-25T14:00Z)
- **sync:** No-op check + WeChat retry #29 — appsecret still invalid [2026-04-25]
- Log no-op release check 2026-04-25T10:00Z (v2026.4.23 still latest)
- Log no-op release check 2026-04-25
- **sync:** No-op check + WeChat retry #28 — appsecret still invalid [2026-04-25]
- **sync:** Log WeChat retry #27 for v2026.4.23 — appsecret still invalid
- **sync:** OpenClaw v2026.4.22 → v2026.4.23 release sync [2026-04-24]
- **sync:** No-op check + WeChat retry #26 [2026-04-24]
- **sync:** No-op check + WeChat retry #25 [2026-04-24]
- **sync:** 2026-04-24 — no new release, WeChat retry #24 failed (503)
- **sync:** No-op check + WeChat retry #23 — 2026-04-24
- Log no-op check + WeChat retry #22 (2026-04-24)
- **sync:** Log no-op check + WeChat retry #21 (HTTP 503 DNS cache overflow)
- **sync:** Log no-op check + WeChat retry #20 (v2026.4.22)
- **sync:** No-op check + WeChat retry #19 for v2026.4.22
- No-op check 2026-04-24 — no new stable release (v2026.4.22 current); WeChat retry #18 failed (40125 appsecret)
- **sync:** No-op check 2026-04-24 — WeChat retry #17 503
- Log no-op check + WeChat retry #16 (2026-04-24)
- **sync:** Log 2026-04-24 no-op check + WeChat retry #15 (40125 persists)
- **sync:** Log WeChat retry for v2026.4.22 — 40125 persists
- **sync:** Upstream v2026.4.22 — voice transcription, WhatsApp prompts, Opus 4.7
- **gitignore:** Exclude docs/internal/ marketing materials
- No-op check run #66 (2026-04-23) — v2026.4.21 unchanged
- No-op check run #65 (2026-04-23) — v2026.4.21 unchanged
- No-op check run #64 — v2026.4.21 still latest stable
- Log check run #63 — no new release (v2026.4.21 current)
- **sync:** No-op check #62 — v2026.4.21 already current (2026-04-23)
- **sync:** No-op check #61 — v2026.4.21 already current (2026-04-23)
- Log check run #60 — no new release (v2026.4.21 unchanged)
- **sync:** Log check run #59 — no new release (v2026.4.21)
- Log release check run #58 — no new release (v2026.4.21)
- **sync:** No-op check run #57 — v2026.4.21 unchanged
- **sync:** Check run #56 — no new release, WeChat 40125 still failing (11th)
- Log check run #55 — no new release (v2026.4.21 current)
- **sync:** Check run #54 — no new release, WeChat retry skipped
- **sync:** Check run #53 — no new release, WeChat retry skipped
- **sync:** Check run #52 — no new release, WeChat retry failed (8th 40125)
- **sync:** Check run #51 — no new release, WeChat retry failed (7th 40125)
- **sync:** Openclaw v2026.4.21 — gpt-image-2 default, security fix, Slack thread fix
- **sync:** Log run #49 — no new release, WeChat 40125 retry #5
- **sync:** Log run #48 — no new release, WeChat still 40125
- **sync:** WeChat retry run #47 — 40125 invalid appsecret persists (v2026.4.20)
- **sync:** WeChat retry run #46 — 40125 invalid appsecret persists (v2026.4.20)
- Log release check run #45 (2026-04-22) — no new stable release
- **sync:** Log no-new-release check run #44 (v2026.4.20)
- **sync:** Log check run #43 — no new release (v2026.4.20 current)
- Log check run #42 — no new stable release (v2026.4.15)
- Log release check run #41 (no new stable release)
- **sync:** No-op check 2026-04-21 — no new stable release
- Log release check run #40 (no new release)
- **sync:** Log check run #39 — no new stable release
- **sync:** Log check run #38 — no new stable release
- Log release check run #37 (2026-04-21) — no new stable release
- **sync:** Check run #36 — no new release (v2026.4.15)
- Log release check run #35 — no new stable release
- **sync:** Log check run #34 — no new stable release (v2026.4.15)
- Log check run #33 — no new stable release (v2026.4.15 unchanged)
- Log check run #32 — no new stable release (v2026.4.15)
- Competitor intel report 2026-04-20
- **sync:** Log check run #31 — no new stable release (2026-04-20)
- Log release check run #30 — no new stable release
- Log no-new-release check run #29 (2026-04-19)
- **sync:** Log check run #28 — no new stable release
- Log check run #28 — no new stable release (v2026.4.15)
- Log release check run #27 (no new stable release)
- **sync:** No-op check 2026-04-19 — v2026.4.15 unchanged
- Log check run #26 — no new stable release (v2026.4.15)
- Log check run #25 — no new release (v2026.4.15)
- **sync:** Log no-new-release check run #24 (2026-04-19)
- Log release check run #23 — no new stable release
- Log check run #22 — no new release (2026-04-19)
- Log no-op release check for v2026.4.15
- Log check run #21 — no new release (v2026.4.15)
- Log check run #20 — no new release (v2026.4.15)
- Log check run #19 — no new release (v2026.4.15)
- Log release check run #18 (no new release)
- Log no-new-release check run #17 (2026-04-18)
- Log no-new-release check run #16 (2026-04-18)
- **sync:** Log WeChat retry run #14 — 40125 appsecret still invalid
- Log release check run #15 (no new release)
- Log check run #14 — no new release (v2026.4.15)
- Log no-new-release check run #13 (2026-04-18)
- **sync:** Log check run #12 — no new release (v2026.4.15)
- **sync:** Log check run #11 — no new release (v2026.4.15)
- Log release check run #10 — no new release (v2026.4.15)
- Log check run #9 — no new release (v2026.4.15)
- Log check runs #7 and #8 — no new release (v2026.4.15)
- **sync:** Log no-op check run #7 for v2026.4.15
- **sync:** Log no-new-release check run #6 (v2026.4.15)
- Log no-new-release check run #5 (v2026.4.15)
- **sync:** Log WeChat retry run #4 for v2026.4.15 — still failing 40125
- **intel:** Competitor report 2026-04-17 — Apollo/HubSpot Breeze, OpenClaw v2026.4.15 stable, Salesforge MCP cluster
- **sync:** WeChat retry #3 v2026.4.15 — still 40125 invalid appsecret (2026-04-17)
- **sync:** WeChat retry #2 v2026.4.15 — still 40125 invalid appsecret
- **sync:** WeChat retry v2026.4.15 — Cloudflare 403 (2026-04-17)
- **sync:** Log no-new-release check + WeChat retry (still 40125)
- **sync:** OpenClaw v2026.4.15 — Claude Opus 4.7 default, Gemini TTS
- Log run #175 — no new stable release (v2026.4.14 current)
- Log 2026-04-16 sync check — no new release
- Log run #174 — no new release (v2026.4.14 current)
- Log run #173 — no new stable release (v2026.4.14 current)
- **sync:** Log run #172 — no new OpenClaw stable release
- **sync:** Run #171 — no new release (v2026.4.14 unchanged)
- **sync:** Run #170 — no new release (v2026.4.14 unchanged)
- **intel:** Competitor report 2026-04-16
- **sync:** Log run #169 — no new release (v2026.4.14)
- **sync:** Run #168 — no new release (v2026.4.14 current)
- **sync:** Run #167 — no new release (v2026.4.14 unchanged)
- Log run #166 — no new stable release (v2026.4.14 unchanged)
- **sync:** Log run #165 — no new release (v2026.4.14 unchanged)
- Log run #164 — no new release (v2026.4.14 current)
- **sync:** Log run #163 — no new release (v2026.4.14 current)
- **sync:** Run #162 — no new release (still v2026.4.14)
- **sync:** Log run #161 — no new stable release (v2026.4.14 current, v2026.4.15-beta.1 skipped)
- **sync:** Run #160 — no new release, WeChat retry failed (40125)
- **sync:** 2026-04-15 release check — no new release (v2026.4.14)
- Log run #159 — no new release (v2026.4.14 unchanged)
- **intel:** Competitor intel report 2026-04-15
- **sync:** Log no-new-release check run #158 (v2026.4.14 unchanged)
- Log run #157 — no new release (v2026.4.14)
- **sync:** Run #156 — no new release (v2026.4.14 unchanged)
- Log run #155 — no new openclaw release (v2026.4.14)
- **sync:** Run #154 — no new release, WeChat retry failed (40125)
- **sync:** Run #153 — no new release (v2026.4.14 current)
- **sync:** Run #152 — no new release (v2026.4.14 current)
- **sync:** Run #151 — no new release (v2026.4.14 current)
- **sync:** Log run #150 — no new release, WeChat retry failed (40125)
- **sync:** Log run #149 — no new release (v2026.4.14 unchanged)
- **sync:** Run #148 — no new release (v2026.4.14 current)
- Run #147 — no new release; WeChat retry v2026.4.14 (40125 persistent)
- Sync openclaw v2026.4.14 — GPT-5.4-Pro, Active Memory, Teams
- **sync:** Run #145 — no new release (v2026.4.14 current)
- Sync openclaw v2026.4.14 — GPT-5.4-Pro, Telegram topics, XSS fix
- **sync:** Run #143 — add CHANGELOG v2026.4.11+v2026.4.12, retry WeChat
- **sync:** Log run #141 — no new release (v2026.4.12 current)
- **sync:** Log run #140 — no new release (v2026.4.12 current)
- **sync:** Log run #139 — no new release (v2026.4.12 unchanged)
- **sync:** Run #138 — no new release, WeChat retry halted
- Restore full sync-log with run #137 entry
- Sync log run #137 — no new release, WeChat retry #24 failed (40125)
- **sync:** Run #137 — no new release, WeChat retry failed (40125)
- **sync:** Run #136 — no new release, WeChat retry #23 failed (40125)
- **sync:** Run #135 — no new release, WeChat retry failed (22nd)
- **sync:** Log run #134 — no new release, WeChat appsecret still invalid (21st failure)
- **sync:** Log run #133 — no new release, WeChat retry #20 failed (40125)
- **intel:** Competitor brief 2026-04-14
- **sync:** Run #132 — no new release, WeChat retry #19 failed (40125)
- **sync:** Run #131 — no new release, WeChat retry failed (appsecret #18)
- **sync:** Log run #130 — no new release, WeChat retry failed (17th)
- **sync:** Log run #129 — no new release, WeChat 403/CF-1010 retry
- **sync:** Run #128 — no new release, WeChat retry #15 failed (40125 invalid appsecret)
- Log run #127 — no new release, WeChat retry failed (40125)
- **sync:** Log run #126 — no new release, WeChat retry #13 failed (40125)
- **sync:** Log run #125 — no new release, WeChat retry failed (12th)
- **sync:** Log run #124 — no new release, WeChat retry failed (CF 1010)
- **sync:** Log run #123 — no new release, WeChat retry #10 failed (40125)
- **sync:** Run #122 — no new release, WeChat retry #9 failed (40125)
- **sync:** Run #121 — no new release, WeChat retry #8 failed (40125)
- **sync:** Run #120 — no new release, WeChat retry failed (7th)
- **sync:** Run #119 — no new release, WeChat retry #6 failed (40125)
- **sync:** Run #118 — no new release, WeChat retry failed (40125 ×5)
- **sync:** Run #117 — no new release, WeChat retry failed (40125)
- **sync:** Run #116 — no new release, WeChat retry failed (CF 1010)
- **sync:** Log run #115 — no new release, WeChat retry failed (40125)
- **sync:** Run #114 — v2026.4.11 → v2026.4.12, blogs published, WeChat 40125
- Sync openclaw v2026.4.12 — Active Memory, LM Studio, 3 security fixes
- **sync:** Log run #113 — no new stable release (v2026.4.11 current)
- **sync:** Run #112 — no new stable release (v2026.4.11 current)
- **sync:** Run #111 — no new release, WeChat retry failed (40125)
- **sync:** Log run #109 — no new stable release (v2026.4.11 current)
- **sync:** Log no-new-release run #108 (v2026.4.11 unchanged)
- Log run #107 — no new stable release (v2026.4.11 unchanged)
- **sync:** Run #106 — no new release (v2026.4.11 current, v2026.4.12-beta.1 skipped)
- **sync:** Log run #105 — no new release (v2026.4.11)
- **sync:** Log run #104 — no new release, WeChat 40125 failure #16
- **sync:** Log run #103 — no new release (v2026.4.11)
- **sync:** Log run #102 — no new release, WeChat 40125 failure #15
- **sync:** Log run #101 — no new release (v2026.4.11)
- **sync:** Log run #100 — no new release (v2026.4.11)
- **sync:** Log run #99 — no new release, WeChat 40125 (14th failure)
- **sync:** Run #98 — no new release, WeChat 40125 retry #13 still failing
- **sync:** Log run #97 — no new release (v2026.4.11 unchanged)
- **sync:** Run #96 — no new release (v2026.4.11 unchanged)
- **sync:** Log run #95 — no new release (v2026.4.11)
- **sync:** Run #94 — no new release, WeChat retry #11 still 40125
- **sync:** Run #93 — no new release, WeChat 40125 failure #10
- **sync:** Log run #92 — no new release, WeChat 40125 retry #9
- **sync:** Run #91 — no new release, WeChat retry #8 failed (40125)
- **sync:** Run #90 — no new release (v2026.4.11 current)
- **sync:** Log run #89 — no new release (v2026.4.11 current)
- **sync:** Log run #88 — no new release, WeChat retry failed (40125)
- **sync:** Log run #87 — no new release (v2026.4.11 current)
- **sync:** Log run #86 — no new release, WeChat 40125 persists
- **intel:** Competitor report 2026-04-12
- **sync:** Log run #85 — WeChat retry failed (40125 invalid appsecret)
- **sync:** Log run #84 — no new release, WeChat appsecret still failing
- **sync:** Run #83 — v2026.4.11 WeChat retry failed (CF 1010)
- Sync state → v2026.4.11 (2026-04-12)
- **sync:** Run #82 — no new release, WeChat retry failed (40125)
- **sync:** Log run #81 — no new stable release (v2026.4.11-beta.1 skipped)
- **sync:** Log run #80 — no new release (v2026.4.10 current)
- **sync:** Log run #79 — no new release (v2026.4.10 unchanged)
- Log release check run #78 — no new stable release
- **sync:** Run #77 — no new release, WeChat retry failed (CF 1010)
- Log release check run #76 (no new stable release)
- Log release check run #75 — no new stable release
- **sync:** Publish v2026.4.10 blogs (recovery run)
- **sync:** Log run #74 — no new release (v2026.4.10)
- Run #73 — no new release, WeChat retry failed (40125)
- **sync:** Log run #72 — no new release (v2026.4.10)
- **sync:** Log no-new-release check 2026-04-11
- **sync:** Log release check run #71 — no new release (v2026.4.10)
- **sync:** Log run #70 — no new release (v2026.4.10)
- Log run #69 — no new release (v2026.4.10)
- Log release check run #68 — no new release (v2026.4.10)
- **sync:** Run #67 — no new release, WeChat retry failed (40125)
- **sync:** Run #66 — no new release (v2026.4.10)
- **sync:** Log release check run #65 — no new release (v2026.4.10)
- Advance sync state to v2026.4.10
- Sync OpenClaw v2026.4.10 — Active Memory, Codex, Teams actions
- **intel:** Competitor intelligence report 2026-04-11
- **sync:** Run #64 — no new release (v2026.4.9)
- Log release check run #63 — no new release (v2026.4.9)
- **sync:** Run #62 — no new release (v2026.4.9)
- Log release check run #61 — no new release (v2026.4.9)
- Log release check run #60 (no new release)
- Release check run #59 — no new release (v2026.4.9)
- Release check run #58 — no new release (v2026.4.9)
- **sync:** Run #57 — no new release (v2026.4.9 current)
- **sync:** Run #56 — no new release (v2026.4.9 unchanged)
- Release check run #55 — no new release (v2026.4.9)
- Release check run #54 — no new release (v2026.4.9)
- Release check run #53 — no new release (v2026.4.9)
- **sync:** Run #52 — no new release (v2026.4.9)
- **sync:** Run #51 — no new release (v2026.4.9)
- **sync:** Run #50 — no new release (v2026.4.9)
- **sync:** Run #49 — no new release (v2026.4.9 unchanged)
- **sync:** Release check run #48 — no new release (v2026.4.9)
- Release check run #47 — no new release (v2026.4.9)
- **sync:** Run #46 — no new release (v2026.4.9)
- Log release check run #45 — no new release (v2026.4.9)
- Release check run #44 — no new release (v2026.4.9)
- **sync:** Run #43 — no new release (v2026.4.9 current)
- Log release check run #42 — no new release (v2026.4.9)
- Competitor intel report 2026-04-10
- Release check run #41 — no new release (v2026.4.9)
- **sync:** Run #40 — no new release (v2026.4.9)
- **sync:** Run #39 — no new release (v2026.4.9 current)
- **sync:** Log run #38 — no new release, WeChat 40125 retry
- Release check run #37 — no new release (v2026.4.9)
- **sync:** Run #36 — no new release (v2026.4.9)
- **sync:** Run #35 — no new release (v2026.4.9 unchanged)
- Release check run #34 — no new release (v2026.4.9)
- Release check run #33 — no new release (v2026.4.9)
- **sync:** Run #32 — no new release (v2026.4.9 unchanged)
- Run #31 — no new release (v2026.4.9); bootstrap last-release on main
- **sync:** Run #30 — no new release (v2026.4.9 unchanged)
- **sync:** Log run #29 — no new release (v2026.4.9)
- Log run #28 — no new release (v2026.4.9)
- **sync:** Log run #27 — no new release (v2026.4.9)
- Log release check run #26 — no new release (v2026.4.9)
- Log release check run #25 — no new release (v2026.4.9)
- Log release check run #24 — no new release (v2026.4.9)
- **sync:** Run #23 — no new release (v2026.4.9 already synced)
- **sync:** Run #22 — no new release (v2026.4.9 unchanged)
- **sync:** Log run #21 — no new release (v2026.4.9 already synced)
- **sync:** V2026.4.9 WeChat retry (run #20) — 40125 appsecret error
- **intel:** Competitor intelligence report 2026-04-09
- **sync:** Release check 2026-04-09 run #19 — no new release
- **sync:** No new release check — v2026.4.8 (run #18, 2026-04-09)
- **sync:** Log release check run #17 — no new release (v2026.4.8)
- **sync:** Log run #16 — no new release (v2026.4.8)
- **sync:** Log release check run #15 — no new release (v2026.4.8)
- **sync:** Release check run #14 — no new release (v2026.4.8)
- **sync:** Publish openclaw v2026.4.8 blog + template updates
- **sync:** Log run #13 — no new release (v2026.4.8 unchanged)
- **sync:** Log run #12 — no new release (v2026.4.8)
- Log release check run #11 — no new release (v2026.4.8)
- Release check 2026-04-08 run #10 — no new release
- Release check run #9 — no new release (v2026.4.8)
- **sync:** Log no-new-release check run #8 (v2026.4.8)
- Log v2026.4.8 blog publish run #7 — channel stability focus
- Release check run #6 — no new release (v2026.4.8)
- Release check run #5 — no new release (v2026.4.8)
- **sync:** Release check 2026-04-08 run#4 — no new release (v2026.4.8)
- **sync:** Release check 2026-04-08 run #3 — no new release (v2026.4.8)
- Log release check 2026-04-08 — no new release (v2026.4.8)
- Log release check run #36 — no new release (v2026.4.7)

## [3.6.0] - 2026-04-08

### <!-- 0 -->🚀 Features

- Integrate graphify knowledge graph for sales intelligence
- **sync:** OpenClaw v2026.4.7 — Webhook Ingress, Inference Hub, Memory Wiki
- **intel:** Initial competitor intelligence report — 2026-04-07

### <!-- 1 -->🐛 Bug Fixes

- Make operator bilingual mode opt-in (disabled by default)

### <!-- 10 -->📦 Miscellaneous

- Openclaw v2026.4.5 — multilingual UI, new providers, WhatsApp fix
- Publish weekly insights #1 — WhatsApp B2B Sales (2026-04-06)

### <!-- 7 -->🏗️ Chores

- Changelog for v3.6.0 — graphify integration + bilingual opt-in
- Competitor intel report 2026-04-08
- **sync:** Run #35 — no new release (v2026.4.5)
- **sync:** Run #34 — no new release (v2026.4.5)
- Log release check run #33 — no new release (2026-04-08)
- Log release check run #32 — no new release (v2026.4.5)
- Log release check run #31 — no new release (v2026.4.5)
- Release check run #30 — no new release (v2026.4.5)
- **sync:** Log run #29 — no new openclaw release (v2026.4.5)
- **sync:** Release check run #28 — no new release (v2026.4.5)
- Log release check run #27 — no new release (v2026.4.5)
- Log release check run #26 — no new release (v2026.4.5)
- **sync:** Log no-new-release check 2026-04-07
- Log release check run #22 — no new release (v2026.4.5)
- **sync:** Log no-new-release check (21st run) 2026-04-07
- Log release check run #20 — no new release (v2026.4.5)
- **sync:** Log 19th release check — no new release (v2026.4.5)
- **sync:** Log release check run #18 — no new release (v2026.4.5)
- Release check 2026-04-07 (17th run) — no new release
- **sync:** Log run #16 — no new release (v2026.4.5 unchanged)
- Publish v2026.4.5 blogs (draft recovery)
- **sync:** Log release check run #15 — no new release (v2026.4.5)
- Log release check run #14 — no new release (v2026.4.5)
- Log release check 2026-04-07 (13th run) — no new release
- **sync:** Log 2026-04-07 release check — no new release (v2026.4.5)
- **sync:** Log release check run #11 — no new release
- **sync:** Log release check #10 — no new release (v2026.4.5)
- **sync:** Log 9th no-new-release check for v2026.4.5
- Log release check run #8 — no new release (v2026.4.5)
- **sync:** Log release check 2026-04-06 run 7 — no new release
- **sync:** Log release check 2026-04-06 (6th run) — no new release
- **sync:** Log release check (5th run) — no new release
- **sync:** No new release check 2026-04-06 (4th run) — v2026.4.5 already current
- **sync:** No new release check 2026-04-06 (3rd run) — v2026.4.5 already current
- **sync:** Log release check 2026-04-06 — no new release (v2026.4.5)
- **sync:** Advance release pointer v2026.4.2 → v2026.4.5
- **sync:** Log no-new-release check 2026-04-06

## [3.4.0] - 2026-04-05

### <!-- 0 -->🚀 Features

- Operator bilingual mode — English to customers, Chinese self-chat sync

### <!-- 7 -->🏗️ Chores

- Log release check 2026-04-05 — no new release

## [3.5.0] - 2026-04-04

### <!-- 0 -->🚀 Features

- One-liner installer with commercial funnel to ai.pulseagent.io
- **telegram:** Document per-account action configuration
- WhatsApp IP isolation for multi-tenant deployments

### <!-- 4 -->📝 Documentation

- Add OpenClaw upgrade guide with 2026.4.1 known issues

### <!-- 7 -->🏗️ Chores

- OpenClaw 2026.4.2 compatibility + reactionLevel docs
- Consolidate all links from ai.pulseagent.io to pulseagent.io/app
- Release check 2026-04-03 — no new release (still v2026.4.2)
- **sync:** Update upstream sync state to 2026-04-03
- No new openclaw release as of 2026-04-03
- Add release tracking baseline (v2026.4.2)
- Add upstream sync infrastructure
- Add root SKILL.md for ClawHub publishing

## [3.3.1] - 2026-04-02

### <!-- 1 -->🐛 Bug Fixes

- OpenClaw 2026.4.1 compatibility — full exec permissions & open Telegram

## [3.3.0] - 2026-03-31

### <!-- 0 -->🚀 Features

- Cherry-pick 3 ideas from OpenViking — dual-threshold, ranking, expand

### <!-- 10 -->📦 Miscellaneous

- Update README.md

## [3.2.0] - 2026-03-30

### <!-- 0 -->🚀 Features

- Telegram best practices — market-adaptive channels, bot commands, inline keyboards

## [3.1.0] - 2026-03-30

### <!-- 0 -->🚀 Features

- Upgrade to 4-layer anti-amnesia architecture (v2.0)
- Wire anti-amnesia operating protocol into workspace MD files
- Add 3-layer Anti-Amnesia system for persistent customer memory
- Open dmPolicy by default + control dashboard access
- Upgrade to 10-stage pipeline with full automation

### <!-- 1 -->🐛 Bug Fixes

- Add missing CRM Entry stage to all 8 README translations

### <!-- 10 -->📦 Miscellaneous

- Comprehensive hardening based on production audit
- Add ClavHub one-command install + fix git clone URLs

- Add "Option A: clawhub install b2b-sdr-agent" for OpenClaw users
- Fix git clone URLs to iPythoning/b2b-sdr-agent-template
- Both EN and CN README updated

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
- Initial release: B2B SDR Agent Template

Open-source template for building AI Sales Development Representatives
powered by OpenClaw's 7-layer context architecture.

- workspace/: 7-layer context system (Identity, Soul, Agents, User, Heartbeat, Memory, Tools)
- skills/: delivery-queue, supermemory, sdr-humanizer
- product-kb/: Product catalog structure + PI generator
- deploy/: One-click deployment scripts with skill profiles
- examples/: Heavy vehicles, electronics, textiles industry templates
- README in English + Chinese

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>

### <!-- 4 -->📝 Documentation

- Add 8-language README support


