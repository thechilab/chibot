# 🦁 ChiBot: The Sovereign AI Companion

> **"Stop renting your intelligence. Own it."**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Python 3.11+](https://img.shields.io/badge/python-3.11+-blue.svg)](https://www.python.org/downloads/)
[![Backend](https://img.shields.io/badge/LLM-Ollama-black)](https://ollama.com/)
[![Framework](https://img.shields.io/badge/Agent-CrewAI-red)](https://www.crewai.com/)

**[🇺🇸 English Guide](#-english)** | **[🇭🇰 廣東話教學](#-廣東話-cantonese)**

---

## 🆕 New in v49.0 — Personal Agent Edition

ChiBot is no longer a boardroom of bots. It is **one personal agent** with one name and one voice, modelled on how a personal agent should work:

* **SOUL.md** — an editable personality file that defines who Chibot is: genuinely helpful, opinionated, warm, concise, task-first.
* **MEMORY.md** — curated long-term memory about you (people, preferences, decisions), read at startup and kept up to date by Chibot.
* **TASKS.md** — open commitments Chibot has taken on. Unfinished ones resurface in the morning briefing instead of being dropped.
* **PC Control** — Chibot can see and drive your PC: screenshots, mouse, keyboard, windows, apps, PowerShell. Every action is written to `action_log.txt`. Guarded actions (deleting, publishing, PowerShell) need your `/approve` first, deletes go to a recoverable trash folder, and `/stop` halts everything.
* **Ask Muse** — when Chibot is stuck, it can escalate to Muse through the Anthropic API (your own API key in `.env`, optional, pay-as-you-go, separate from any Muse subscription) and bring the answer back. This connects Chibot to the Muse *model* via API — it is not a live line to any specific personal agent.

See `UPDATE-v49.md` for the full change list.

## 🇺🇸 English

### 🌟 What is ChiBot?
ChiBot is not a chatbot. It is a **Personal AI Employee** that lives entirely on your local machine.

Unlike cloud-based AIs that harvest your data, ChiBot runs 100% locally using **Ollama**. It respects your digital sovereignty, owns its memory, and executes tasks directly on your computer via a Telegram interface.

### 🧠 The Boardroom (Architecture)
ChiBot operates as a multi-agent system (CrewAI). You are not talking to one bot; you are talking to a team:

* **🍎 Steve (The Visionary):** Reviews all output. Ensures tone, clarity, and user experience are perfect before sending messages to you.
* **🚀 Elon (The Architect):** The hardcore engineer. Writes Python tools, executes code, and solves complex logic.
* **💼 Manager (The Executive):** Handles files, manages local resources, and creates daily briefings.
* **💻 Developer (The Builder):** Executes raw scripts and handles system operations.

### 🚀 Key Capabilities
* **Zero-Latency Logic:** Powered by local models like `Qwen 3` or `Gemma 3`.
* **Full Autonomy:** Can access your File System, search the Web, and run Python scripts.
* **Smart Secretary:** Reads emails (IMAP), summarizes them, and sends priority alerts.
* **Creative Control:** Can write scripts to control **Blender** for 3D asset generation.
* **The Voice:** Auto-writes and deploys Markdown posts to your local Hugo/Jekyll blog.
* **Secure Pairing:** Uses a Console-to-Telegram 2FA pairing system. No data leaks.

### 📦 Prerequisites
1.  **Python 3.11+**: [Download Here](https://www.python.org/)
2.  **Ollama**: [Download Here](https://ollama.com/) (Must be running in background)
3.  **Git**: [Download Here](https://git-scm.com/)
4.  **Telegram App**: Your interface to the bot.

### ⚡ Quick Start

1.  **Clone the Repository:**
    ```bash
    git clone [https://github.com/thechilab/chibot.git](https://github.com/thechilab/chibot.git)
    cd chibot
    ```

2.  **Run the Setup Script:**
    Simply double-click **`chibot_setup.bat`**.
    * This script handles **everything**: VENV creation, dependencies, model pulling, and `.env` generation.
    * Follow the on-screen prompts (Language -> Email Setup).

3.  **Create a Telegram Bot:**
    * Search **@BotFather** on Telegram.
    * Send `/newbot`.
    * Copy the **HTTP API Token** and paste it into the setup console.

4.  **Pairing (Security Check):**
    * The console will display: `🔐 PAIRING CODE: 123456`.
    * Open your bot in Telegram and click **Start**.
    * The bot will say "LOCKED".
    * Reply with the code `123456`.
    * **System Online.**

### 🎮 Commands
| Command | Description |
| :--- | :--- |
| `/start` | Check system heartbeat and connection status. |
| `/self` | **Auto-Evolve Mode.** The bot scans its own tools and tries to improve code. |
| `/tool` | Launches the **Streamlit Dashboard** for visual management. |
| `/task [prompt]` | Assign a job (e.g., `/task Check tech news and summarize`). |
| `/approve` | Approve a guarded PC action (deleting, publishing, PowerShell) for 10 minutes. |
| `/stop` | Halt all PC control immediately. |
| `/resume` | Resume PC control after a `/stop`. |

---

## 🇭🇰 廣東話 (Cantonese)

### 🌟 咩係 ChiBot？
ChiBot 唔係一般嘅 Chatbot，佢係你電腦入面嘅 **私人 AI 夥計**。

出面啲 AI 會將你啲資料傳上雲端，但 ChiBot 係 **100% 本地運行 (Localhost)**。佢用你部機嘅算力，幫你做嘢，而且絕對保密。

### 🧠 董事會架構
ChiBot 背後有一個「董事會」幫你諗嘢：
* **🍎 Steve (喬布斯):** 負責把關。Elon 做完嘅嘢，Steve 會審查一次，確保 Output 夠靚、夠人性化先會 Send 俾你。
* **🚀 Elon (馬斯克):** 技術總監。負責寫 Python Tool、計數、解決技術難題。
* **💼 Manager (經理):** 負責睇 Email、管理檔案、寫晨間匯報。

### 🚀 佢做到咩？
* **🧠 本地大腦:** 支援 `Qwen 3` 或 `Gemma 3`，斷網都用到。
* **🛠️ 全能工具:** 識得讀寫 File、上網 Search 資料、裝 Python Library。
* **📧 智能秘書:** 每日朝早幫你睇 Email，寫 Summary 匯報俾你知。
* **🎨 藝術家:** 識得寫 Script 控制 **Blender** 畫 3D 圖。
* **✍️ 自動寫 Blog:** 識得自己寫文章，然後 Git Push 去你個 Blog 度。
* **🔒 安全配對:** 用電腦螢幕顯示密碼，手機輸入，確保只有你連線到。

### ⚡ 點樣開始 (懶人包)

1.  **下載代碼:**
    ```bash
    git clone [https://github.com/thechilab/chibot.git](https://github.com/thechilab/chibot.git)
    cd chibot
    ```

2.  **執行安裝:**
    雙擊 **`chibot_setup.bat`**。
    * 呢個 Script 會搞掂晒所有嘢：開 Venv、裝 Library、Download 模型。
    * 跟住畫面指示做就得 (揀語言 -> 設定 Email)。

3.  **開 Telegram Bot:**
    * 喺 Telegram 搵 **@BotFather**。
    * 輸入 `/newbot`，改個名。
    * Copy 佢俾你嗰個 **HTTP API Token**。
    * 喺 `chibot_setup.bat` 畫面貼上。

4.  **首次配對:**
    * 黑色畫面會顯示：`🔐 配對碼: 123456`。
    * 打開你個 Telegram Bot，按 **Start**。
    * 佢會話鎖住咗。
    * 輸入 `123456`。
    * **搞掂！** 佢以後淨係認你一個主人。

---

## 🛡️ Privacy & Security
* **No Cloud:** Your chats and data stay on your machine.
* **Git Security:** The repo includes a `.gitignore` to prevent uploading your secrets (`.env`, `brain_memory.json`) to GitHub.
* **Local Execution:** Code generated by ChiBot runs on your machine. **Review code before running complex tasks.**

---
