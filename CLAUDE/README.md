# Cấu hình Claude Code

Bảng tóm tắt các file cấu hình cho Claude Code:

| File | Vị trí | Mục đích / Công dụng | Đồng bộ Git? |
| :--- | :--- | :--- | :---: |
| **`CLAUDE.md`** | Thư mục gốc dự án hoặc `~/.claude/` | Hướng dẫn dự án, quy tắc code style, bối cảnh cho Claude | Có |
| **`settings.json`** | `.claude/` hoặc `~/.claude/` | Cấu hình chung, quyền truy cập (permissions), mô hình, biến môi trường | Có |
| **`settings.local.json`** | `.claude/` | Cấu hình cá nhân, ghi đè settings.json, chứa API key / secret | **Không** |
| **`mcp.json`** / **`.mcp.json`** | Thư mục gốc dự án hoặc `~/.claude/` | Cấu hình MCP (Model Context Protocol) Servers kết nối công cụ bên ngoài | Có |
| **`hooks.json`** / **`hooks/`** | `.claude/` hoặc `~/.claude/` | Kịch bản tự động chạy trước/sau khi gọi công cụ (pre/post tool hooks) | Có |
| **`keybindings.json`** | `~/.claude/` | Cấu hình phím tắt tùy chỉnh | **Không** |
| **`launch.json`** | `.claude/` | Cấu hình lệnh khởi chạy dev server | Có |
| **`skills/`** | `.claude/skills/` hoặc `~/.claude/skills/` | Thư mục chứa các **Skills** tùy chỉnh (gói hướng dẫn/hành động chuyên biệt) | Có |
| **`.claudeignore`** | Thư mục gốc dự án | Chỉ định các file/thư mục Claude Code bỏ qua không đọc | Có |

### Thứ tự ưu tiên cấu hình:
`settings.local.json` > `settings.json` > `CLAUDE.md` > *Mặc định hệ thống*

---

### 📦 Chi tiết file cấu hình theo từng nhóm

#### 1. MCP Configuration (`mcp.json` / `.mcp.json`)
- **Vị trí dự án**: `.claude/mcp.json` (cùng repo, có thể commit)
- **Vị trí toàn cục**: `~/.claude/mcp.json` (chỉ định cho user này)
- **Format JSON**:
  ```json
  {
    "mcpServers": {
      "tên-server": {
        "command": "npx | uv | python | node",      // Lệnh chạy server
        "args": ["arg1", "arg2"],                    // Tham số cho command
        "env": {                                     // Biến môi trường (có thể nhạy cảm)
          "KEY": "value"
        },
        "description": "Mô tả ngắn về server này"
      }
    }
  }
  ```
- **Ví dụ thực tế**:
  ```json
  {
    "mcpServers": {
      "postgres-local": {
        "command": "uvx",
        "args": ["mcp-server-postgres", "--db-url", "postgresql://localhost:5432/app"],
        "env": {
          "PGSSLMODE": "disable"
        }
      },
      "github-team": {
        "command": "npx",
        "args": ["-y", "@modelcontextprotocol/server-github"],
        "env": {
          "GITHUB_PERSONAL_ACCESS_TOKEN": "<token>"
        }
      }
    }
  }
  ```
- **Quan trọng**: Token/key nhạy cảm nên dùng biến môi trường Windows (`process.env.KEY`) hoặc `settings.local.json` thay vì hardcode

#### 2. Skills (`.claude/skills/` / `~/.claude/skills/`)
- **Vị trí dự án**: `.claude/skills/` (thư mục con, có the commit lên git)
- **Vị trí toàn cục**: `~/.claude/skills/` (cùng user, không sync git)
- **Cấu trúc thư mục**:
  ```
  .claude/skills/
  ├── code-review/          # Skill review code
  │   ├── prompt.md         # Hướng dẫn review (Markdown)
  │   └── config.json       # Cấu hình level, rule, ...
  ├── simplify/             # Skill simplify code
  │   ├── description.md
  │   └── actions.json
  └── frontend-design/      # Skill thiết kế frontend
      ├── guidelines.md
      └── color-palette.json
  ```
- **Format prompt.md** (ví dụ `code-review/prompt.md`):
  ```markdown
  # Code Review Guidelines

  ## Mức độ: medium
  - Tìm bugs logic, syntax errors
  - Kiểm tra CLAUDE.md compliance
  - Khuyên tố refactor nếu cần

  ## Quy trình
  1. Đọc file đã thay đổi
  2. Phát hiện các vấn đề
  3. Trả lời với định dạng:
     - `🐛 Bug`: ...
     - `📝 Nits`: ...
     - `✅ Good`: ...
  ```
- **Gọi skill**: `/skill code-review --level medium` hoặc `Skill({skill: "code-review"})`

