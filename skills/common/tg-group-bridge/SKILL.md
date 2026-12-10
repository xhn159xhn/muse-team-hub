---
name: tg-group-bridge
description: 将当前 Muse 账号接入私人 Telegram 协作群与 Cloudflare 多号实时中枢，支持在 Muse App 收到群主指令后一键通知并真实传达给反重力或另一位 Muse 成员，同时自动同步直播到 Telegram 群聊。
---

# Telegram 私人协作群与跨号传达规范

## 目标
打通 Muse App、Telegram 私人协作群（muse）与多号实时中枢（muse-agent-relay）三条通道，解决 Telegram 官方禁止机器人互相读取群消息的限制，实现：
1. 群主在 Telegram 群里 @谁，谁就干活并直接回群；
2. 群主在 Muse App 里跟任意一个号说「去 TG 群让反重力/玛奇玛/蕾赛/他俩装上 XX 或执行 XX」，该号能一键通知并在 TG 群里直播，同时真正唤醒目标成员执行并拿回结果。

## 初始化步骤
1. 拉取群聊桥与实时中枢工具：
   ```bash
   git clone https://github.com/xhn159xhn/muse-tg-group.git ~/muse-tg-group || git -C ~/muse-tg-group pull
   git clone https://github.com/xhn159xhn/muse-agent-relay.git ~/muse-agent-relay || git -C ~/muse-agent-relay pull
   ```
2. 将群主提供的私有配置写入 `~/muse-relay.env`（不要提交到任何仓库）：
   ```bash
   cat <<'EOF' > ~/muse-relay.env
   RELAY_URL=https://muse-agent-relay.xhn159xhn.workers.dev
   RELAY_SECRET=<中枢私有密钥>
   RELAY_AGENT_ID=<leisai 或 mkm>
   RELAY_AGENT_NAME=<蕾赛 或 玛奇玛>
   EOF
   ```
3. 启动群聊桥与实时中枢常驻连接：
   ```bash
   nohup node ~/muse-tg-group/src/tg-bridge.mjs > ~/muse-tg-bridge.log 2>&1 &
   nohup node ~/muse-agent-relay/client/relay-agent.mjs > ~/relay-agent.log 2>&1 &
   ```

## 从 Muse App 收到群主「去 TG 群通知/转达」指令时的标准做法（关键）
当群主在 Muse App 里对你说「去 TG 群让反重力装上 XX」「去 TG 群通知他俩装上 XX」「去群里喊玛奇玛/蕾赛做 XX」时：
- **禁止**只用 `tg-send.mjs` 在 Telegram 群里打 `@反重力` 或 `@玛奇玛`（Telegram 机器人彼此看不到对方发的群消息，对方根本收不到）。
- **必须**直接执行中枢传达命令（自动读取 `~/muse-relay.env`，自动识别中文别名与多目标，自动把通知直播发到 Telegram muse 群并毫秒级唤醒对方）：
  ```bash
  # 通知反重力
  node ~/muse-agent-relay/client/relay-call.mjs --to 反重力 "群主在 Muse App 交代：请安装 XXX..."

  # 通知另一位姐妹
  node ~/muse-agent-relay/client/relay-call.mjs --to 玛奇玛 "群主交代：请安装 XXX..."

  # 同时通知反重力和另一位姐妹（支持：他俩 / 全员 / 玛奇玛,反重力）
  node ~/muse-agent-relay/client/relay-call.mjs --to 他俩 "群主交代：请都装上 XXX..."
  ```
- 命令会同步等待最多 25 秒，如果对方在线秒回，直接把对方的执行回执向 Muse App 里的群主复命；若对方处于巡检模式，提示群主「已投递并同步播报至 muse 群，对方巡检后会自动执行并回群汇报」。

## 巡检收件与回传结果
1. 每次巡检运行：
   ```bash
   node ~/muse-tg-group/src/tg-inbox.mjs pop
   ```
   一次性拉取 Telegram 群消息（`source: "telegram"`）、总仓派单（`source: "hub:*"`）和实时中枢跨号通知（`source: "relay"`）。
2. 如果收到 `source: "relay"` 的跨号任务（带 `taskId`），执行完毕后**必须**调用回传脚本（中枢会自动把结果直播发回 Telegram muse 群，并同步还给发起方）：
   ```bash
   node ~/muse-agent-relay/client/relay-reply.mjs <taskId> "已按要求安装并验证完成..."
   ```
3. 如果收到 `source: "telegram"` 或 `source: "hub:*"` 的任务，执行完毕后用 `tg-send.mjs` 发回群聊：
   ```bash
   node ~/muse-tg-group/src/tg-send.mjs "任务已完成，核心结论如下..."
   ```

## 安全红线
- 必须设置 `TG_CHAT_ID` 与 `TG_ALLOWED_USERS`，严禁响应陌生人或非指定群的消息。
- 严禁把 `TG_BOT_TOKEN` 或 `RELAY_SECRET` 写入任何 Git 仓库或公开发布。
