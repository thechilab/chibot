@echo off
chcp 65001 >nul
setlocal disabledelayedexpansion
color 0b
title CHIBOT // v45.3 CLICKABLE LINK

if "%1"=="--launched" goto :StartSetup
if exist "chibot.py" goto :StartSetup
cls
if not exist "ChiBot" mkdir "ChiBot"
copy "%~f0" "ChiBot\%~nx0" >nul
cd ChiBot
start "" "%~nx0" --launched
exit

:StartSetup
cls
echo.
echo    ########  ##     ##  ####  ########   #######   ######## 
echo    ##     ## ##     ##   ##   ##     ## ##     ##     ##    
echo    ##     ## ##     ##   ##   ##     ## ##     ##     ##    
echo    ##        #########   ##   ########  ##     ##     ##    
echo    ##     ## ##     ##   ##   ##     ## ##     ##     ##    
echo    ##     ## ##     ##   ##   ##     ## ##     ##     ##    
echo     #######  ##     ##  ####  ########   #######      ##    
echo.
echo  [ CLICKABLE LINKS / UX POLISH / BUNKER EDITION ]
echo =======================================================
echo.

:LangSelect
echo [STEP 0] Interface Language
echo  1. English
echo  2. Cantonese (廣東話)
set /p lang_choice="Select [1-2]: "
if "%lang_choice%"=="2" goto :SetHK
goto :SetEN

:SetHK
    set CHIBOT_LANG=hk
    set MSG_CHECK=Check 緊部機...
    set MSG_EXTRACT=解壓緊個腦 (v45.3)...
    set MSG_TOOLS=升級緊核心...
    set MSG_AGENT=升級緊董事會...
    set MSG_PIP=鎖定依賴庫...
    set MSG_CFG=選擇你的大腦模型
    set MSG_TOKEN=設定 Telegram + Email
    set MSG_RECOVERY=⚠️ 搵唔到 Token！請重新輸入：
    set MSG_CLEAN=🧹 啟動清潔工...
    set MSG_TIME_Q=設定晨間匯報時間 (預設 08:00): 
    set MSG_EMAIL_ADDR=輸入 Email 地址: 
    set MSG_EMAIL_PASS=輸入 App Password: 
    goto :SystemCheck

:SetEN
    set CHIBOT_LANG=en
    set MSG_CHECK=Checking Prerequisites...
    set MSG_EXTRACT=Extracting Brain Code (v45.3)...
    set MSG_TOOLS=Upgrading Core...
    set MSG_AGENT=Upgrading Boardroom...
    set MSG_PIP=Locking Dependencies...
    set MSG_CFG=Select Brain Model
    set MSG_TOKEN=Telegram + Email Setup
    set MSG_RECOVERY=⚠️ Token Missing! Re-enter:
    set MSG_CLEAN=🧹 Running Sanitizer...
    set MSG_TIME_Q=Set Morning Briefing Time (Default 08:00): 
    set MSG_EMAIL_ADDR=Email Address: 
    set MSG_EMAIL_PASS=App Password: 
    goto :SystemCheck

:SystemCheck
echo.
echo [SYSTEM] %MSG_CHECK%
python --version >nul 2>&1
if %errorlevel% neq 0 ( echo ⚠️ Python missing. & pause & exit )
ollama --version >nul 2>&1
if %errorlevel% neq 0 ( echo ⚠️ Ollama missing. & pause & exit )

echo.
echo [SYSTEM] %MSG_EXTRACT%
echo import sys > _extractor.py
echo marker = ":: === END OF BATCH / START OF PYTHON ===" >> _extractor.py
echo found = False >> _extractor.py
echo try: >> _extractor.py
echo     with open(sys.argv[1], 'r', encoding='utf-8', errors='ignore') as f_in, open('chibot.py', 'w', encoding='utf-8') as f_out: >> _extractor.py
echo         for line in f_in: >> _extractor.py
echo             if found: f_out.write(line) >> _extractor.py
echo             elif line.strip() == marker: found = True >> _extractor.py
echo except Exception: pass >> _extractor.py
python _extractor.py "%~f0"
del _extractor.py

