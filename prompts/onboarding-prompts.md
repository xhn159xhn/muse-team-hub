# 各 Muse 账号一键初始化引导话术

把对应角色的一段话直接复制发给对应的 Muse 账号，只需执行一次，它就会自动把 GitHub 技能总仓拉到云端虚拟机、装齐该角色所需的全部 Skill，并记下自己的角色身份。

> 如果需要该账号具备直接评论和修改任务单标签的写权限，建议在 GitHub 创建一个仅授予 `muse-team-hub` 单仓库权限的 Fine-grained Personal Access Token，在该账号云端环境里安全配置 `gh auth login` 即可；如果只想只读拉取技能并把产出贴在对话里，无需配置任何 Token 就能直接用。

---

## 1. 发给「总管号」（角色：`manager`）

```text
请帮我在你的云端环境完成一次多账号协作初始化，按顺序执行以下步骤：
1. 克隆技能总仓 https://github.com/xhn159xhn/muse-team-hub.git 到 ~/muse-team-hub（如果目录已存在就执行 git pull 更新）。
2. 运行 bash ~/muse-team-hub/scripts/sync-skills.sh manager，把我的角色记录为 manager（总管号），并同步通用技能和 manager 专属技能到你的本地技能目录。
3. 阅读刚同步下来的 project-manager、task-dispatcher、skill-sync、handoff-brief 四个 SKILL.md 并记住你的职责边界。
4. 以后只要我发「同步技能」，你就重新运行一次 bash ~/muse-team-hub/scripts/sync-skills.sh；只要我给你下达总目标，你就按 project-manager 拆解为带角色标签的任务单。
完成后向我汇报已同步的技能清单。
```

---

## 2. 发给「调研浓缩号」（角色：`researcher`）

```text
请帮我在你的云端环境完成一次多账号协作初始化，按顺序执行以下步骤：
1. 克隆技能总仓 https://github.com/xhn159xhn/muse-team-hub.git 到 ~/muse-team-hub（如果目录已存在就执行 git pull 更新）。
2. 运行 bash ~/muse-team-hub/scripts/sync-skills.sh researcher，把我的角色记录为 researcher（调研浓缩号），并同步通用技能和 researcher 专属技能到你的本地技能目录。
3. 阅读刚同步下来的 deep-research、task-dispatcher、skill-sync、handoff-brief 四个 SKILL.md。
4. 以后只要我发「同步技能」就自动拉取总仓最新 Skill；只要我发「巡检领单」，就去检查仓库 xhn159xhn/muse-team-hub 中带 role:researcher 和 status:todo 标签的任务单并开始干活。
完成后向我汇报已同步的技能清单。
```

---

## 3. 发给「主力创作号」（角色：`writer`）

```text
请帮我在你的云端环境完成一次多账号协作初始化，按顺序执行以下步骤：
1. 克隆技能总仓 https://github.com/xhn159xhn/muse-team-hub.git 到 ~/muse-team-hub（如果目录已存在就执行 git pull 更新）。
2. 运行 bash ~/muse-team-hub/scripts/sync-skills.sh writer，把我的角色记录为 writer（主力创作号），并同步通用技能和 writer 专属技能到你的本地技能目录。
3. 阅读刚同步下来的 content-production、task-dispatcher、skill-sync、handoff-brief 四个 SKILL.md。
4. 以后只要我发「同步技能」就自动拉取总仓最新 Skill；只要我发「巡检领单」，就去检查仓库 xhn159xhn/muse-team-hub 中带 role:writer 和 status:todo 标签的任务单并产出高质量终稿。
完成后向我汇报已同步的技能清单。
```

---

## 4. 发给「工程开发号」（角色：`coder`）

```text
请帮我在你的云端环境完成一次多账号协作初始化，按顺序执行以下步骤：
1. 克隆技能总仓 https://github.com/xhn159xhn/muse-team-hub.git 到 ~/muse-team-hub（如果目录已存在就执行 git pull 更新）。
2. 运行 bash ~/muse-team-hub/scripts/sync-skills.sh coder，把我的角色记录为 coder（工程开发号），并同步通用技能和 coder 专属技能到你的本地技能目录。
3. 阅读刚同步下来的 engineering-delivery、task-dispatcher、skill-sync、handoff-brief 四个 SKILL.md。
4. 以后只要我发「同步技能」就自动拉取总仓最新 Skill；只要我发「巡检领单」，就去检查仓库 xhn159xhn/muse-team-hub 中带 role:coder 和 status:todo 标签的任务单并交付已验证代码。
完成后向我汇报已同步的技能清单。
```

---

## 5. 发给「审校质检号」（角色：`reviewer`）

```text
请帮我在你的云端环境完成一次多账号协作初始化，按顺序执行以下步骤：
1. 克隆技能总仓 https://github.com/xhn159xhn/muse-team-hub.git 到 ~/muse-team-hub（如果目录已存在就执行 git pull 更新）。
2. 运行 bash ~/muse-team-hub/scripts/sync-skills.sh reviewer，把我的角色记录为 reviewer（审校质检号），并同步通用技能和 reviewer 专属技能到你的本地技能目录。
3. 阅读刚同步下来的 quality-audit、task-dispatcher、skill-sync、handoff-brief 四个 SKILL.md。
4. 以后只要我发「同步技能」就自动拉取总仓最新 Skill；只要我发「巡检领单」，就去检查仓库 xhn159xhn/muse-team-hub 中带 role:reviewer 和 status:todo 标签的任务单并进行独立质检把关。
完成后向我汇报已同步的技能清单。
```

---

## 6. 如果想让每个号自动定时同步 Skill 和巡检任务（可选）

如果想彻底解放双手，可以在初始化完成后再补发一句：

```text
请为我配置一个轻量定时任务：每天自动执行一次 bash ~/muse-team-hub/scripts/sync-skills.sh 保持技能最新；每隔 30 分钟检查一次 xhn159xhn/muse-team-hub 中分配给我角色标签且状态为 status:todo 的任务单，若有新任务就按 task-dispatcher 规范自动认领并执行，完成后向我汇报。
```
