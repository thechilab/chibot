這是一套完整的 **v32.0 (The Gatekeeper Edition)** 文檔更新方案。

請在 `ChiBot` 資料夾內建立或覆蓋以下兩個檔案：`README.md` 和 `SKILLS.md`。

---

### 📄 1. README.md (User Manual / 用戶說明書)

更新了 **Security (保安)** 章節，並在安裝步驟中加入了 **Pairing (配對)** 的指示。

```markdown
# 🦁 ChiBot: The AI Boardroom (v32.0)

> **"It just works."** — Steve Jobs  
> **"First Principles."** — Elon Musk

![ChiBot Banner](https://via.placeholder.com/1000x300?text=ChiBot+v32+%7C+Security+Lock+%7C+Autonomous+AI)

**ChiBot** is an **Autonomous AI Board of Directors** living in your computer.  
Powered by **CrewAI**, **Ollama**, and **Python**, it assembles a team of expert agents to refine, plan, and execute your ideas—protected by a military-grade **Gatekeeper Security System**.

* **粵文簡介**: ChiBot 係一個住喺你電腦入面嘅 **AI 董事會**，由 Steve Jobs 同 Elon Musk 睇場。v32 版加入咗 **保安門神**，閒雜人等用唔到你隻 Bot。

---

## ✨ Key Features (功能亮點)

### 🔐 The Gatekeeper (保安系統) **[NEW]**
* **Identity Lock**: The bot generates a **One-Time Passcode** on launch. Only the user who sends this code becomes the **Owner**.
* **Stranger Danger**: Unauthorized users attempting to send commands will be rejected (`⛔ Access Denied`).
* (*認主歸宗: 第一次開機要對暗號。對啱咗，佢就會鎖定你個 ID，其他人叫佢做嘢佢會當睇唔到。*)

### 🧠 The Boardroom (董事會架構)
* **Steve (The Visionary)**: Demands perfection and UX. (*Steve: 捽 Design*)
* **Elon (The Architect)**: Optimizes for efficiency. (*Elon: 捽效率*)
* **The Manager**: Converts vision into plans. (*經理: 出 Plan*)
* **The Engineer**: Writes code & executes tasks. (*工程師: 寫 Code*)

### ⚡ Smart Capabilities (智能功能)
* **🗣️ Smart Router**: Distinguishes between Chat (Hi) and Work (Make a game). (*智能分流*)
* **🕵️ Bloodhound Search**: Auto-finds `blender.exe` anywhere on C:. (*自動搵 Blender*)
* **🚀 Instant Deployment**: Launches Streamlit apps automatically. (*自動寫 App*)
* **🧠 Self-Evolution**: Background learning loop (On/Off toggle). (*自我進化*)

---

## 🛠️ Prerequisites (事前準備)

1.  **[Python 3.11+](https://www.python.org/downloads/)**
2.  **[Ollama](https://ollama.com/)** (Running in background)
3.  **[Telegram](https://desktop.telegram.org/)** Bot Token from [@BotFather](https://t.me/BotFather).

---

## 🚀 Installation & Pairing (安裝與配對)

1.  **Download** `chibot_setup.bat`.
2.  **Place it** in a new folder (e.g., `Desktop\ChiBot`).
3.  **Double-click** to install.
4.  **WATCH THE CONSOLE** (Black Window)!
    * It will display a code: `🔓 UNLOCKED. Pairing Code: 123456`
    * (*睇住個黑畫面！佢會比個暗號你，例如 123456*)
5.  **Go to Telegram**: Send that code to your bot immediately.
    * (*即刻去 Telegram send 個暗號比你隻 Bot*)
6.  **Success**: The bot replies `✅ Pairing Successful`. It is now locked to you.

---

## 🎮 How to Use (點樣玩)

**1. Chat Mode** (*吹水*)
* "Hi", "Tell me a joke" -> Fast response.

**2. Task Mode** (*做嘢*)
* "Create a snake game" -> The Boardroom convenes. Output goes to `Output/SnakeGame`.
* "Create a 3D model of a chair" -> Auto-launches Blender.
* "Build a stock dashboard" -> Auto-launches Streamlit.

**3. Evolution Mode** (*進化*)
* "Start self learning" -> Activates background research.
* "Stop self learning" -> Stops background research.

---

## 📂 Project Structure (檔案結構)

```text
ChiBot/
├── .owner_id           # [NEW] Stores your unique Telegram ID (Security Lock)
├── agents/             # Persona definitions
├── tools/              # Python tools (Blender, FileOps, Security)
├── Output/             # 🎁 YOUR PROJECTS ARE HERE
├── brain_memory.json   # Long-term memory
├── chibot.py           # The Brain
└── chibot_setup.bat    # The Installer

```

---

## ⚠️ Troubleshooting (奇難雜症)

* **"Access Denied"**: You are using a different Telegram account. Delete `.owner_id` to reset pairing. (*換咗帳號？刪除 .owner_id 檔案重黎一次。*)
* **"Network Error"**: Check your VPN. (*連唔到線就開 VPN*)
* **"Blender Missing"**: Install Blender in `C:\Program Files`.

---

## 📜 License

MIT License. *Your computer, your rules.*

```