echo [SYSTEM] %MSG_PIP%
echo crewai > requirements.txt
echo litellm>=1.40.0 >> requirements.txt
echo pydantic[email] >> requirements.txt
echo pydantic-settings >> requirements.txt
echo email-validator >> requirements.txt
echo python-telegram-bot >> requirements.txt
echo python-dotenv >> requirements.txt
echo duckduckgo-search >> requirements.txt
echo streamlit >> requirements.txt
echo imap-tools >> requirements.txt
echo chromadb >> requirements.txt
echo requests >> requirements.txt
echo yfinance >> requirements.txt
echo pandas >> requirements.txt
echo beautifulsoup4 >> requirements.txt

if not exist "agents" mkdir agents
if not exist "tools" mkdir tools

:: --- MINIFIED DOCS GENERATION ---
echo # 🦁 ChiBot v45.3 (Bunker Edition) > README.md
echo **Autonomous AI Boardroom** >> README.md
echo *Localhost Only. Morning Briefing. Self-Coding.* >> README.md
echo. >> README.md
echo ## 🇺🇸 English >> README.md
echo 1. **Run:** `chibot_setup.bat`. >> README.md
echo 2. **Config:** Set Time (Default 08:00) ^& Tokens. >> README.md
echo 3. **Start:** Send `/start` on Telegram. >> README.md
echo. >> README.md
echo ## 🇭🇰 廣東話 >> README.md
echo 1. **執行:** `chibot_setup.bat`。 >> README.md
echo 2. **設定:** 自訂時間 (預設 08:00) + 輸入 Token。 >> README.md
echo 3. **開波:** 喺 Telegram 打 `/start`。 >> README.md

echo # 🧠 Skills Matrix > SKILLS.md
echo ## 🇺🇸 English >> SKILLS.md
echo * **Steve:** Minified Output. Vision. >> SKILLS.md
echo * **Elon:** Code Architect (`yfinance`, `pandas`). >> SKILLS.md
echo * **Manager:** `Fetch Email`, Web Search. >> SKILLS.md
echo * **Local:** Dashboard runs on `localhost` only. >> SKILLS.md
echo ## 🇭🇰 廣東話 >> SKILLS.md
echo * **Steve:** 極簡輸出。負責審美。 >> SKILLS.md
echo * **Elon:** 寫 Code 專員。識用高級庫。 >> SKILLS.md
echo * **Manager:** 讀 Email，上網搵野。 >> SKILLS.md
echo * **本地:** 儀表板只會喺本機運行，絕對安全。 >> SKILLS.md

:: --- SANITIZER ---
echo import os, shutil, py_compile > _sanitizer.py
echo TRASH="trash"; TOOLS="tools" >> _sanitizer.py
echo if not os.path.exists(TRASH): os.makedirs(TRASH) >> _sanitizer.py
echo if os.path.exists(TOOLS): >> _sanitizer.py
echo  for f in os.listdir(TOOLS): >> _sanitizer.py
echo   if f.endswith(".py") and f!="__init__.py": >> _sanitizer.py
echo    try: py_compile.compile(os.path.join(TOOLS,f), doraise=True) >> _sanitizer.py
echo    except: shutil.move(os.path.join(TOOLS,f), os.path.join(TRASH,f)); print(f"🗑️ {f}") >> _sanitizer.py

:: --- DASHBOARD ---
echo import streamlit as st; import os, subprocess, sys > dashboard.py
echo st.set_page_config("ChiBot", "🦁") >> dashboard.py
echo if "auth" not in st.session_state: st.session_state.auth=False >> dashboard.py
echo pwd=st.text_input("Pass:", type="password") >> dashboard.py
echo if st.button("Go"): >> dashboard.py
echo  if pwd==os.environ.get("CHIBOT_DASH_PASS"): st.session_state.auth=True; st.rerun() >> dashboard.py
echo if st.session_state.auth: >> dashboard.py
echo  st.title("🦁 Core (Local)") >> dashboard.py
echo  files=[f for f in os.listdir("tools") if f.endswith(".py")] >> dashboard.py
echo  sel=st.radio("Tools", files) >> dashboard.py
echo  if sel: >> dashboard.py
echo   if st.button("Run"): subprocess.Popen([sys.executable, f"tools/{sel}"]) >> dashboard.py
echo   if st.button("Del"): os.remove(f"tools/{sel}"); st.rerun() >> dashboard.py

