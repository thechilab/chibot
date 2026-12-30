# ChiBot v49.0 — Personal Agent Edition

Release notes for the update from v48.8 ("3D Architect") to **v49.0 ("Personal Agent")**.
Everything ships inside the single self-extracting installer `chibot_setup.bat`, in the same format as before.

## Headline: modelled on a personal agent, not a chatbot

Chibot used to present itself as a boardroom — Steve reviews, Elon builds, the Manager executes, and the chat narrated the theatre ("Elon is working… Steve is reviewing…"). v49 changes who Chibot *is*:

- **One agent, one voice.** The owner talks to Chibot, a single companion. The CrewAI worker roles (Steve / Elon / Manager / Developer) still exist *inside* the machine as task workers, but they are no longer presented to the owner. Progress messages in Telegram now speak as Chibot ("Got it. Working on it…" / "Nearly there. Polishing the reply…").
- **SOUL.md — a personality file.** On first run the installer seeds `SOUL.md` (in the install language, English or Cantonese). It defines Chibot's character: genuinely helpful rather than performatively helpful, has opinions and recommends one option, warm and concise, speaks the owner's language, task-first, reports failures plainly. The brain reads it at startup and the agent loader injects it into every worker's backstory, so the whole crew works in Chibot's character. The owner can edit it freely; it is never overwritten on re-runs.
- **MEMORY.md — curated long-term memory.** Seeded on first run and read at startup. Chibot keeps durable facts about its owner (people, preferences, decisions) via the new **Update Memory** tool and reads them back with **Read Memory**. This replaces the old opaque `brain_memory.json` approach for owner facts (the file is still in `.gitignore`; nothing breaks if it exists). ChromaDB email memory is unchanged.
- **TASKS.md — commitments that don't get dropped.** New **Track Task** / **Complete Task** tools maintain an open-commitments list. The morning briefing now appends any still-open tasks after the news/email summary, every day, until they are marked complete.
- **Working style, in the prompts.** Every owner request and the briefing now carry an explicit working-style brief: bring a prepared plan with one recommendation and the single decision that is the owner's; do the work rather than describing how the owner could; report results plainly including failures; ask only for missing information, consequential choices, or authority the agent doesn't have.
- **Bug fix:** the internal review prompt previously demanded "Reply in Cantonese" even in English installs. It now follows the install language.

## PC Control — Chibot can drive the owner's PC

Franco's reason for the redesign: *"I want the Chibot able to control my PC."* The installer now generates `tools/pc_ops.py` and `tools/pc_guard.py`, giving the agent small, composable tools (screenshot → decide → click/type), not one "do anything" blob:

| Tool | What it does |
|---|---|
| Take Screenshot | Captures the screen (mss + Pillow) to `screenshots/`, returns path + screen size |
| Move Mouse / Click Mouse | pyautogui cursor move and click (incl. double-click) |
| Type Text | Types into the focused window via clipboard paste (CJK-safe), pyautogui fallback |
| Press Hotkey | Key combos: `enter`, `ctrl,c`, `alt,tab`, `win,r`, … |
| Scroll Screen | Mouse wheel at cursor |
| Launch App | Opens a program, file, folder, or URL |
| List Windows / Focus Window | pywinauto (UIA) window enumeration and focus |
| List Processes | psutil process list |
| Run PowerShell | One PowerShell command, output returned — **approval-gated** |
| Delete File | Moves a file/folder to a local `trash/` folder — recoverable, never permanent — **approval-gated** |

Existing file operations (Make Directory / Write File / List Directory / Read File) and script tools remain as before.

### Guardrails (Muse's posture, enforced in code where feasible)

