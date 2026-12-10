---
name: task-dispatcher
description: 按当前账号角色巡检共享 GitHub 任务板中的待办任务单，自动认领、执行、归档产出并流转标签到下一角色。当用户要求巡检任务、领单干活或交接下一棒时触发。
---

# 共享任务板自动接单与流转规范

## 目标
将多个 Muse 账号串成标准化流水线：各号只认领属于自己角色标签的任务，产出直接写入共享仓库与评论，再把标签流转给下一道工序，彻底消除手动复制粘贴。

## 角色与标签映射
- `manager` -> `role:manager`
- `researcher` -> `role:researcher`
- `writer` -> `role:writer`
- `coder` -> `role:coder`
- `reviewer` -> `role:reviewer`

状态标签：`status:todo`（待认领）、`status:doing`（执行中）、`status:done`（已完成）、`status:blocked`（阻塞）。

## 标准接单流程
1. 先同步总仓最新代码与技能（调用 `skill-sync`）。
2. 查询 GitHub 仓库 `xhn159xhn/muse-team-hub` 中同时带有本角色标签和 `status:todo` 的开放 Issue：
   ```bash
   gh issue list -R xhn159xhn/muse-team-hub --state open --label "role:<本角色>" --label "status:todo" --limit 5
   ```
   若当前环境未登录 `gh`，可通过公开 API 查询只读任务列表并按用户指示回报。
3. 认领最早的一条任务：
   - 移除 `status:todo`，添加 `status:doing`。
   - 在 Issue 下回复一句认领回执（注明账号角色与预计完成内容）。
4. 严格按照本角色专属技能完成任务，并尽量控制上下文长度以节省 Token。
5. 交付产出与流转下一棒：
   - 将长篇正文、代码或调研报告保存到 `outputs/task-<issue编号>/<角色名>-output.md`（若已配置写权限则提交推送），并在 Issue 评论区贴出 300 字以内精炼交接摘要（遵循 `handoff-brief`）。
   - 查看任务单中指定的下一角色（或遵循 `config/roles.json` 中的 `nextRole`）：
     - 若存在下一角色：移除本角色标签与 `status:doing`，添加下一角色标签与 `status:todo`。
     - 若本角色为终审或无下一角色：移除 `status:doing`，添加 `status:done` 并关闭或标记待用户验收。
6. 若遇到缺少必要信息或需要人工授权的情况，改为添加 `status:blocked` 并在评论写明卡点。
