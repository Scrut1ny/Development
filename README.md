- OpenCode + GLM + Sleev + Context7 + Ponytail

## OpenCode

<details>
<summary>Select to view...</summary>

### Installation
- Arch Linux ([package](https://archlinux.org/packages/extra/x86_64/opencode/))
```bash
sudo pacman -S opencode
```

---

### [Setup Z.ai (GLM)](https://docs.z.ai/devpack/tool/opencode)

- Authenticate
```bash
opencode auth login zai-coding-plan
```

---

### [Setup MCP(s)](https://opencode.ai/docs/mcp-servers)

- Set z.ai API key environment variable
```bash
export Z_AI_API_KEY="YOUR_API_KEY"
```
- Recover API key from OpenCode
```
sqlite3 -noheader "$HOME/.local/share/opencode/opencode.db" "SELECT json_extract(value, '$.key') FROM credential WHERE label = 'Z.AI Coding Plan';"
```

- Vision MCP server (local) - [*Reference*](https://docs.z.ai/devpack/mcp/vision-mcp-server#opencode)
```bash
opencode mcp add zai-vision --global \
  --env Z_AI_API_KEY="$Z_AI_API_KEY" \
  --env Z_AI_MODE=ZAI \
  -- npx -y @z_ai/mcp-server
```
```bash
opencode mcp remove zai-vision
```
- Web Search MCP server (remote) - [*Reference*](https://docs.z.ai/devpack/mcp/search-mcp-server#opencode)
```bash
opencode mcp add web-search-prime --global \
  --url https://api.z.ai/api/mcp/web_search_prime/mcp \
  --header "Authorization=Bearer $Z_AI_API_KEY"
```
```bash
opencode mcp remove web-search-prime
```
- Web Reader MCP server (remote) - [*Reference*](https://docs.z.ai/devpack/mcp/reader-mcp-server#opencode)
```bash
opencode mcp add web-reader --global \
  --url https://api.z.ai/api/mcp/web_reader/mcp \
  --header "Authorization=Bearer $Z_AI_API_KEY"
```
```bash
opencode mcp remove web-reader
```

---

- IDA Assist (MCP) - [*Reference*](https://docs.hex-rays.com/add-ons/assist/getting-started#bring-your-terminal-agent-optional)
```bash
opencode mcp add ida --global -- \
  "$HOME/.idapro/plugins/assist/bin/assist" \
  --mcp
```
```bash
opencode mcp remove ida
```

---

- Firefox DevTools MCP - [*Reference*](https://firefox-source-docs.mozilla.org/ai-agent-tools/firefox-devtools-mcp.html)
```bash
sudo pacman -S nodejs npm
```
```bash
opencode mcp add firefox-devtools --global -- npx -y firefox-devtools-mcp
```
```bash
opencode mcp remove firefox-devtools
```

---

### [Setup plugin(s)](https://opencode.ai/docs/plugins/)

- Ponytail (plugin) - [*Reference*](https://github.com/DietrichGebert/ponytail/blob/main/INSTALL.md#opencode)
```bash
opencode plugin add @dietrichgebert/ponytail
```
```bash
opencode plugin remove @dietrichgebert/ponytail
```

---

</details>














## Firefox

<details>
<summary>Select to view...</summary>

| Preference | Value | Reason |
|-|-|-|
| devtools.chrome.enabled             | true  | Required to start the server  |
| devtools.debugger.remote-enabled    | true  | Required to start the server  |
| devtools.debugger.prompt-connection | false | Prevents "Allow" dialog popup |

```bash
firefox --start-debugger-server

firefox --start-debugger-server 6000                  # TCP port
firefox --start-debugger-server /tmp/ff.sock          # unix socket path (Linux/macOS)
firefox --start-debugger-server ws://127.0.0.1:6000   # WebSocket (Firefox 55+)
```

</details>