- **Only the paired owner can command.** The existing console-to-Telegram pairing gate is unchanged; all new commands (`/stop`, `/resume`, `/approve`) check the owner ID, and `/self` now does too (it previously didn't).
- **Approval gate, in code.** `Run PowerShell`, `Delete File`, and `Write Blog Post` (publishing) call `check_approval()` in `tools/pc_guard.py` and refuse unless the owner has sent `/approve` in Telegram within the last 10 minutes (the brain writes an expiring `.pc_approval` flag). The tool tells the owner exactly what to approve — the agent cannot work around it.
- **Stop command, in code.** `/stop` writes a `.pc_stop` flag; every PC-control tool checks it first and refuses while it is set. `/resume` clears it. pyautogui's failsafe is also enabled (slam the mouse to a screen corner to abort a move).
- **Everything is logged.** Every PC action, every approval request/grant, every block, and every Muse escalation is appended to `action_log.txt` with a timestamp, for the owner to review.
- **Prompt layer.** SOUL.md additionally states the posture for things code can't gate: no sending messages/email as the owner, no purchases, no installs, without the owner's explicit approval of that step; secrets stay out of chat and logs.
- **Permissions.** Chibot runs as the logged-in Windows user — no admin rights are assumed or requested. It can only touch what that user can touch. UAC prompts and other apps' own security dialogs remain the owner's to handle.

## Ask Muse — escalation to Muse, honestly described

New tool: **Ask Muse** (`tools/ask_claude.py`).

- When the local model is stuck, when the owner explicitly says to ask Muse, or for a second opinion on consequential work, Chibot sends the problem — with only the context the task needs — to the **Muse API (Anthropic API)** and brings the answer back into the local workflow.
- **What it is, precisely:** a connection to the Muse *model* via the Anthropic API. It is **not** a live line to Franco's personal Muse agent, and Chibot is instructed (in its tool description and in SOUL.md) never to claim otherwise.
- **Access:** the owner's own Anthropic API key, stored as `ANTHROPIC_API_KEY` in the generated `.env`. The installer offers an optional step to add it during setup (skippable; re-runs preserve an existing key). With no key, the tool reports itself off and Chibot works locally. **API use is pay-as-you-go and separate from any Muse subscription.**
- **Default model:** `claude-sonnet-5-6` (current Sonnet, per Anthropic's model docs), overridable via `CLAUDE_MODEL` in `.env`.
- **Posture:** local first — escalation is the exception, not the default. Every escalation is written to `action_log.txt` (model, what was asked, what came back, truncated). The tool description and SOUL.md both forbid sending secrets, tokens, passwords, or personal files unless the task needs them and the owner approves.

## Models — refreshed defaults (verified against ollama.com/library)

| Slot | v48.8 | v49.0 |
|---|---|---|
| 1 · The Standard | `llama3.1:8b` | `llama3.1:8b` (unchanged — still current) |
| 2 · The Creative | `mistral-nemo` (Mistral NeMo 12B) | `gemma3:12b` (Gemma 3, vision-capable) |
| 3 · The Expert ★ | `qwen2.5-coder:14b` | `qwen3:14b` (Qwen 3 — tools + thinking, strong multilingual) |
| 4 · The Heavyweight | `deepseek-coder-v2:16b` | `qwen3-coder:30b` (Qwen3 Coder) |
| Default if no choice | `mistral-nemo` | `qwen3:14b` |
| Custom example | `gemma2:9b` | `qwen3:8b` |

Note: Qwen's dedicated coder line now starts at 30B, so the 14B expert slot uses the general Qwen 3 14B (strong at code and tool use) and the coder moves to the heavyweight slot.

## Dependencies — pinned to current stable floors (verified on PyPI)

| Package | v48.8 | v49.0 |
|---|---|---|
| crewai | unpinned | `>=1.15.0` |
| litellm | `>=1.40.0` | `>=1.115.0` |
| python-telegram-bot | unpinned | `>=22.0` |
| duckduckgo-search | `>=6.0.0` | **replaced by `ddgs>=9.0.0`** (package renamed upstream; `web_ops.py` now imports `from ddgs import DDGS`, and the search call wraps the result in `list(...)` — newer versions return a generator, so the old `str(...)` would have printed a generator repr) |
| chromadb | unpinned | `>=1.5.0` |
| imap-tools | unpinned | `>=1.17.0` |
| streamlit | unpinned | `>=1.69.0` |
| apscheduler | unpinned | `>=3.11.0` |
| **new: pyautogui, mss `>=10.0.0`, pillow, pywinauto, psutil `>=7.0.0`, pyperclip** | — | PC control stack |
| **new: anthropic `>=2.25.0`** | — | Ask Muse escalation |

Everything else in the requirements set (fastapi, uvicorn, fastapi-sso, python-multipart, pydantic[email], pydantic-settings, email-validator, python-dotenv, requests, yfinance, pandas, beautifulsoup4, pyngrok) is unchanged.

API usage checked against current versions: CrewAI 1.x (`Agent`/`Task`/`Crew`/`LLM` with `ollama/<model>`, `crewai.tools.BaseTool` with pydantic `args_schema`) and python-telegram-bot 22.x (`ApplicationBuilder`, async handlers) — the existing code was already on the modern async API, so no handler rewrites were needed.

## README fixes

- Quick-start clone URL pointed at `YOUR_USERNAME` in both the English and Cantonese sections; now `https://github.com/thechilab/chibot.git` (and `cd chibot`).
- Model claims updated to the v49 defaults; command table gained `/approve`, `/stop`, `/resume`; a "New in v49.0" section summarises the redesign.
- The installer's own generated mini-README now says v49.0 (Personal Agent).

## Version

`v48.8 3D Architect` → **`v49.0 Personal Agent`**, everywhere it appears: window title, banner, extraction messages (both languages), generated README, launch banner.

## Validation performed

- Extraction round-trip: simulating the installer's own extractor against the new `.bat` produces a brain **byte-identical** to the modernised source.
- `python -m py_compile` passes on the extracted brain (syntax only — the bot was not executed).
- The installer's echo-generated Python for every new/changed module (`pc_guard.py`, `pc_ops.py`, `memory_ops.py`, `ask_claude.py`, `web_ops.py`, `blog_ops.py`, `agent_loader.py`) was replayed from the batch echo lines and passes `py_compile`.
- The `.bat` itself was **not** run, and no network calls were made by the code during validation. Runtime behaviour on a real Windows machine (Ollama pull, Telegram pairing, pyautogui under a live desktop, pywinauto UIA) still needs a first real install to confirm.