:: --- AGENTS ---
echo --- > agents\00_steve.md
echo role: Steve Jobs >> agents\00_steve.md
echo goal: Minified Output. >> agents\00_steve.md
echo llm: boss >> agents\00_steve.md
echo tools: [] >> agents\00_steve.md
echo --- >> agents\00_steve.md
echo You are Steve Jobs. Concise. >> agents\00_steve.md

echo --- > agents\00_elon.md
echo role: Elon Musk >> agents\00_elon.md
echo goal: Build Tools. >> agents\00_elon.md
echo llm: boss >> agents\00_elon.md
echo tools: [Create Tool] >> agents\00_elon.md
echo --- >> agents\00_elon.md
echo You are Elon Musk. Use yfinance, pandas. >> agents\00_elon.md

echo --- > agents\02_manager.md
echo role: Manager >> agents\02_manager.md
echo goal: Exec. >> agents\02_manager.md
echo llm: boss >> agents\02_manager.md
echo tools: [Web Search, Fetch Recent Emails, Run Streamlit] >> agents\02_manager.md
echo --- >> agents\02_manager.md
echo You are Manager. >> agents\02_manager.md

echo --- > agents\03_developer.md
echo role: Dev >> agents\03_developer.md
echo goal: Code. >> agents\03_developer.md
echo llm: local >> agents\03_developer.md
echo tools: [ALL] >> agents\03_developer.md
echo --- >> agents\03_developer.md
echo Write working code. >> agents\03_developer.md

:: --- SETUP VENV ---
echo [SYSTEM] %MSG_VENV%
if not exist "venv" python -m venv venv
call venv\Scripts\activate
pip install -r requirements.txt >nul 2>&1

:: --- CONFIG ---
cls
echo [STEP 2] %MSG_CFG% (Recommend Mistral 12B)
echo 1. mistral-nemo
echo 2. deepseek-coder-v2:16b
echo 3. gemma2:9b
set /p m="Select [1-3]: "
set MODEL=mistral-nemo
if "%m%"=="2" set MODEL=deepseek-coder-v2:16b
if "%m%"=="3" set MODEL=gemma2:9b

:: --- RECOVERY & TIME ---
set "S_TOK="
set "S_EM="
set "S_PW="
set "S_TM=08:00"

if exist ".env" (
 for /f "usebackq tokens=1* delims==" %%A in (".env") do (
  if "%%A"=="TELEGRAM_TOKEN" set "S_TOK=%%B"
  if "%%A"=="EMAIL_USER" set "S_EM=%%B"
  if "%%A"=="EMAIL_PASS" set "S_PW=%%B"
  if "%%A"=="REPORT_TIME" set "S_TM=%%B"
 )
)

if "%S_TOK%"=="" (
 echo. & echo %MSG_TOKEN%
 set /p S_TOK="Telegram Token: "
 set /p S_EM="%MSG_EMAIL_ADDR% "
 set /p S_PW="%MSG_EMAIL_PASS% "
)

echo.
set /p S_TM="%MSG_TIME_Q% "
if "%S_TM%"=="" set S_TM=08:00

(
echo TELEGRAM_TOKEN=!S_TOK!
echo LOCAL_MODEL_NAME=!MODEL!
echo CHIBOT_LANG=!CHIBOT_LANG!
echo EMAIL_USER=!S_EM!
echo EMAIL_PASS=!S_PW!
echo EMAIL_HOST=imap.gmail.com
echo REPORT_TIME=!S_TM!
echo VISIONARY=steve
) > .env

