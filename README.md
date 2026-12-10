# 多号协作总仓（Muse Team Hub）

面向多 Muse 账号协同作业的 **GitHub 技能总仓 + 共享任务流水线模板**。解决两大痛点：

1. **Skill 一处维护、全员同步**：不用每个 Muse 账号逐个手动安装 Skill，统一改一次本仓库并推送，全部账号的云端虚拟机即可按角色自动拉取生效。
2. **统一派活、流水线接力**：用 GitHub Issues + 角色标签 + `outputs/` 目录作为共享任务板，实现调研、创作、开发、审校多账号自动领单、接力交接，最大化利用每个账号的 Token 额度。

## 角色分工与流水线

| 角色代号 | 角色名称 | 对应标签 | 核心职责 | 默认下一棒 |
| --- | --- | --- | --- | --- |
| `manager` | 总管号 | `role:manager` | 拆解总目标、发任务单、汇总终稿 | `researcher` |
| `researcher` | 调研浓缩号 | `role:researcher` | 消化长文档与网页，输出高密度简报替下游省 Token | `writer` |
| `writer` | 主力创作号 | `role:writer` | 只吃精炼简报，一次性高质量成稿 | `reviewer` |
| `coder` | 工程开发号 | `role:coder` | 编写并自测可运行代码与脚本 | `reviewer` |
| `reviewer` | 审校质检号 | `role:reviewer` | 独立干净视角挑刺、事实核查与终审定稿 | 完结 |

状态标签：`status:todo`（待认领）、`status:doing`（执行中）、`status:done`（已完成）、`status:blocked`（阻塞）。

## 三步快速上手

### 第一步：给每个 Muse 账号做一次 10 秒初始化
打开 `prompts/onboarding-prompts.md`，按你的账号分工把对应角色的一段话复制发给对应的 Muse 账号即可。该账号会自动克隆本仓库并执行 `scripts/sync-skills.sh` 装齐所有通用技能和本角色专属技能。

### 第二步：统一派活
- 方式 A（网页派活）：在 GitHub 仓库的 Issues 页面点击「New Issue -> 派活任务单」，写清目标与约束并勾选第一棒角色标签（例如 `role:researcher`）。
- 方式 B（只跟总管号说话）：直接把大目标发给总管号，让它拆成多张带标签的任务单。

### 第三步：以后新增或升级 Skill
只需要在本仓库的 `skills/common/<新技能名>/SKILL.md`（全员生效）或 `skills/<角色>/<新技能名>/SKILL.md`（该角色生效）新增或修改文件，然后推送到 `main` 分支，所有 Muse 账号在下次同步时即自动装好。

## 本地结构校验

```bash
node scripts/verify-hub.mjs
```
