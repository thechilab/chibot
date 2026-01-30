# 🦁 ChiBot (智寶): The AI Boardroom (v38.0)

> **"It just works."** — Steve Jobs  
> **"First Principles."** — Elon Musk

![ChiBot Banner](https://via.placeholder.com/1000x300?text=ChiBot+v38+%7C+Musk+Engine+%7C+Vector+Memory)

**ChiBot (智寶)** is an **Autonomous AI Board of Directors** living in your computer.  
Powered by **CrewAI**, **Ollama**, and **ChromaDB**, it manages your digital life with the precision of Steve Jobs and the efficiency of Elon Musk.

* **粵文簡介**: ChiBot 係一個住喺你電腦入面嘅 **AI 董事會**。v38 版加入咗 **Musk Engine**，識得自動讀你啲 Email 入腦，變成過目不忘嘅私人秘書。

---

## ✨ Key Features (功能亮點)

### 📧 The Musk Engine (馬斯克引擎) **[NEW]**
* **Vector Memory**: Automatically ingests your emails (Gmail/Outlook) every 30 minutes and stores them in a local Vector Database (`ChromaDB`).
* **Semantic Search**: You don't need keywords. Ask *"Who sent me the invoice last week?"* and it finds the answer based on meaning.
* (*過目不忘: 自動每 30 分鐘吸一次 Email 入腦。你問佢「上星期邊個追數？」，佢即刻答到你。*)

### 🛡️ Privacy First (私隱至上) **[NEW]**
* **Telemetry Kill-Switch**: All tracking from CrewAI/OpenTelemetry is **DISABLED** by default. Your data never leaves your machine.
* (*絕對私隱: 幫你熄晒所有追蹤功能。你部機嘅嘢，留返喺你部機。*)

### 🔐 The Gatekeeper (保安門神)
* **Identity Lock**: First launch requires a pairing code. Strangers get `⛔ Access Denied`.
* (*認主歸宗: 第一次開機要對暗號，閒雜人等行開。*)

### 🎛️ The Control Center (控制中心)
* **Status Check**: `/status` to see if Self-Learning or Email Ingestion is active.
* **Evolution**: "Start/Stop self learning" to toggle background research.

---

## 🛠️ Prerequisites (事前準備)

1.  **[Python 3.11+](https://www.python.org/downloads/)**
2.  **[Ollama](https://ollama.com/)** (Running in background)
3.  **[Telegram](https://desktop.telegram.org/)** Bot Token from [@BotFather](https://t.me/BotFather).
4.  **Email App Password** (Not your login password!):
    * **Gmail**: Google Account -> Security -> 2-Step Verification -> App passwords.
    * **Outlook**: Microsoft Account -> Security -> Advanced security options -> App passwords.

---

## 🚀 Installation (安裝教學)

1.  **Download** `chibot_setup.bat`.
2.  **Run it**.
3.  **Follow the Wizard**:
    * It will ask for your Email Provider (Gmail/Outlook).
    * It will ask for your **Email Address** and **App Password**.
4.  **Pairing**:
    * Watch the Black Console Window for the code (e.g., `123456`).
    * Send it to your Telegram Bot immediately.

---

## 🎮 How to Use (點樣玩)

### 1. Email Assistant Mode (私人秘書) **[NEW]**
* "Did I receive any email from Amazon yesterday?"
* "Summarize the latest project update email."
* "Search for emails about 'Invoice'."
* (*查 Email: 直接問佢，唔洗自己 Search。*)

### 2. Task Mode (做實事)
* "Create a snake game" -> Output in `Output/`.
* "Create a 3D model of a chair" -> Auto-launches Blender.
* "Start self learning" -> Bot starts researching AI trends in background.

### 3. Chat Mode (吹水)
* "Hi", "Tell me a joke".

---

## 📂 Project Structure (檔案結構)

```text
ChiBot/
├── chroma_db/          # [Memory] Vector Database storing your Emails
├── .owner_id           # [Security] Your Telegram ID
├── .env                # [Config] Keys & Passwords (Local only)
├── agents/             # The DNA of Steve & Elon
├── tools/              # Python tools (Email, Blender, FileOps)
├── Output/             # 🎁 YOUR PROJECTS
├── chibot.py           # The Brain
└── chibot_setup.bat    # The Installer

```

---

## ⚠️ Troubleshooting (奇難雜症)

* **"Email Login Failed"**: You probably used your *Login Password*. You MUST use an **App Password**. (*Login 唔到？肯定係你懶，無去整 App Password。*)
* **"ChromaDB Error"**: Delete the `chroma_db` folder and restart to rebuild memory.
* **"Network Error"**: Check VPN.

---

## 📜 License

MIT License. *Your computer, your rules.*

```
