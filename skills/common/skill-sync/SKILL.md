---
name: skill-sync
description: 从统一的 GitHub 技能总仓拉取最新 SKILL.md 并按本账号分配的角色自动同步到本地技能目录。当用户要求同步技能、更新技能库或定时巡检技能变更时触发。
---

# 技能总仓同步规范

## 目标
无需手动逐个安装 Skill，直接从总仓 `https://github.com/xhn159xhn/muse-team-hub.git` 按当前账号的角色同步全部通用技能与角色专属技能。

## 执行步骤
1. 确认当前账号角色变量 `MUSE_ROLE`（可选值：`manager`、`researcher`、`writer`、`coder`、`reviewer`）。如果本地配置文件 `~/.muse-team-role` 已存在，优先读取其中记录的角色。
2. 定位本地总仓目录（默认 `~/muse-team-hub`）：
   - 若目录不存在，执行 `git clone https://github.com/xhn159xhn/muse-team-hub.git ~/muse-team-hub`。
   - 若目录已存在，进入目录执行 `git pull --rebase --autostash origin main`。
3. 运行同步脚本：
   ```bash
   bash ~/muse-team-hub/scripts/sync-skills.sh "$MUSE_ROLE"
   ```
4. 同步完成后，向用户或总控汇报：当前角色、总仓最新提交号、已同步生效的技能清单。

## 注意事项
- 仅修改本地工作副本，不要把敏感凭据或私有环境变量提交回总仓。
- 若存在多个角色需要同时承担，可用逗号传入，例如 `bash ~/muse-team-hub/scripts/sync-skills.sh "researcher,reviewer"`。
