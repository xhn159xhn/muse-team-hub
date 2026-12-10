#!/usr/bin/env bash
set -euo pipefail

# 用法: bash scripts/sync-skills.sh [角色列表，如 researcher 或 researcher,reviewer] [目标技能目录]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ROLE_FILE="$HOME/.muse-team-role"

ROLES_INPUT="${1:-}"
if [[ -z "$ROLES_INPUT" && -f "$ROLE_FILE" ]]; then
  ROLES_INPUT="$(tr -d ' \r\n' < "$ROLE_FILE")"
fi

if [[ -z "$ROLES_INPUT" ]]; then
  echo "请指定角色，例如: bash scripts/sync-skills.sh researcher"
  echo "可选角色: manager, researcher, writer, coder, reviewer"
  exit 1
fi

printf '%s\n' "$ROLES_INPUT" > "$ROLE_FILE"

# 自动探测或使用指定的本地技能目录
TARGET_DIR="${2:-${MUSE_SKILLS_DIR:-$HOME/.muse/skills}}"
mkdir -p "$TARGET_DIR"

echo "[1/3] 正在拉取技能总仓最新内容..."
if [[ -d "$REPO_DIR/.git" ]]; then
  git -C "$REPO_DIR" pull --rebase --autostash origin main || true
fi

sync_skill_folder() {
  local rel_path="$1"
  local src="$REPO_DIR/skills/$rel_path"
  if [[ ! -d "$src" ]]; then
    echo "  跳过不存在的技能目录: $rel_path"
    return
  fi
  local skill_name
  skill_name="$(basename "$src")"
  local dst="$TARGET_DIR/$skill_name"
  rm -rf "$dst"
  mkdir -p "$dst"
  cp -R "$src/." "$dst/"
  echo "  已同步技能: $skill_name <- skills/$rel_path"
}

echo "[2/3] 同步全员通用技能..."
for d in "$REPO_DIR"/skills/common/*; do
  [[ -d "$d" ]] && sync_skill_folder "common/$(basename "$d")"
done

echo "[3/3] 按角色同步专属技能 ($ROLES_INPUT)..."
IFS=',' read -ra ROLE_LIST <<< "$ROLES_INPUT"
for role in "${ROLE_LIST[@]}"; do
  role_clean="$(echo "$role" | tr -d ' \r\n')"
  if [[ -d "$REPO_DIR/skills/$role_clean" ]]; then
    for d in "$REPO_DIR"/skills/"$role_clean"/*; do
      [[ -d "$d" ]] && sync_skill_folder "$role_clean/$(basename "$d")"
    done
  else
    echo "  警告: 未找到角色目录 skills/$role_clean"
  fi
done

echo "完成! 技能已同步到: $TARGET_DIR"
echo "当前总仓提交: $(git -C "$REPO_DIR" rev-parse --short HEAD 2>/dev/null || echo 'local')"