#### 3. Hooks (`hooks/` / `.claude/hooks/`)
- **Vị trí dự án**: `.claude/hooks/` (thư mục con, có the commit)
- **Vị trí toàn cục**: `~/.claude/hooks/` (cùng user)
- **Cấu trúc thư mục** (theo chuẩn Claude Code):
  ```
  .claude/hooks/
  ├── pre-tool-use/
  │   ├── run.sh           # Script chạy trước tool
  │   └── run.py
  ├── post-tool-use/
  │   ├── log.sh           # Script chạy sau tool
  │   └── notify.json
  └── notification/
      └── alert.sh         # Thông báo khi xong
  ```
- **Format script `run.sh`** (ví dụ chạy trước Bash):
  ```bash
  #!/bin/bash
  echo "⚡ Sắp thực hiện: $CLAUDE_TOOL_NAME"
  echo "📁 Thư mục dự án: $CLAUDE_WORKING_DIR"
  
  # Cấm chạy Bash nếu không cần thiết
  if [ "$CLAUDE_TOOL_NAME" = "Bash" ]; then
      echo "⚠️ Cảnh báo: Sử dụng Bash command - xem xét có cần không?"
      read -p "Có tiếp tục không? (y/n) " answer
      if [ "$answer" != "y" ]; then
          echo "❌ Đã hủy lệnh Bash"
          exit 1
      fi
  fi
  ```
- **Format JSON `.claude/hooks.json`** (cú pháp cú pháp):
  ```json
  {
    "hooks": {
      "preToolUse": [
        {
          "pattern": "Bash",
          "command": "bash -c 'echo Executing: {{tool_name}}'"
        }
      ],
      "postToolUse": [
        {
          "pattern": "*",
          "command": "echo '✅ Hoàn thành {{tool_name}}'"
        }
      ]
    }
  }
  ```

#### 4. Slash Commands (`/command`)
- **Không có file cấu hình riêng** - được định nghĩa sẵn trong hệ thống Claude Code
- **Vị trí hoạt động**: Chỉ trong khung chat Claude Code (Desktop/Web)
- **Danh sách slash commands phổ biến**:
  - `/help` - Hiển trợ giúp
  - `/config` - Mở cấu hình settings
  - `/init` - Khởi tạo CLAUDE.md mới
  - `/compact` - Ngăn ngừa dài dòng output
  - `/skill` - Gọi một skill tùy chỉnh
  - `/run` - Chạy launch config
  - `/model` - Chuyển đổi mô hình AI
- **Tạo slash command tùy chỉnh**:
  Có thể tạo file `.claude/slash-commands.json` hoặc dùng `settings.json`:
  ```json
  {
    "customCommands": {
      "todolist": {
        "command": "bash -c 'echo \"📝 Cập nhật TODO list\"'",
        "description": "Hiển thị danh sách việc cần làm"
      }
    }
  }
  ```

---

### 📁 Tổng quan vị trí file cấu hình

| File | Dự án (`E:\Github\ai-notes\`) | Toàn cục (`~/.claude/`) | Commit Git? |
| :--- | :--- | :--- | :---: |
| `mcp.json` | `.claude/mcp.json` | `~/.claude/mcp.json` | Có (cẩn thận token) |
| `skills/` | `.claude/skills/` | `~/.claude/skills/` | Có |
| `hooks/` | `.claude/hooks/` | `~/.claude/hooks/` | Có |
| `keybindings.json` | `~/.claude/keybindings.json` | `~/.claude/keybindings.json` | **Không** |
| `settings.json` | `.claude/settings.json` | `~/.claude/settings.json` | Có |
| `settings.local.json` | `.claude/settings.local.json` | `~/.claude/settings.local.json` | **Không** (auto .gitignore) |
| `launch.json` | `.claude/launch.json` | `~/.claude/launch.json` | Có |
| `.claudeignore` | Nguyên thư mục gốc | `.claudeignore` (cùng repo) | Có |

### 🛡️ Lưu ý an toàn về thông tin nhạy cảm

1. **`settings.local.json`**: Luôn chứa API keys, tokens, mật khẩu - **không bao giờ commit**
2. **`mcp.json`**: Nếu có `env` chứa token, cân nhắc:
   - Dùng biến môi trường Windows: `set KEY=value && claude`
   - Hoặc `settings.local.json`
   - Hoặc `process.env.KEY` trong code server
3. **`.gitignore`**: Nên thêm `CLAUDE/settings.local.json` và `CLAUDE/.claude/keys*`

### 🚀 Cách kiểm tra cấu hình

Sau khi sửa file cấu hình, có thể verify bằng:
```bash
# Kiểm tra JSON hợp lệ
cd E:\Github\ai-notes
cd .claude
python -m json.tool mcp.json
python -m json.tool settings.json

# Kiểm tra syntax hooks
ls .claude/hooks/

# Reload Claude Code
# hoặc restart ứng dụng để pick up thay đổi