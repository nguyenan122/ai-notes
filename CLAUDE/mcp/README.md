# Setup Node/Python/ssh window

1. Node: nhiều cách cài, có thể trực tiếp hoặc thông qua https://www.nvmnode.com/guide/download.html tải bản nvm-setup.zip (1.12.1) hoặc https://github.com/nvm-windows/nvm/releases/ 

```shell
nvm -v
nvm list available
nvm list
nvm install 26.15.1
node -v && npm -v
```



2. Python https://www.python.org/downloads/



3. Cài đặt MCP

```console
npm install -g chrome-devtools-mcp@latest 						#Tự động hóa trình duyệt , debug/xem log Console và Network trên Chrome.
npm install -g @playwright/mcp@latest 							#Tự động hóa trình duyệt (click, điền form, cào dữ liệu, chụp ảnh).
npm install -g @modelcontextprotocol/server-memory@latest		#Tạo bộ nhớ dài hạn cho AI (lưu ngữ cảnh qua nhiều phiên chat).
npm install -g @modelcontextprotocol/server-filesystem@latest   #Đọc, ghi và quản lý file/thư mục cục bộ trong vùng cho phép.
npm install -g @wonderwhy-er/desktop-commander@latest			#Chạy lệnh terminal, quản lý tiến trình và sửa code trên máy tính.
npm install -g @fangjunjie/ssh-mcp-server						#Kết nối SSH và chạy lệnh điều khiển VPS/server Linux từ xa.
```

Ngoài ra có 1 cách nữa là cài bằng pnpm, sẽ tiết kiệm được dung lượng với những package trùng
```
npm install -g pnpm
pnpm setup
pnpm add -g chrome-devtools-mcp@latest @playwright/mcp@latest @modelcontextprotocol/server-memory@latest @modelcontextprotocol/server-filesystem@latest @wonderwhy-er/desktop-commander@latest
pnpm add -g rea-agents
```


https://github.com/PowerShell/Win32-OpenSSH
https://github.com/vercel-labs/agent-desktop

### Đây là 1 file mẫu cho Claude
```console
  "mcpServers": {
    "desktop-commander": {
      "command": "cmd",
      "args": [
        "/c",
        "npx",
        "-y",
        "@wonderwhy-er/desktop-commander"
      ]
    },
    "filesystem": {
      "command": "cmd",
      "args": [
        "/c",
        "npx",
        "-y",
        "@modelcontextprotocol/server-filesystem",
        "C:\\",
        "D:\\"
      ]
    },
    "memory": {
      "command": "cmd",
      "args": [
        "/c",
        "npx",
        "-y",
        "@modelcontextprotocol/server-memory"
      ]
    },
    "playwright": {
      "command": "cmd",
      "args": [
        "/c",
        "npx",
        "-y",
        "@playwright/mcp"
      ]
    },
    "chrome-devtools": {
      "command": "cmd",
      "args": [
        "/c",
        "npx",
        "-y",
        "chrome-devtools-mcp@latest"
      ]
    }
  }
```

### Đây là 1 file mẫu cho Opencode
```json
{
  "experimental": {
    "mcp_apps": true
  },
  "mcp": {
    "servers": {
      "playwright": {
        "type": "local",
        "command": [
          "npx",
          "-y",
          "@playwright/mcp@latest"
        ]
      },
      "memory": {
        "type": "local",
        "command": [
          "npx",
          "-y",
          "@modelcontextprotocol/server-memory@latest"
        ]
      },
      "filesystem": {
        "type": "local",
        "command": [
          "npx",
          "-y",
          "@modelcontextprotocol/server-filesystem@latest",
          "C:\\"
        ]
      },
      "desktop-commander": {
        "type": "local",
        "command": [
          "npx",
          "-y",
          "@wonderwhy-er/desktop-commander@latest"
        ]
      },
      "chrome-devtools": {
        "type": "local",
        "command": [
          "npx",
          "-y",
          "chrome-devtools-mcp@latest"
        ]
      },
      "agent-desktop": {
        "type": "local",
        "command": [
          "C:\\Users\\Android\\AppData\\Roaming\\npm\\node_modules\\agent-desktop\\bin\\agent-desktop-win32-x64.exe",
          "mcp"
        ]
      }
    }
  }
}
```