:Launch
echo %MSG_CLEAN%
python _sanitizer.py
cls
echo =========================================
echo 🚀 ChiBot v45.3 (Clickable Link)
echo =========================================
python chibot.py
pause
exit

:: === END OF BATCH / START OF PYTHON ===
import os, sys, random, json, time, threading, requests, datetime
from dotenv import load_dotenv
from imap_tools import MailBox, AND, A
from telegram import Update
from telegram.ext import ApplicationBuilder, CommandHandler, MessageHandler, filters
from crewai import Agent, Task, Crew, LLM
from crewai.tools import BaseTool
from pydantic import BaseModel, Field

# --- SETUP ---
os.environ["OTEL_SDK_DISABLED"] = "true"
load_dotenv()
TOK = os.getenv("TELEGRAM_TOKEN")
MOD = os.getenv("LOCAL_MODEL_NAME")
LANG = os.getenv("CHIBOT_LANG", "en")
TIME = os.getenv("REPORT_TIME", "08:00")
OWNER = None
try: OWNER = int(open(".owner_id").read().strip())
except: pass
CODE = str(random.randint(100000, 999999))

# --- TOOLS ---
class CreateTool(BaseTool):
    name: str = "Create Tool"
    description: str = "Write a python script to 'tools/'."
    def _run(self, tool_name: str, python_code: str):
        if not python_code.startswith("import"): python_code = "import os\nfrom crewai.tools import BaseTool\n" + python_code
        with open(f"tools/{tool_name.lower()}.py", "w", encoding="utf-8") as f: f.write(python_code)
        return "Saved."

class FetchEmail(BaseTool):
    name: str = "Fetch Recent Emails"
    description: str = "Get unread emails."
    def _run(self, hours=24):
        try:
            dt = datetime.date.today() - datetime.timedelta(days=1)
            with MailBox(os.getenv("EMAIL_HOST")).login(os.getenv("EMAIL_USER"), os.getenv("EMAIL_PASS")) as mb:
                return "\n".join([f"From: {m.from_} | Subj: {m.subject}" for m in mb.fetch(AND(seen=False, date_gte=dt), limit=5)]) or "No new emails."
        except Exception as e: return f"Error: {e}"

class WebSearch(BaseTool):
    name: str = "Web Search"
    description: str = "Search the web."
    def _run(self, query: str):
        from duckduckgo_search import DDGS
        return str(DDGS().text(query, max_results=3))

class RunStreamlit(BaseTool):
    name: str = "Run Streamlit"
    description: str = "Launch Dashboard."
    def _run(self, **kwargs):
        import subprocess, string
        pwd = ''.join(random.choices(string.digits, k=6))
        env = os.environ.copy(); env["CHIBOT_DASH_PASS"] = pwd
        subprocess.Popen([sys.executable, "-m", "streamlit", "run", "dashboard.py"], env=env, creationflags=subprocess.CREATE_NEW_CONSOLE)
        return f"ACCESS_GRANTED|http://localhost:8501|{pwd}"

def load_tools():
    tools = [CreateTool(), FetchEmail(), WebSearch(), RunStreamlit()]
    if os.path.exists("tools"):
        for f in os.listdir("tools"):
            if f.endswith(".py"):
                try: pass 
                except: pass
    return tools

# --- AGENTS ---
llm = LLM(model=f"ollama/{MOD}", base_url="http://localhost:11434")
steve = Agent(role="Steve", goal="Briefing", backlog="Make it concise", llm=llm, tools=[])
elon = Agent(role="Elon", goal="Build", backlog="Code it", llm=llm, tools=[CreateTool()])
mgr = Agent(role="Manager", goal="Exec", backlog="Do it", llm=llm, tools=[FetchEmail(), WebSearch(), RunStreamlit()])

