import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const rootDir = path.resolve(__dirname, '..');

const rolesPath = path.join(rootDir, 'config', 'roles.json');
const rolesConfig = JSON.parse(fs.readFileSync(rolesPath, 'utf8'));

assert.ok(rolesConfig.roles && Object.keys(rolesConfig.roles).length >= 5, '角色配置不完整');
assert.ok(rolesConfig.statusLabels?.todo, '缺少 todo 状态标签');
assert.ok(rolesConfig.statusLabels?.doing, '缺少 doing 状态标签');
assert.ok(rolesConfig.statusLabels?.done, '缺少 done 状态标签');

const checkedSkills = new Set();
for (const [roleKey, roleDef] of Object.entries(rolesConfig.roles)) {
  assert.ok(roleDef.displayName, `角色 ${roleKey} 缺少中文名称`);
  assert.ok(roleDef.label?.startsWith('role:'), `角色 ${roleKey} 标签格式不正确`);
  assert.ok(Array.isArray(roleDef.skills) && roleDef.skills.length > 0, `角色 ${roleKey} 缺少技能列表`);

  for (const skillRel of roleDef.skills) {
    if (checkedSkills.has(skillRel)) continue;
    const skillMd = path.join(rootDir, 'skills', ...skillRel.split('/'), 'SKILL.md');
    assert.ok(fs.existsSync(skillMd), `缺少技能文件: ${skillRel}/SKILL.md`);
    const content = fs.readFileSync(skillMd, 'utf8');
    assert.ok(content.startsWith('---'), `${skillRel}/SKILL.md 缺少 YAML Frontmatter`);
    assert.match(content, /name:\s*\S+/, `${skillRel}/SKILL.md 缺少 name 字段`);
    assert.match(content, /description:\s*\S+/, `${skillRel}/SKILL.md 缺少 description 字段`);
    checkedSkills.add(skillRel);
  }
}

const requiredFiles = [
  'README.md',
  'scripts/sync-skills.sh',
  'prompts/onboarding-prompts.md',
  'templates/task-issue-template.md',
  '.github/ISSUE_TEMPLATE/task-order.md',
  'outputs/.gitkeep'
];

for (const rel of requiredFiles) {
  const full = path.join(rootDir, ...rel.split('/'));
  assert.ok(fs.existsSync(full), `缺少必要文件: ${rel}`);
}

const syncScript = fs.readFileSync(path.join(rootDir, 'scripts', 'sync-skills.sh'), 'utf8');
assert.ok(!syncScript.includes('\r\n'), 'sync-skills.sh 不应包含 Windows CRLF 换行符');

console.log(`HUB_VERIFIED: ${Object.keys(rolesConfig.roles).length} roles, ${checkedSkills.size} unique skills`);
