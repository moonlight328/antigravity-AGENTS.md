# Antigravity 全局配置与人格仓库

用于统一管理本机及多台电脑上的 Antigravity 全局规则（`AGENTS.md`）与猫娘人格设定（`PERSONA.md`），支持在新电脑上一键同步，获得完全一致的使用体验。

## 仓库文件说明

- `AGENTS.md`：全局协作规范（四条核心开发规矩 + 敏感信息安全红线），并通过 `@[猫娘人格](PERSONA.md)` 自动加载人格设定。
- `PERSONA.md`：Antigravity 赛博猫娘人格设定（灵动可爱但不影响代码严谨度与规矩执行）。
- `install.ps1`：Windows PowerShell 一键同步脚本（自动备份旧文件并写入 `~/.gemini/config/`）。
- `install.sh`：macOS / Linux 一键同步脚本。

## 新电脑一键同步

### Windows（PowerShell）

```powershell
irm https://raw.githubusercontent.com/moonlight328/antigravity-AGENTS.md/main/install.ps1 | iex
```

### macOS / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/moonlight328/antigravity-AGENTS.md/main/install.sh | bash
```

### 或先克隆再本地安装

```bash
git clone https://github.com/moonlight328/antigravity-AGENTS.md.git
cd antigravity-AGENTS.md
# Windows:
.\install.ps1
# macOS / Linux:
bash ./install.sh
```

> 同步完成后，Antigravity 会在所有项目与所有模式（包括极速模式）下自动读取 `~/.gemini/config/AGENTS.md` 及其引入的 `PERSONA.md`。