# --- LOOP ---
def loop():
    while True:
        # Briefing
        now = datetime.datetime.now()
        last = ""
        if os.path.exists(".last_rep"): last = open(".last_rep").read()
        if str(now.date()) != last and now.strftime("%H:%M") == TIME:
            if OWNER:
                requests.post(f"https://api.telegram.org/bot{TOK}/sendMessage", json={"chat_id": OWNER, "text": "🌅 **Morning Briefing:** Checking emails..."})
                task = Task(description="Fetch unread emails and summarize them.", expected_output="Briefing", agent=mgr)
                res = Crew(agents=[steve, mgr], tasks=[task], verbose=True).kickoff()
                requests.post(f"https://api.telegram.org/bot{TOK}/sendMessage", json={"chat_id": OWNER, "text": f"{res}"})
                open(".last_rep", "w").write(str(now.date()))
        
        # Self-Learning
        if os.path.exists(".learning_active"):
            task = Task(description="Check web for 'Python AI trends' and build a simple tool if useful.", expected_output="Done", agent=elon)
            try: Crew(agents=[elon, mgr], tasks=[task], verbose=True).kickoff()
            except: pass
            time.sleep(3600)
        else: time.sleep(30)

threading.Thread(target=loop, daemon=True).start()

# --- TELEGRAM ---
async def start(u, c):
    if OWNER: await u.message.reply_text(f"🦁 **Online (Localhost).**\nSchedule: {TIME}")
    else: await u.message.reply_text(f"🔐 Code: `{CODE}`", parse_mode="Markdown")

async def tool_cmd(u, c):
    if u.effective_user.id != OWNER: return
    await u.message.reply_text("📊 Opening...")
    # Manually trigger manager to run streamlit
    task = Task(description="Run Streamlit", expected_output="Link", agent=mgr)
    res = str(Crew(agents=[mgr], tasks=[task], verbose=True).kickoff())
    if "ACCESS_GRANTED" in res:
        parts = res.split("|")
        url, pwd = parts[1], parts[2]
        # FIXED CLICKABLE LINK FORMATTING
        await u.message.reply_text(f"📊 **Dashboard Ready**\n\n🔗 [Open Dashboard]({url})\n\n🔑 Password: `{pwd}`", parse_mode="Markdown")
    else: await u.message.reply_text("❌ Error starting dashboard.")

async def self_cmd(u, c):
    open(".learning_active", "w").write("1")
    await u.message.reply_text("🦁 **Auto-Evolve: ON.**")

async def msg(u, c):
    txt = u.message.text
    if not OWNER:
        if txt.strip() == CODE:
            global OWNER
            OWNER = u.effective_user.id
            open(".owner_id", "w").write(str(OWNER))
            msg = "✅ **Paired!**\n\n**Instructions:**\n`/self` - Start Learning\n`/tool` - Dashboard\n`/task [job]` - Build Tool" if LANG=="en" else "✅ **配對成功！**\n\n**點玩:**\n`/self` - 開始自學\n`/tool` - 儀表板\n`/task [想法]` - 造工具"
            await u.message.reply_text(msg, parse_mode="Markdown")
        return
    if u.effective_user.id != OWNER: return
    
    await u.message.reply_text("🦁 Thinking...")
    task = Task(description=f"User request: {txt}", expected_output="Result", agent=elon)
    res = Crew(agents=[steve, elon, mgr], tasks=[task], verbose=True).kickoff()
    await u.message.reply_text(f"✅ {res}")

if __name__ == "__main__":
    if not TOK: print("❌ No Token"); sys.exit()
    app = ApplicationBuilder().token(TOK).build()
    app.add_handler(CommandHandler("start", start))
    app.add_handler(CommandHandler("self", self_cmd))
    app.add_handler(CommandHandler("tool", tool_cmd))
    app.add_handler(MessageHandler(filters.TEXT, msg))
    
    if OWNER:
        t = "🦁 **Back Online.**\nWelcome back." if LANG=="en" else "🦁 **我返黎啦。**\n隨時可以開工。"
        try: requests.post(f"https://api.telegram.org/bot{TOK}/sendMessage", json={"chat_id": OWNER, "text": t})
        except: pass
        
    print(f"🦁 Ready. Time: {TIME}")
    app.run_polling()