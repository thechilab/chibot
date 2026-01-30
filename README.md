Here are the professional documentation files for your repository. These reflect the latest **v37 Architecture** we just built, including the Email Intelligence Engine and the Board of Directors personas.

### 1. README.md

*This file explains what the project is and how to install it.*

```markdown
# 🦁 ChiBot: The Local AI Boardroom

> **"The best interface is no interface."** — Steve Jobs Persona  
> **"Automate everything. Delete the part."** — Elon Musk Persona

ChiBot is a locally hosted, privacy-first AI agent framework. It places you as the CEO of a digital boardroom staffed by AI personas (Steve Jobs, Elon Musk, and a tactical Dev Team). It runs on your machine, communicates via Telegram, and possesses a background engine to ingest and organize your digital life.

---

## ⚡ Key Features

### 🧠 The Board of Directors (Multi-Agent System)
ChiBot doesn't just "reply." It processes your requests through a hierarchy of agents using **CrewAI**:
* **Steve Jobs:** Critiques output for design, simplicity, and user experience.
* **Elon Musk:** Optimizes plans for speed, efficiency, and first-principles thinking.
* **The Manager:** Organizes tasks, creates file structures, and delegates work.
* **The Developer:** Executes Python code, builds apps, and runs system commands.

### 📧 The Musk Engine (Email Intelligence)
A background process that wakes up periodically to ingest your emails into a **Vector Database (ChromaDB)**.
* **Semantic Search:** Don't search for keywords; search for *meaning* (e.g., "Find the most expensive invoice from last month").
* **Read-Only Safety:** The bot indexes data but cannot send emails, ensuring you never accidentally spam a client.
* **Privacy First:** Data lives in `./ChiBot/chroma_db` on your hard drive.

### 🔒 Privacy & Local LLM
* **Powered by Ollama:** Runs on Llama 3, Qwen 2.5, or DeepSeek R1 locally.
* **No Cloud Leaks:** Your data (emails, chat logs) stays on your machine.

---

## 🛠️ Installation

### Prerequisites
1.  **Python 3.11+** installed.
2.  **Ollama** installed and running.
3.  **Telegram Account** (to talk to the bot).

### The One-Click Setup
We utilize a self-containing "Quine" script to handle environments, dependencies, and configuration.

1.  Download `thechibot_setup.bat`.
2.  Run the file.
3.  Follow the interactive CLI guide:
    * Select Language (English/Cantonese).
    * Choose your AI Model.
    * Input your **Telegram Bot Token** (Guide included in script).
    * Input your **Email App Password** (Guide included in script).

```bash
thechibot_setup.bat

```

---

## 🚀 Usage

### Telegram Commands

* `/start` - Wake up the bot and check active tools.
* `/status` - Check if Self-Learning mode is active.
* **Text Chat** - Just talk. If it's a simple greeting, the LLM replies. If it's a task, the Agents take over.
* **"Start self learning"** - Activates the background researcher.
* **"Stop self learning"** - Pauses background tasks.

### Example Queries

* *"Build a Streamlit app to calculate mortgage rates."*
* *"Search my emails for the last quote from AWS."*
* *"Research the latest AI news and save it to a file."*

---

## 📂 Architecture

```text
ChiBot/
├── agents/             # Persona definitions (Steve, Elon, Manager)
├── tools/              # Python capability modules
│   ├── email_ops.py    # RAG Engine for Email
│   ├── file_ops.py     # Read/Write file access
│   ├── web_ops.py      # DuckDuckGo Search
│   └── ...
├── chroma_db/          # Local Vector Database (Email Memory)
├── chibot.py           # Main Loop & Telegram Listener
└── .env                # Config (Tokens, Passwords)

```

## ⚠️ Security Note

This bot runs code on your local machine.

* **Email:** Use **App Passwords** only. Never use your real account password.
* **Telegram:** The bot is locked to your User ID after the first pairing. Do not share the Pairing Code.

---

*Built with ❤️ by The Chi Lab.*

```