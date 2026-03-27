# OpenClaw 能力速查表

## 🔍 联网与信息

| 能力 | 命令/工具 | 状态 | 示例 |
|------|----------|------|------|
| 联网搜索 | `web_search` | ⚠️ 需配置 Brave API Key | `web_search(query="AI news")` |
| 浏览器自动化 | `browser` | ✅ 可用 | `browser(action="open", url="...")` |
| 网页内容提取 | `web_fetch` | ✅ 可用 | `web_fetch(url="...")` |
| YouTube 字幕 | `web_fetch` | ✅ 可用 | 提取 YouTube 页面 |
| 网页监控 | `cron` + `web_fetch` | ✅ 已配置示例 | 每小时检查网页变化 |

## 📁 文件与系统

| 能力 | 命令/工具 | 状态 | 示例 |
|------|----------|------|------|
| 读文件 | `read` | ✅ 可用 | `read(path="file.txt")` |
| 写文件 | `write` | ✅ 可用 | `write(path="file.txt", content="...")` |
| 编辑文件 | `edit` | ✅ 可用 | `edit(path="file.txt", old_string="...", new_string="...")` |
| 执行命令 | `exec` | ✅ 可用 | `exec(command="ls -la")` |
| 精确计算 | 内置 | ✅ 可用 | 直接问数学问题 |

## 🧠 智能与记忆

| 能力 | 命令/工具 | 状态 | 示例 |
|------|----------|------|------|
| 长文总结 | 内置 | ✅ 可用 | 直接提供文本 |
| 多语言翻译 | 内置 | ✅ 可用 | "翻译这段文字" |
| 长期记忆 | `memory_search` / `memory_get` | ✅ 可用 | 自动搜索 MEMORY.md |
| 定时提醒 | `cron` | ✅ 可用 | `cron(action="add", job={...})` |

## 👨‍💻 开发工具

| 能力 | Skill | 状态 | 示例 |
|------|-------|------|------|
| GitHub 操作 | `github` | ✅ 已装 | `gh issue list` |
| Issue 自动修复 | `gh-issues` | ✅ 已装 | `/gh-issues owner/repo` |
| 代码分析 | 内置 | ✅ 可用 | 直接粘贴代码 |
| URL 缩短 | `xurl` | ✅ 已装 | 需配置 |

## 📱 平台集成

| 能力 | Skill | 状态 | 示例 |
|------|-------|------|------|
| 飞书文档 | `feishu_doc` | ✅ 已装 | 读写飞书文档 |
| 飞书表格 | `feishu_bitable_*` | ✅ 已装 | 操作多维表格 |
| 飞书云盘 | `feishu_drive` | ✅ 已装 | 文件管理 |
| 飞书消息 | `message` | ✅ 可用 | `message(action="send")` |
| 邮件管理 | `himalaya` | ✅ 已装 | 命令行邮件客户端 |

## 🎵 媒体与娱乐

| 能力 | Skill | 状态 | 示例 |
|------|-------|------|------|
| 天气查询 | `weather` | ✅ 已装 | `weather(location="北京")` |
| Spotify | `spotify-player` | ✅ 已装 | 控制播放 |
| 语音合成 | `sag` | ✅ 已装 | `tts(text="你好")` |
| 图像生成 | `openai-image-gen` | ✅ 已装 | 需配置 API Key |

## 💰 投资追踪 (新)

| 能力 | 工具 | 状态 | 示例 |
|------|------|------|------|
| 记录交易 | `portfolio.py` | ✅ 已创建 | `python scripts/portfolio.py buy AAPL 150 100` |
| 查看持仓 | `portfolio.py` | ✅ 已创建 | `python scripts/portfolio.py holdings` |
| 计算盈亏 | `portfolio.py` | ✅ 已创建 | `python scripts/portfolio.py profit AAPL 180` |
| 导出 CSV | `portfolio.py` | ✅ 已创建 | `python scripts/portfolio.py export` |

---

## 待完成配置

1. **Brave API Key** (联网搜索)
   ```bash
   openclaw configure --section tools.web.search
   # 或设置环境变量: export BRAVE_API_KEY=your_key
   ```

2. **npm 权限修复** (ClawHub 技能市场)
   ```bash
   sudo chown -R $(whoami):staff ~/.npm
   npm i -g clawhub
   ```

3. **图像生成 API Key** (可选)
   ```bash
   # 配置 OpenAI 或其他图像生成服务
   ```

## 快速命令

```bash
# 投资追踪
python ~/.openclaw/workspace/scripts/portfolio.py holdings
python ~/.openclaw/workspace/scripts/portfolio.py buy AAPL 150 100

# 系统状态
openclaw status

# 查看定时任务
openclaw cron list

# 查看技能列表
ls /usr/local/lib/node_modules/openclaw/skills/
```
