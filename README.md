
<a><img src="https://github.com/kymjs/QingYuNote-Skill/blob/main/icon.png?raw=true" width="240px" height="240px" alt="轻羽云笔记"/></a>   

# [轻羽云笔记](https://note.kymjs.com) Agent Skill

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)

供 [Cursor](https://cursor.com)、[OpenClaw](https://github.com/openclaw/openclaw)、[Claude Code](https://code.claude.com/docs/en/skills)、[Hermes Agent](https://hermes-agent.nousresearch.com/docs/user-guide/features/skills) 等 Agent 通过**固定本机 HTTP API**（`http://127.0.0.1:49152`）读写笔记。

本仓库与任何笔记应用**相互独立**，仅描述 API 约定。参考实现客户端为**轻羽云笔记**桌面版；其他兼容实现亦可使用同一 Skill。

| 文档 | 读者 |
|------|------|
| [SKILL.md](SKILL.md) | Agent（能力说明、错误处理、调用顺序） |
| [openapi.yaml](openapi.yaml) | Agent / 开发者（路径、请求与响应 schema） |
| 本 README | 用户（安装、获取 Token、验证） |

## 连接参数（固定）

| 参数 | 值 |
|------|------|
| Base URL | `http://127.0.0.1:49152` |
| 认证 | `Authorization: Bearer <token>` |

无需 `config.json`；端口与地址已写在 `SKILL.md` 与 `openapi.yaml` 中。Token 由用户在兼容客户端的 **Agent 设置** 中复制，在 Agent **首次使用时口头或粘贴提供**（勿提交到 Git）。

## 包含文件

| 文件 | 说明 |
|------|------|
| `SKILL.md` | Agent 能力说明（安装到 skills 目录） |
| `openapi.yaml` | HTTP API 定义（含 schema 与错误体） |
| `LICENSE` | Apache License 2.0 全文 |
| `NOTICE` | 版权与归属说明 |

## 安装 Skill

将整个目录复制到 Agent 的 skills 路径（目录名建议 `qingyu-note-desktop-api`）：

**Cursor（用户级）**

```bash
mkdir -p ~/.cursor/skills
cp -R . ~/.cursor/skills/qingyu-note-desktop-api
```

**Cursor（项目级）**

```bash
mkdir -p .cursor/skills
cp -R . .cursor/skills/qingyu-note-desktop-api
```

**OpenClaw**

```bash
mkdir -p ~/.openclaw/skills
cp -R . ~/.openclaw/skills/qingyu-note-desktop-api
```

**Claude Code（用户级）**

```bash
mkdir -p ~/.claude/skills
cp -R . ~/.claude/skills/qingyu-note-desktop-api
```

**Claude Code（项目级）**

```bash
mkdir -p .claude/skills
cp -R . .claude/skills/qingyu-note-desktop-api
```

**Hermes Agent（全局）**

```bash
mkdir -p ~/.hermes/skills
cp -R . ~/.hermes/skills/qingyu-note-desktop-api
```

**Hermes Agent（项目级，可选）**

```bash
mkdir -p skills
cp -R . skills/qingyu-note-desktop-api
```

具体路径以你所用 Agent 的文档为准。

## 获取 Token（用户操作）

以轻羽云笔记为例：

1. 打开桌面端 **设置 → Agent 设置**
2. 开启 **本机 Agent API**（应用监听 `http://127.0.0.1:49152`）
3. 复制 **连接 Token**，在 Agent 首次使用时提供给 Agent

其他兼容客户端请在各自的 Agent 设置中获取 Token。

## 验证连通

```bash
export TOKEN='粘贴的-token'
curl -sS -H "Authorization: Bearer $TOKEN" http://127.0.0.1:49152/v1/health
```

成功时返回 JSON，例如 `{"ok":true,"version":"..."}`。

若 **连接被拒绝或超时**：确认桌面端已运行且已开启本机 Agent API。若返回 **401**：Token 无效，请重新复制。详见 [SKILL.md](SKILL.md) 中的失败处理表。

## API 能力摘要

- `GET /v1/health` — 健康检查
- `GET /v1/notes` — 列出可读笔记（无正文）
- `GET /v1/notes/{id}` — 读取单条（含 Markdown 正文）
- `POST /v1/notes` — 新建
- `PATCH /v1/notes/{id}` — 更新（`tags` 为整包替换）
- `DELETE /v1/notes/{id}` — 移入回收站（非永久删除）

写入类响应可能含 `sync` 字段；`sync.success: false` 不表示本地写入失败。错误响应通常为 `{ "error", "message" }`。

## 发布压缩包（可选）

```bash
./pack.sh
# 生成 dist/note-agent-skill.zip（含 SKILL.md、openapi.yaml、LICENSE、NOTICE）
```

## 许可

本项目采用 [Apache License 2.0](LICENSE) 开源。

```
Copyright 2026 张涛

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```

SPDX-License-Identifier: Apache-2.0
