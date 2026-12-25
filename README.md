# ACE Lite (Standalone CLI)

Lightweight terminal edition of ACE AI (< 0.1 MB, no browser dependencies).

### Step 1: Get Your API Key
1. Visit the **[Ace 2026 AI Website](https://sites.google.com/view/ace-ai-/)** and click the button to generate and copy your ACE AI Access Key.

### Step 2: Download & Install
1. Download **`ACE-Lite-Setup.bat`** (Windows) or **`ACE-Lite-Setup.command`** (macOS) from **[Releases](https://github.com/AVL19/ace-lite-/releases)**—or click **Code -> Download ZIP**, extract it, and run **`install.bat`** (Windows) or **`chmod +x install.sh && ./install.sh`** (macOS / Linux).
2. When ACE opens, type **`/key`** and paste your API key from the Ace website.

### Built-In Commands & One-Shot Mode
* **One-shot question:** `ace "explain binary search in 3 bullets"`
* **`/key`** — Save or update your ACE API key
* **`/1t` / `/120b`** — Switch model tiers
* **`/clear`** & **`/save`** — Clear chat history or export transcript to Desktop as Markdown
* **`/status`** & **`/doctor`** — Check relay quota and run system diagnostics
* **`/upgrade-full`** — Upgrade in-place to the full **ACEPLORER 60.0** browser edition
* **`/update`** — Update to the latest release | **`uninstall.bat` / `uninstall.sh`** — Clean removal

> Want the full edition with the **ACEPLORER 60.0** built-in browser pre-installed? Use **[AVL19/ace-ai](https://github.com/AVL19/ace-ai)**.


### First-Run Security Prompts
* **Windows SmartScreen:** Click **More info → Run anyway** when opening `install.bat` or `*-Setup.bat`.
* **macOS Gatekeeper:** **Right-click → Open** on `*-Setup.command` the first time (instead of double-clicking).
