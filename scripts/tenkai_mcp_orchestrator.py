#!/usr/bin/env python3
import os, json, shutil, subprocess

HOME = os.path.expanduser("~")
BIBLE_MCP = os.path.join(HOME, "Desktop/Bible_macOS/MCP_Servers")
NIX_DIR = os.path.join(HOME, ".config/nix")
BT3_DIR = os.path.join(HOME, "Documents/ADMINISTRATIF_FRANKLIN_BIME/DOSSIER_SOCIAL_FRANKLIN_BIME/12_PROJETS/01_BT3_PCSX2")
NPX_PATH = shutil.which("npx") or "/Users/franklin/.local/share/mise/shims/npx"

ALLOWED_DIRS = [d for d in [NIX_DIR, BT3_DIR, os.path.join(HOME, "Desktop/Bible_macOS"), os.path.join(HOME, "Scripts/tenkai")] if os.path.exists(d)]

MCP_SERVERS = {
    "macos-tools": {
        "command": NPX_PATH,
        "args": ["-y", "@tgomareli/macos-tools-mcp"]
    },
    "filesystem": {
        "command": NPX_PATH,
        "args": ["-y", "@modelcontextprotocol/server-filesystem"] + ALLOWED_DIRS
    },
    "memory": {
        "command": NPX_PATH,
        "args": ["-y", "@modelcontextprotocol/server-memory"]
    },
    "git": {
        "command": NPX_PATH,
        "args": ["-y", "@modelcontextprotocol/server-git", "--repository", NIX_DIR]
    }
}

os.makedirs(BIBLE_MCP, exist_ok=True)
repos = [
    ("macos-tools-mcp-server", "https://github.com"),
    ("servers", "https://github.com")
]
for name, url in repos:
    dest = os.path.join(BIBLE_MCP, name)
    if not os.path.exists(dest):
        subprocess.run(["git", "clone", "--depth", "1", "--quiet", url, dest])

# Codex CLI (~/.codex/config.toml)
codex_cfg = os.path.join(HOME, ".codex/config.toml")
os.makedirs(os.path.dirname(codex_cfg), exist_ok=True)
existing_toml = open(codex_cfg).read() if os.path.exists(codex_cfg) else ""
if "[mcp_servers.macos-tools]" not in existing_toml:
    toml_block = "\n# === TENKAI MCP ORCHESTRATOR ===\n"
    for srv_name, srv in MCP_SERVERS.items():
        args_str = ", ".join(f\"{a}\" for a in srv["args"])
        toml_block += f"\n[mcp_servers.{srv_name}]\ncommand = \"{srv['command']}\"\nargs = [{args_str}]\n"
    with open(codex_cfg, "a") as f:
        f.write(toml_block)

# Claude Desktop, OpenCode & Mistral Vibe (JSON)
json_targets = [
    os.path.join(HOME, "Library/Application Support/Claude/claude_desktop_config.json"),
    os.path.join(HOME, ".config/opencode/mcp.json"),
    os.path.join(HOME, ".vibe/config.json")
]
for jpath in json_targets:
    os.makedirs(os.path.dirname(jpath), exist_ok=True)
    data = {}
    if os.path.exists(jpath):
        try:
            data = json.load(open(jpath))
        except Exception:
            data = {}
    data.setdefault("mcpServers", {}).update(MCP_SERVERS)
    with open(jpath, "w") as f:
        json.dump(data, f, indent=2)
