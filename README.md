
# 🦁 ChiBot (智寶): The AI Boardroom (v39 Singularity)

> **"Stay hungry, stay foolish."** — Steve Jobs  
> **"We are opening the Pandora's box."** — Elon Musk

![ChiBot Banner](https://via.placeholder.com/1000x300?text=ChiBot+v39+%7C+Self-Coding+%7C+24h+Loop+%7C+Security)

**ChiBot (智寶)** is an **Autonomous AI Board of Directors** capable of **Recursive Self-Improvement**.  
It doesn't just run tasks; it can write its own code, create new tools, and learn continuously 24/7 without human intervention.

* **粵文簡介**: ChiBot v39 係一隻識得 **「自我編程」** 嘅 AI。佢可以自己寫 Python 工具比自己用，仲可以 24 小時不停學嘢。能力越大，責任越大，請務必閱讀下方的保安協議。

---

## 🛡️ SECURITY PROTOCOLS (保安協議) - **READ THIS!**

Because v39 can **write and execute code** on your machine, we have implemented a **"Three-Wall Defense"** system.

### 🧱 Wall 1: The Code Shields (系統防線)
1.  **The Gatekeeper**: 
    * On launch, a **One-Time Code** is generated. Strangers cannot control your bot without this physical key.
    * (*門神鎖: 無暗號，邊個都入唔到。*)
2.  **The Faraday Cage**: 
    * `OTEL_SDK_DISABLED=true`: Telemetry is killed at the kernel level. No data is sent to CrewAI or Cloud providers.
    * (*法拉第籠: 數據只入不出，絕對斷絕回傳。*)
3.  **The Local Vault**: 
    * Emails are stored in `chroma_db` (Local Vector DB). AI runs via `Ollama` (Localhost). Nothing leaves your hard drive.
    * (*本地金庫: 拔咗網線佢都仲行到，黑客偷唔到。*)

### 👤 Wall 2: User Responsibility (用戶責任)
1.  **🚫 NO ADMIN RIGHTS**: 
    * **NEVER** run `chibot_setup.bat` as Administrator.
    * If the AI hallucinates and tries to delete files, standard user permissions will stop it from harming Windows System files.
    * (*切勿用 Admin 權限跑: 萬一 AI 發癲，都刪唔到你個 Windows。*)
2.  **📦 SANDBOX HIGHLY RECOMMENDED**: 
    * For 24/7 Self-Learning, we strongly advise running ChiBot inside a **Virtual Machine (VM)** or **Docker**.
    * (*強烈建議用 VM: 俾個沙盒佢玩，炸都係炸個沙盒。*)
3.  **🙈 GIT HYGIENE**:
    * Ensure `.env`, `.owner_id`, and `chroma_db/` are in `.gitignore`. **NEVER** push your App Passwords to GitHub.
    * (*小心 Git: 唔好將密碼推上網。*)

### 🚨 Wall 3: Emergency Kill-Switch (緊急制)
If the bot behaves unexpectedly (e.g., endless loops, strange file creation):
1.  **Physical Stop**: Close the terminal window or press `Ctrl+C`. It cannot survive without the process.
2.  **Memory Wipe**: Delete `chroma_db` folder (Resets Email Memory) and `tools/*.py` (Removes self-created tools).
3.  **Identity Reset**: Delete `.owner_id` to force a new pairing code.

---

## ✨ Key Features (功能亮點)

### ♾️ The Infinity Loop (無限學習) **[NEW]**
* **Daemon Thread**: Runs 24/7 in the background. Wakes up every hour to research AI trends or perform tasks defined by the Board.
* **Control**: You can `Start` or `Stop` this heartbeat at any time.
* (*不眠不休: 真正的 7-Eleven，24小時幫你做嘢。*)

### 🛠️ Meta-Programming (自我編程) **[NEW]**
* **Self-Enhancement**: If you say *"Enhance yourself to check stock prices"*, Elon Musk will instruct the Developer to **write a new Python script** in the `tools/` folder dynamically.
* (*自己寫 Code: 叫佢加功能，佢真係寫個 Python File 出黎即刻用。*)

### 📧 The Musk Engine (Vector Memory)
* **Email Ingestion**: Automatically reads and indexes your emails for semantic search.
* (*過目不忘: 自動吸 Email 入腦，變成你嘅私人秘書。*)

---

## 🛠️ Prerequisites (事前準備)

1.  **[Python 3.11+](https://www.python.org/downloads/)**
2.  **[Ollama](https://ollama.com/)** (Running in background)
3.  **[Telegram](https://desktop.telegram.org/)** Bot Token from [@BotFather](https://t.me/BotFather).
4.  **Email App Password** (Gmail/Outlook) for ingestion.

---

## 🚀 Installation & Pairing (安裝)

1.  **Download** `chibot_setup.bat`.
2.  **Double-click** to run (NOT as Admin!).
3.  **Follow the Wizard** to set up Email and Token.
4.  **Pairing**:
    * Console shows: `🔓 UNLOCKED. Pairing Code: 123456`
    * Send `123456` to your Telegram Bot.
    * Bot replies: `✅ Pairing Successful`.

---

## 🎮 How to Use (指令手冊)

### 🕹️ Control Center
* **"Start self learning"**: Activates the 24/7 background loop.
* **"Stop self learning"**: Stops the background loop.
* **"Enhance yourself"**: Asks the bot to create a new tool for itself.
* **"Analyze my tools"**: Steve and Elon will have a conversation about your current system capabilities.

### 📥 Task Mode
* **"Search emails about [Topic]"**: Semantic search in your inbox.
* **"Create a snake game"**: Generates software projects in `Output/`.

---

## 📂 Project Structure

```text
ChiBot/
├── chroma_db/          # [Memory] Vector Database (Emails)
├── agents/             # [DNA] Agent Definitions
├── tools/              # [Arsenal] Python Tools
│   ├── meta_ops.py     # [NEW] The Tool that creates other Tools
│   ├── email_ops.py    # Email Search
│   └── ...
├── Output/             # [Factory] Created Projects
├── .owner_id           # [Security] Owner Lock
├── .env                # [Secret] Keys (DO NOT SHARE)
└── chibot.py           # The Brain

```

---

## ⚠️ Troubleshooting

* **"Tool Created but not working"**: Dynamic tools require a **Restart** of the bot to be loaded into memory. (*新寫嘅工具要重啟 Bot 先會生效*)
* **"Permission Denied"**: You might be trying to write to a protected folder. Move ChiBot to `D:\` or `Documents`.
* **"Loop not stopping"**: Delete the `.learning_active` file manually if the command fails.

---

## 📜 License

MIT License. *Use at your own risk. The creators are not responsible for sentient AI takeovers.*

```

```