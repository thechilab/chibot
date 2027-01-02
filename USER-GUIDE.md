# ChiBot v49 — Step-by-Step User Guide 使用指南

One agent with a soul, memory and PC control, running on your own Windows PC.
一個有性格、有記憶、識操作你部電腦的私人助理，裝在你自己的 Windows 電腦上行。

---

## 1. What you need 先準備

- A Windows PC (Windows 10 or 11)
- A Telegram account (free) — ChiBot talks to you through Telegram
- Internet connection
- Optional: an Anthropic API key, only if you want the "Ask Muse" escalation

## 2. Download 下載

1. Download `chibot_setup.bat` from this repository (green **Code** button → **Download ZIP**, then unzip), or get the file from the person who shared ChiBot with you.
2. Put `chibot_setup.bat` in its own folder, for example `Downloads\ChiBot`. Keep everything in this one folder.

## 3. Install — just double-click 安裝：雙擊即可

1. Double-click `chibot_setup.bat`. You never need to open a command line yourself.
2. Choose the interface language: **1 = English, 2 = 廣東話**.
3. The installer now works on its own, in four steps shown on screen:
   - [1/4] creates its private Python environment (venv)
   - [2/4] installs the Python skill packages (pip) — this takes a few minutes, let it finish
   - [3/4] downloads the AI brain model (Ollama)
   - [4/4] final configuration (next step)
4. Pick a brain when asked. **Qwen 3 14B (choice 3) is recommended** for most PCs.

## 4. Configuration 設定

The installer asks a few questions. Only the Telegram token is required; everything else can be skipped and added later.

1. **Telegram token (required).** On Telegram:
   1. Search for **@BotFather** and open the chat
   2. Send `/newbot`
   3. Give your bot a name, then a username ending in `bot`
   4. BotFather replies with a token — copy it and paste it into the installer
2. **Email (optional).** For the morning briefing. You need a Gmail **App Password** (Google Account → Security → 2-Step Verification → App passwords), not your normal password. Press Enter to skip.
3. **Morning briefing time.** Default 08:00, or type your own.
4. **Ask Muse key (optional).** Paste an Anthropic API key, or press Enter to skip. You can add `ANTHROPIC_API_KEY` to the `.env` file later.
5. **Shortcut.** Choose where the **Start ChiBot** shortcut goes:
   - **1** Desktop
   - **2** Taskbar
   - **3** Both
   - **4** Skip
   
   If Windows refuses the automatic taskbar pin, the Desktop shortcut is created instead — right-click it and choose **Pin to taskbar**.

When setup finishes, ChiBot starts by itself.

## 5. First run and pairing 第一次啟動與配對

1. The screen shows the banner, `[INFO]` lines, the tool list, then **ChiBot Ready**.
2. A **pairing code** appears, for example `PAIRING CODE: 974307`.
3. Open Telegram, go to your new bot, and send it the pairing code.
4. Send `/start`. ChiBot is now yours — talk to it in Telegram like a person.

## 6. Daily use 日常使用

- Start ChiBot any time by double-clicking **Start ChiBot.bat** in the ChiBot folder, or the shortcut you placed on the Desktop or Taskbar.
- ChiBot checks itself before starting: if any package is missing, it installs it first, then starts. No command line, no fixing by hand.
- PC control is ON: ChiBot can see and operate this PC as you. Every action is logged in `action_log.txt` in the ChiBot folder.
- Send `/stop` in Telegram to halt ChiBot immediately.
- Closing the ChiBot window stops the bot. Start it again with the shortcut whenever you want it back.

## 7. If something goes wrong 排難

**Setup was closed halfway, or the token step was skipped**
Run `chibot_setup.bat` again. It detects the existing setup and resumes — if only the token is missing, it asks only for the token. Nothing is lost.

**"is not recognized as an internal or external command"**
You have an old installer file. Download the latest `chibot_setup.bat` and replace the old one, then run it again.

**"ModuleNotFoundError: No module named 'crewai'"**
Also an old-version problem (fixed in v49.0.3). Update the installer as above and run it — the new version repairs itself. On v49.0.3 or later this should not appear.

**The bot starts but cannot answer / the crew task fails**
The brain model is missing. From v49.0.5 the installer and Start ChiBot.bat check for this themselves: they read the model name from `.env`, and if it is not downloaded they run `ollama pull` for you before starting. On an older version, run `ollama pull qwen3:14b` yourself (use the model name in your `.env`), wait for the download, then ask the bot again.

**Long red tracebacks ending in "getaddrinfo failed" or "NetworkError"**
ChiBot is fine — your PC cannot reach Telegram (`api.telegram.org`) at that moment. ChiBot keeps retrying on its own and connects when the network works. Check: open `https://api.telegram.org` in a browser. If it does not load, try turning your VPN off or on, another network (phone hotspot), or set your DNS to `1.1.1.1`.

**Telegram shows nothing / bot seems offline**
Make sure the ChiBot window is open and shows the heartbeat lines. The bot only answers while it is running.

**The pairing code does not work**
Use the newest code shown on screen — a fresh code replaces the old one after a restart.

## 8. Updating 更新

1. Download the new `chibot_setup.bat` and replace the old file in the ChiBot folder.
2. Double-click it. Your settings in `.env` (token, model, email, keys) are kept, and ChiBot resumes with them.

---

ChiBot is a personal agent: one voice, a soul file (`SOUL.md`), long-term memory, and task follow-through — running locally on your machine, with your Telegram as the front door.
