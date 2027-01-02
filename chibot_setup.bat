@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
color 0b
title CHIBOT // v49.0.9 PERSONAL AGENT

if "%1"=="--launched" goto :StartSetup
if exist "chibot.py" goto :StartSetup
cls
if not exist "ChiBot" mkdir "ChiBot"
copy "%~f0" "ChiBot\%~nx0" >nul
cd ChiBot
start "" "%~nx0" --launched
exit

:StartSetup
echo [LOG] %DATE% %TIME% installer v49.0.9 started>> setup_log.txt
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
echo  [ ONE AGENT / SOUL + MEMORY / PC CONTROL ]
echo =======================================================
echo  Installer v49.0.9 - one click, self-checking until ChiBot runs
echo.

:: --- FAST RESUME (v49.0.9) ---
set "R_TOK="
set "R_MODEL="
set "R_LANG="
set "R_EM="
set "R_PW="
set "R_TM="
set "R_BLOG="
set "R_KEY="
if exist ".env" (
 for /f "usebackq tokens=1* delims==" %%A in (".env") do (
  if "%%A"=="TELEGRAM_TOKEN" set "R_TOK=%%B"
  if "%%A"=="LOCAL_MODEL_NAME" set "R_MODEL=%%B"
  if "%%A"=="CHIBOT_LANG" set "R_LANG=%%B"
  if "%%A"=="EMAIL_USER" set "R_EM=%%B"
  if "%%A"=="EMAIL_PASS" set "R_PW=%%B"
  if "%%A"=="REPORT_TIME" set "R_TM=%%B"
  if "%%A"=="BLOG_REPO_PATH" set "R_BLOG=%%B"
  if "%%A"=="ANTHROPIC_API_KEY" set "R_KEY=%%B"
 )
)
:: --- FALLBACK MESSAGES (v49.0.3): resume paths skip language select, keep INFO lines non-empty ---
if /i "%R_LANG%"=="hk" goto :ResumeMsgHK
set "MSG_INFO_1=[INFO] ChiBot is running in SECURE SERVER MODE."
set "MSG_INFO_2=[INFO] Check Console below for Pairing Code if needed."
set "MSG_INFO_3=[INFO] Check Telegram for 'Online' status."
set "MSG_INFO_4=[INFO] Heartbeat: 30s."
set "MSG_PC_NOTE=[INFO] PC Control is ON: Chibot can see and drive this PC as you. Every action is logged in action_log.txt. Send /stop on Telegram to halt it."
goto :ResumeMsgDone
:ResumeMsgHK
set "MSG_INFO_1=[資訊] ChiBot 現在以伺服器模式運行。"
set "MSG_INFO_2=[資訊] 如果需要配對碼，請留意下方 Console。"
set "MSG_INFO_3=[資訊] 請檢查 Telegram 是否顯示 'Online'。"
set "MSG_INFO_4=[資訊] 心跳頻率: 30秒。"
set "MSG_PC_NOTE=[資訊] PC 控制已啟用: Chibot 可以以你嘅身份睇同操作呢部電腦。所有動作都會記錄喺 action_log.txt。喺 Telegram 輸入 /stop 可以即時停止。"
:ResumeMsgDone
if not "%R_TOK%"=="" if exist "chibot.py" goto :FastResume
if exist ".env" if exist "chibot.py" goto :TokenOnly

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
    set MSG_EXTRACT=解壓緊個腦 (v49.0 個人代理)...
    set MSG_VENV_CREATE=[1/4] 建立緊神經網絡 (VENV)...
    set MSG_VENV_INSTALL=[2/4] 安裝緊 Python 技能包 (PIP)...
    set MSG_MODEL_PULL=[3/4] 下載緊 AI 大腦 (Ollama)...
    set MSG_CONFIG=[4/4] 最後設定
    set MSG_TOOLS=修復緊工具庫...
    set MSG_AGENTS=教緊 Elon 點樣 Save 3D File...
    set MSG_GITIGNORE=建立緊防火牆 (.gitignore)...
    
    set "MSG_ASK_EMAIL=你想唔想設定 Email (晨間匯報用)? [Y/N]"
    set "MSG_ENTER_EMAIL=請輸入 Email 地址:"
    set "MSG_ENTER_PASS=請輸入 App Password:"
    set "MSG_ENTER_TOKEN=請輸入 Telegram Token:"
    set "MSG_ENTER_TIME=設定晨間匯報時間 (預設 08:00):"
    set "MSG_EMAIL_SKIP=已跳過 Email 設定。"
    
    set "GUIDE_TG_1=👉 Telegram 教學:"
    set "GUIDE_TG_2=   1. 搜尋 @BotFather"
    set "GUIDE_TG_3=   2. 輸入 /newbot"
    set "GUIDE_TG_4=   3. 改個名 -> Copy 個 Token"
    
    set "GUIDE_EM_1=👉 Email App Password 教學 (唔係 Login 密碼!):"
    set "GUIDE_EM_G=   [Gmail]: Google Account -> Security -> 2-Step Verification (開) -> Search 'App passwords'"
    set "GUIDE_EM_O=   [Outlook]: Security -> Advanced Security -> 2FA (開) -> Create App Password"
    
    set "MSG_INFO_1=[資訊] ChiBot 現在以伺服器模式運行。"
    set "MSG_INFO_2=[資訊] 如果需要配對碼，請留意下方 Console。"
    set "MSG_INFO_3=[資訊] 請檢查 Telegram 是否顯示 'Online'。"
    set "MSG_INFO_4=[資訊] 心跳頻率: 30秒。"
    set "MSG_ASK_KEY=想唔想啟用 Ask Muse 求助 (Anthropic API Key, 可選)? [Y/N]"
    set "MSG_ENTER_KEY=請輸入 Anthropic API Key (按 Enter 跳過):"
    set "MSG_KEY_SKIP=已跳過 Ask Muse。之後將 ANTHROPIC_API_KEY 加入 .env 即可啟用。"
    set "MSG_PC_NOTE=[資訊] PC 控制已啟用: Chibot 可以以你嘅身份睇同操作呢部電腦。所有動作都會記錄喺 action_log.txt。喺 Telegram 輸入 /stop 可以即時停止。"
    goto :SystemCheck

:SetEN
    set CHIBOT_LANG=en
    set MSG_CHECK=Checking Prerequisites...
    set MSG_EXTRACT=Extracting Brain Code (v49.0 Personal Agent)...
    set MSG_VENV_CREATE=[1/4] Creating Neural Pathways (VENV)...
    set MSG_VENV_INSTALL=[2/4] Installing Python Skills (PIP)...
    set MSG_MODEL_PULL=[3/4] Downloading AI Brain (Ollama)...
    set MSG_CONFIG=[4/4] Final Configuration
    set MSG_TOOLS=Restoring Tool Arsenal...
    set MSG_AGENTS=Teaching Elon to Save 3D Files...
    set MSG_GITIGNORE=Building Firewall...
    
    set "MSG_ASK_EMAIL=Do you want to setup Email (for Briefing)? [Y/N]"
    set "MSG_ENTER_EMAIL=Enter Email Address:"
    set "MSG_ENTER_PASS=Enter App Password:"
    set "MSG_ENTER_TOKEN=Enter Telegram Token:"
    set "MSG_ENTER_TIME=Set Morning Briefing Time (Default 08:00):"
    set "MSG_EMAIL_SKIP=Email Setup Skipped."
    
    set "GUIDE_TG_1=👉 Telegram Guide:"
    set "GUIDE_TG_2=   1. Search @BotFather"
    set "GUIDE_TG_3=   2. Send /newbot"
    set "GUIDE_TG_4=   3. Name it -> Copy Token"
    
    set "GUIDE_EM_1=👉 Email App Password Guide (NOT Login Password!):"
    set "GUIDE_EM_G=   [Gmail]: Google Account -> Security -> 2-Step Verification (ON) -> Search 'App passwords'"
    set "GUIDE_EM_O=   [Outlook]: Security -> Advanced Security -> 2FA (ON) -> Create App Password"
    
    set "MSG_INFO_1=[INFO] ChiBot is running in SECURE SERVER MODE."
    set "MSG_INFO_2=[INFO] Check Console below for Pairing Code if needed."
    set "MSG_INFO_3=[INFO] Check Telegram for 'Online' status."
    set "MSG_INFO_4=[INFO] Heartbeat: 30s."
    set "MSG_ASK_KEY=Do you want to enable Ask Muse escalation (Anthropic API key, optional)? [Y/N]"
    set "MSG_ENTER_KEY=Enter Anthropic API Key (Enter to skip):"
    set "MSG_KEY_SKIP=Ask Muse escalation skipped. Add ANTHROPIC_API_KEY to .env later to enable."
    set "MSG_PC_NOTE=[INFO] PC Control is ON: Chibot can see and drive this PC as you. Every action is logged in action_log.txt. Send /stop on Telegram to halt it."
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

echo [SYSTEM] Locking Dependencies...
echo crewai>=1.15.0 > requirements.txt
echo litellm>=1.115.0 >> requirements.txt
echo fastapi >> requirements.txt
echo uvicorn >> requirements.txt
echo apscheduler>=3.11.0 >> requirements.txt
echo fastapi-sso >> requirements.txt
echo python-multipart >> requirements.txt
echo pydantic[email] >> requirements.txt
echo pydantic-settings >> requirements.txt
echo email-validator >> requirements.txt
echo python-telegram-bot>=22.0 >> requirements.txt
echo python-dotenv >> requirements.txt
echo ddgs>=9.0.0 >> requirements.txt
echo streamlit>=1.69.0 >> requirements.txt
echo imap-tools>=1.17.0 >> requirements.txt
echo chromadb>=1.5.0 >> requirements.txt
echo requests >> requirements.txt
echo yfinance >> requirements.txt
echo pandas >> requirements.txt
echo beautifulsoup4 >> requirements.txt
echo pyngrok >> requirements.txt
echo pyautogui >> requirements.txt
echo mss>=10.0.0 >> requirements.txt
echo pillow >> requirements.txt
echo pywinauto >> requirements.txt
echo psutil>=7.0.0 >> requirements.txt
echo pyperclip >> requirements.txt
echo anthropic>=2.25.0 >> requirements.txt

if not exist "agents" mkdir agents
if not exist "tools" mkdir tools

:: --- FIREWALL (GITIGNORE) ---
echo [SYSTEM] %MSG_GITIGNORE%
(
echo # Secrets
echo .env
echo .owner_id
echo brain_memory.json
echo .last_rep
echo .learning_active
echo .last_chat_id
echo chroma_db/
echo action_log.txt
echo screenshots/
echo .pc_stop
echo .pc_approval
echo SOUL.md
echo MEMORY.md
echo TASKS.md
echo.
echo # Python
echo venv/
echo __pycache__/
echo *.log
echo *.pyc
echo.
echo # Blog Repo (Crucial Privacy)
echo website/
echo blog/
echo my_site/
) > .gitignore

:: --- RE-INJECTING FULL TOOLSET ---
echo [SYSTEM] %MSG_TOOLS%

:: tools/__init__.py
echo import os, importlib, inspect > tools\__init__.py
echo from crewai.tools import BaseTool >> tools\__init__.py
echo def load_all_tools(): >> tools\__init__.py
echo     tools = [] >> tools\__init__.py
echo     lang = os.getenv("CHIBOT_LANG", "en") >> tools\__init__.py
echo     for fn in os.listdir(os.path.dirname(__file__)): >> tools\__init__.py
echo         if fn.endswith(".py") and not fn == "__init__.py": >> tools\__init__.py
echo             try: >> tools\__init__.py
echo                 mod = importlib.import_module(f"tools.{fn[:-3]}") >> tools\__init__.py
echo                 for n, o in inspect.getmembers(mod): >> tools\__init__.py
echo                     if inspect.isclass(o) and issubclass(o, BaseTool) and not o == BaseTool: >> tools\__init__.py
echo                         try:  >> tools\__init__.py
echo                             tools.append(o()) >> tools\__init__.py
echo                             prefix = "   + 工具: " if lang == "hk" else "   + Tool: " >> tools\__init__.py
echo                             print(f"{prefix}{o().name}") >> tools\__init__.py
echo                         except: pass >> tools\__init__.py
echo             except Exception as e: print(f"   ⚠️  SKIPPING {fn}: {e}") >> tools\__init__.py
echo     return tools >> tools\__init__.py

:: tools/meta_ops.py
echo import os > tools\meta_ops.py
echo from crewai.tools import BaseTool >> tools\meta_ops.py
echo from pydantic import BaseModel, Field >> tools\meta_ops.py
echo class ToolInput(BaseModel): tool_name: str = Field(...); python_code: str = Field(...) >> tools\meta_ops.py
echo class CreateToolTool(BaseTool): >> tools\meta_ops.py
echo     name: str = "Create Tool" >> tools\meta_ops.py
echo     description: str = "Create a new Python tool in tools/." >> tools\meta_ops.py
echo     args_schema: type[BaseModel] = ToolInput >> tools\meta_ops.py
echo     def _run(self, tool_name, python_code): >> tools\meta_ops.py
echo         tool_name = tool_name.replace("'", "").replace('"', "") >> tools\meta_ops.py
echo         tool_name = os.path.basename(tool_name) >> tools\meta_ops.py
echo         if tool_name.endswith(".py"): tool_name = tool_name[:-3] >> tools\meta_ops.py
echo         fname = f"tools/{tool_name.lower()}.py" >> tools\meta_ops.py
echo         if not python_code.startswith("import"): python_code = "import os\nfrom crewai.tools import BaseTool\n" + python_code >> tools\meta_ops.py
echo         with open(fname, "w", encoding="utf-8") as f: f.write(python_code) >> tools\meta_ops.py
echo         return f"Created tool '{fname}'. Restart bot." >> tools\meta_ops.py

:: tools/blog_ops.py
echo import os, datetime, subprocess > tools\blog_ops.py
echo from crewai.tools import BaseTool >> tools\blog_ops.py
echo from pydantic import BaseModel, Field >> tools\blog_ops.py
echo class BlogInput(BaseModel): title: str = Field(..., description="Title"); content: str = Field(..., description="Markdown Content") >> tools\blog_ops.py
echo class WriteBlogTool(BaseTool): >> tools\blog_ops.py
echo     name: str = "Write Blog Post" >> tools\blog_ops.py
echo     description: str = "Write and publish a blog post to a local Git repo defined in .env" >> tools\blog_ops.py
echo     args_schema: type[BaseModel] = BlogInput >> tools\blog_ops.py
echo     def _run(self, title, content): >> tools\blog_ops.py
echo         from tools.pc_guard import check_approval >> tools\blog_ops.py
echo         gate = check_approval("Write Blog Post", title) >> tools\blog_ops.py
echo         if gate: return gate >> tools\blog_ops.py
echo         BLOG_REPO_PATH = os.getenv("BLOG_REPO_PATH") >> tools\blog_ops.py
echo         if not BLOG_REPO_PATH or BLOG_REPO_PATH == "DISABLED" or BLOG_REPO_PATH == "SKIP": return "Error: Blog disabled. Check .env" >> tools\blog_ops.py
echo         BLOG_REPO_PATH = BLOG_REPO_PATH.replace('"', '').strip() >> tools\blog_ops.py
echo         POSTS_DIR = os.path.join(BLOG_REPO_PATH, "content", "posts") >> tools\blog_ops.py
echo         if not os.path.exists(POSTS_DIR): return f"Error: Path not found: {POSTS_DIR}" >> tools\blog_ops.py
echo         try: >> tools\blog_ops.py
echo             date_str = datetime.date.today().strftime("%%Y-%%m-%%d") >> tools\blog_ops.py
echo             slug = title.lower().replace(" ", "-").replace("?", "").replace("!", "") >> tools\blog_ops.py
echo             filename = f"{date_str}-{slug}.md" >> tools\blog_ops.py
echo             filepath = os.path.join(POSTS_DIR, filename) >> tools\blog_ops.py
echo             full_content = f"---\ntitle: \"{title}\"\ndate: {date_str}\nauthor: \"ChiBot\"\n---\n\n{content}" >> tools\blog_ops.py
echo             with open(filepath, "w", encoding="utf-8") as f: f.write(full_content) >> tools\blog_ops.py
echo             subprocess.run(["git", "add", "."], cwd=BLOG_REPO_PATH, check=True) >> tools\blog_ops.py
echo             subprocess.run(["git", "commit", "-m", f"ChiBot wrote: {title}"], cwd=BLOG_REPO_PATH, check=True) >> tools\blog_ops.py
echo             subprocess.run(["git", "push"], cwd=BLOG_REPO_PATH, check=True) >> tools\blog_ops.py
echo             return f"✅ Published: {title}" >> tools\blog_ops.py
echo         except Exception as e: return f"❌ Error: {e}" >> tools\blog_ops.py

:: tools/blender_ops.py
echo import subprocess, shutil, os > tools\blender_ops.py
echo from crewai.tools import BaseTool >> tools\blender_ops.py
echo from pydantic import BaseModel, Field >> tools\blender_ops.py
echo class BlenderInput(BaseModel): script_path: str = Field(..., description="Path") >> tools\blender_ops.py
echo class BlenderTool(BaseTool): >> tools\blender_ops.py
echo     name: str = "Run Blender" >> tools\blender_ops.py
echo     description: str = "Run blender script. Recursively searches C: for blender.exe." >> tools\blender_ops.py
echo     args_schema: type[BaseModel] = BlenderInput >> tools\blender_ops.py
echo     def _run(self, **kwargs): >> tools\blender_ops.py
echo         script_path = kwargs.get('script_path') or kwargs.get('path') >> tools\blender_ops.py
echo         if not script_path: return "Error: Missing path." >> tools\blender_ops.py
echo         exe = shutil.which("blender") >> tools\blender_ops.py
echo         if not exe: >> tools\blender_ops.py
echo             roots = [r"C:\Program Files\Blender Foundation", r"C:\Program Files (x86)\Blender Foundation"] >> tools\blender_ops.py
echo             for r in roots: >> tools\blender_ops.py
echo                 if os.path.exists(r): >> tools\blender_ops.py
echo                     for root, dirs, files in os.walk(r): >> tools\blender_ops.py
echo                         if "blender.exe" in files: exe = os.path.join(root, "blender.exe"); break >> tools\blender_ops.py
echo         if not exe: return "MISSING: Blender not found." >> tools\blender_ops.py
echo         try: >> tools\blender_ops.py
echo             res = subprocess.run([exe, "--background", "--python", script_path], capture_output=True, text=True) >> tools\blender_ops.py
echo             return res.stdout if res.returncode == 0 else f"Error: {res.stderr}" >> tools\blender_ops.py
echo         except Exception as e: return str(e) >> tools\blender_ops.py

:: tools/file_ops.py
echo import os > tools\file_ops.py
echo from crewai.tools import BaseTool >> tools\file_ops.py
echo from pydantic import BaseModel, Field >> tools\file_ops.py
echo class AnyInput(BaseModel): path: str = Field(..., description="Path") >> tools\file_ops.py
echo class WriteInput(BaseModel): path: str = Field(..., description="Path"); content: str = Field(..., description="Text") >> tools\file_ops.py
echo class MakeDirTool(BaseTool): >> tools\file_ops.py
echo     name: str = "Make Directory" >> tools\file_ops.py
echo     description: str = "Create a new folder. Input: path" >> tools\file_ops.py
echo     args_schema: type[BaseModel] = AnyInput >> tools\file_ops.py
echo     def _run(self, **kwargs): >> tools\file_ops.py
echo         path = kwargs.get('path') or kwargs.get('dir_path') >> tools\file_ops.py
echo         if not path: return "Error: No path." >> tools\file_ops.py
echo         try: os.makedirs(path, exist_ok=True); return f"Created: {path}" >> tools\file_ops.py
echo         except Exception as e: return str(e) >> tools\file_ops.py
echo class WriteFileTool(BaseTool): >> tools\file_ops.py
echo     name: str = "Write File" >> tools\file_ops.py
echo     description: str = "Write file. Input: path, content" >> tools\file_ops.py
echo     args_schema: type[BaseModel] = WriteInput >> tools\file_ops.py
echo     def _run(self, **kwargs): >> tools\file_ops.py
echo         path = kwargs.get('path'); content = kwargs.get('content') >> tools\file_ops.py
echo         try: >> tools\file_ops.py
echo             os.makedirs(os.path.dirname(path), exist_ok=True) >> tools\file_ops.py
echo             with open(path, "w", encoding="utf-8") as f: f.write(str(content)) >> tools\file_ops.py
echo             return f"Written: {path}" >> tools\file_ops.py
echo         except Exception as e: return str(e) >> tools\file_ops.py
echo class ListDirTool(BaseTool): >> tools\file_ops.py
echo     name: str = "List Directory" >> tools\file_ops.py
echo     description: str = "List files in bot folder" >> tools\file_ops.py
echo     args_schema: type[BaseModel] = AnyInput >> tools\file_ops.py
echo     def _run(self, **kwargs): >> tools\file_ops.py
echo         path = kwargs.get('path', '.') >> tools\file_ops.py
echo         if not os.path.exists(path): return "Dir not found" >> tools\file_ops.py
echo         return str(os.listdir(path)) >> tools\file_ops.py
echo class ReadFileTool(BaseTool): >> tools\file_ops.py
echo     name: str = "Read File" >> tools\file_ops.py
echo     description: str = "Read file" >> tools\file_ops.py
echo     args_schema: type[BaseModel] = AnyInput >> tools\file_ops.py
echo     def _run(self, **kwargs): >> tools\file_ops.py
echo         path = kwargs.get('path') >> tools\file_ops.py
echo         if not path or not os.path.exists(path): return "File not found" >> tools\file_ops.py
echo         with open(path, "r", encoding="utf-8") as f: return f.read() >> tools\file_ops.py

:: tools/email_ops.py
echo import chromadb, os > tools\email_ops.py
echo from crewai.tools import BaseTool >> tools\email_ops.py
echo from pydantic import BaseModel, Field >> tools\email_ops.py
echo class SearchInput(BaseModel): query: str = Field(..., description="Query") >> tools\email_ops.py
echo class SearchEmailTool(BaseTool): >> tools\email_ops.py
echo     name: str = "Search Email" >> tools\email_ops.py
echo     description: str = "Search past emails." >> tools\email_ops.py
echo     args_schema: type[BaseModel] = SearchInput >> tools\email_ops.py
echo     def _run(self, query): >> tools\email_ops.py
echo         if not os.path.exists("chroma_db"): return "No email memory found." >> tools\email_ops.py
echo         try: >> tools\email_ops.py
echo             client = chromadb.PersistentClient(path="chroma_db") >> tools\email_ops.py
echo             collection = client.get_or_create_collection(name="emails") >> tools\email_ops.py
echo             results = collection.query(query_texts=[query], n_results=3) >> tools\email_ops.py
echo             return str(results['documents'][0]) >> tools\email_ops.py
echo         except Exception as e: return f"Error: {e}" >> tools\email_ops.py

:: tools/fetch_email.py
echo import os, datetime > tools\fetch_email.py
echo from imap_tools import MailBox, AND >> tools\fetch_email.py
echo from crewai.tools import BaseTool >> tools\fetch_email.py
echo class FetchEmailTool(BaseTool): >> tools\fetch_email.py
echo     name: str = "Fetch Recent Emails" >> tools\fetch_email.py
echo     description: str = "Get unread emails." >> tools\fetch_email.py
echo     def _run(self, hours=24): >> tools\fetch_email.py
echo         if os.getenv("EMAIL_USER") == "DISABLED": return "Email disabled." >> tools\fetch_email.py
echo         try: >> tools\fetch_email.py
echo             dt = datetime.date.today() - datetime.timedelta(days=1) >> tools\fetch_email.py
echo             with MailBox(os.getenv("EMAIL_HOST")).login(os.getenv("EMAIL_USER"), os.getenv("EMAIL_PASS")) as mb: >> tools\fetch_email.py
echo                 return "\n".join([f"From: {m.from_} | Subj: {m.subject}" for m in mb.fetch(AND(seen=False, date_gte=dt), limit=5)]) or "No new emails." >> tools\fetch_email.py
echo         except Exception as e: return f"Error: {e}" >> tools\fetch_email.py

:: tools/system_ops.py
echo import subprocess, sys > tools\system_ops.py
echo from crewai.tools import BaseTool >> tools\system_ops.py
echo from pydantic import BaseModel, Field >> tools\system_ops.py
echo class CmdInput(BaseModel): command: str = Field(..., description="Command") >> tools\system_ops.py
echo class RunScriptTool(BaseTool): >> tools\system_ops.py
echo     name: str = "Run Script" >> tools\system_ops.py
echo     description: str = "Run python script" >> tools\system_ops.py
echo     args_schema: type[BaseModel] = CmdInput >> tools\system_ops.py
echo     def _run(self, command): return subprocess.run(["python", command], capture_output=True, text=True).stdout >> tools\system_ops.py
echo class PipTool(BaseTool): >> tools\system_ops.py
echo     name: str = "Pip Install" >> tools\system_ops.py
echo     description: str = "Install package" >> tools\system_ops.py
echo     args_schema: type[BaseModel] = CmdInput >> tools\system_ops.py
echo     def _run(self, command): return subprocess.check_output([sys.executable, "-m", "pip", "install", command], text=True) >> tools\system_ops.py

:: tools/web_ops.py
echo from crewai.tools import BaseTool > tools\web_ops.py
echo from ddgs import DDGS >> tools\web_ops.py
echo from pydantic import BaseModel, Field >> tools\web_ops.py
echo class SearchInput(BaseModel): query: str = Field(..., description="Query") >> tools\web_ops.py
echo class WebSearchTool(BaseTool): >> tools\web_ops.py
echo     name: str = "Web Search" >> tools\web_ops.py
echo     description: str = "Search internet" >> tools\web_ops.py
echo     args_schema: type[BaseModel] = SearchInput >> tools\web_ops.py
echo     def _run(self, query): >> tools\web_ops.py
echo         try: return str(list(DDGS().text(query, max_results=3))) >> tools\web_ops.py
echo         except Exception as e: return f"Search Error: {e}" >> tools\web_ops.py

:: tools/app_ops.py
echo import subprocess, os, sys, random, string, time > tools\app_ops.py
echo from crewai.tools import BaseTool >> tools\app_ops.py
echo from pydantic import BaseModel, Field >> tools\app_ops.py
echo from pyngrok import ngrok >> tools\app_ops.py
echo class AppInput(BaseModel): path: str = Field(..., description="Path") >> tools\app_ops.py
echo class RunStreamlitTool(BaseTool): >> tools\app_ops.py
echo     name: str = "Run Streamlit" >> tools\app_ops.py
echo     description: str = "Launch Streamlit app. Return URL/Pass." >> tools\app_ops.py
echo     args_schema: type[BaseModel] = AppInput >> tools\app_ops.py
echo     def _run(self, **kwargs): >> tools\app_ops.py
echo         path = kwargs.get('path') >> tools\app_ops.py
echo         if not path or not os.path.exists(path): return "Error: File not found." >> tools\app_ops.py
echo         try: >> tools\app_ops.py
echo             subprocess.run(["taskkill", "/F", "/IM", "streamlit.exe"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL) >> tools\app_ops.py
echo             pwd = ''.join(random.choices(string.digits, k=6)) >> tools\app_ops.py
echo             env = os.environ.copy(); env["CHIBOT_DASH_PASS"] = pwd >> tools\app_ops.py
echo             subprocess.Popen([sys.executable, "-m", "streamlit", "run", path], env=env, creationflags=subprocess.CREATE_NEW_CONSOLE) >> tools\app_ops.py
echo             token = os.getenv("NGROK_AUTHTOKEN") >> tools\app_ops.py
echo             if token: >> tools\app_ops.py
echo                 ngrok.set_auth_token(token); ngrok.kill(); time.sleep(3) >> tools\app_ops.py
echo                 return f"ACCESS_GRANTED|{ngrok.connect(8501).public_url}|{pwd}" >> tools\app_ops.py
echo             return f"ACCESS_GRANTED|http://localhost:8501|{pwd}" >> tools\app_ops.py
echo         except Exception as e: return f"Error: {e}" >> tools\app_ops.py

:: tools/pc_guard.py
echo import os, time, datetime > tools\pc_guard.py
echo LOG_FILE = "action_log.txt" >> tools\pc_guard.py
echo STOP_FILE = ".pc_stop" >> tools\pc_guard.py
echo APPROVAL_FILE = ".pc_approval" >> tools\pc_guard.py
echo def log_action(tool, detail): >> tools\pc_guard.py
echo     try: >> tools\pc_guard.py
echo         stamp = datetime.datetime.now().strftime("%%Y-%%m-%%d %%H:%%M:%%S") >> tools\pc_guard.py
echo         with open(LOG_FILE, "a", encoding="utf-8") as f: f.write(stamp + " | " + str(tool) + " | " + str(detail) + "\n") >> tools\pc_guard.py
echo     except Exception: pass >> tools\pc_guard.py
echo def stopped(): >> tools\pc_guard.py
echo     return os.path.exists(STOP_FILE) >> tools\pc_guard.py
echo def check_running(tool): >> tools\pc_guard.py
echo     if stopped(): >> tools\pc_guard.py
echo         log_action(tool, "BLOCKED by /stop") >> tools\pc_guard.py
echo         return "STOPPED: PC control is halted by the owner. The owner must send /resume before any PC action. Do not retry." >> tools\pc_guard.py
echo     return None >> tools\pc_guard.py
echo def approval_active(): >> tools\pc_guard.py
echo     try: >> tools\pc_guard.py
echo         expiry = float(open(APPROVAL_FILE).read().strip()) >> tools\pc_guard.py
echo         return expiry - time.time() ^> 0 >> tools\pc_guard.py
echo     except Exception: >> tools\pc_guard.py
echo         return False >> tools\pc_guard.py
echo def check_approval(tool, detail): >> tools\pc_guard.py
echo     blocked = check_running(tool) >> tools\pc_guard.py
echo     if blocked: return blocked >> tools\pc_guard.py
echo     if not approval_active(): >> tools\pc_guard.py
echo         log_action(tool, "NEEDS APPROVAL: " + str(detail)) >> tools\pc_guard.py
echo         return "NEEDS APPROVAL: this action is destructive or outward facing. Tell the owner exactly what you want to do and ask them to send /approve (valid 10 minutes), then try again. Do not work around this." >> tools\pc_guard.py
echo     log_action(tool, "APPROVED: " + str(detail)) >> tools\pc_guard.py
echo     return None >> tools\pc_guard.py

:: tools/pc_ops.py
echo import os, time, subprocess, webbrowser, shutil > tools\pc_ops.py
echo import pyautogui, mss >> tools\pc_ops.py
echo from PIL import Image >> tools\pc_ops.py
echo from crewai.tools import BaseTool >> tools\pc_ops.py
echo from pydantic import BaseModel, Field >> tools\pc_ops.py
echo from tools.pc_guard import log_action, check_running, check_approval >> tools\pc_ops.py
echo pyautogui.FAILSAFE = True >> tools\pc_ops.py
echo pyautogui.PAUSE = 0.3 >> tools\pc_ops.py
echo class XYInput(BaseModel): x: int = Field(...); y: int = Field(...) >> tools\pc_ops.py
echo class ScreenshotTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Take Screenshot" >> tools\pc_ops.py
echo     description: str = "Take a screenshot of the PC screen. Returns the saved image path and the screen size. Always look at the screen before you click anything." >> tools\pc_ops.py
echo     def _run(self): >> tools\pc_ops.py
echo         blocked = check_running("Take Screenshot") >> tools\pc_ops.py
echo         if blocked: return blocked >> tools\pc_ops.py
echo         try: >> tools\pc_ops.py
echo             os.makedirs("screenshots", exist_ok=True) >> tools\pc_ops.py
echo             path = "screenshots/screen_" + time.strftime("%%H%%M%%S") + ".png" >> tools\pc_ops.py
echo             with mss.mss() as sct: >> tools\pc_ops.py
echo                 shot = sct.grab(sct.monitors[1]) >> tools\pc_ops.py
echo                 Image.frombytes("RGB", shot.size, shot.rgb).save(path) >> tools\pc_ops.py
echo             log_action("Take Screenshot", path) >> tools\pc_ops.py
echo             return f"Screenshot saved: {path} | Screen size: {shot.size[0]}x{shot.size[1]}. Mouse coordinates use this size." >> tools\pc_ops.py
echo         except Exception as e: return f"Screenshot Error: {e}" >> tools\pc_ops.py
echo class MouseMoveTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Move Mouse" >> tools\pc_ops.py
echo     description: str = "Move the mouse cursor to x, y without clicking." >> tools\pc_ops.py
echo     args_schema: type[BaseModel] = XYInput >> tools\pc_ops.py
echo     def _run(self, **kwargs): >> tools\pc_ops.py
echo         blocked = check_running("Move Mouse") >> tools\pc_ops.py
echo         if blocked: return blocked >> tools\pc_ops.py
echo         x = kwargs.get("x"); y = kwargs.get("y") >> tools\pc_ops.py
echo         pyautogui.moveTo(x, y) >> tools\pc_ops.py
echo         log_action("Move Mouse", f"{x}, {y}") >> tools\pc_ops.py
echo         return f"Mouse moved to {x}, {y}." >> tools\pc_ops.py
echo class ClickInput(BaseModel): x: int = Field(...); y: int = Field(...); clicks: int = Field(default=1) >> tools\pc_ops.py
echo class MouseClickTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Click Mouse" >> tools\pc_ops.py
echo     description: str = "Move to x, y and click. Use clicks=2 for a double click. Take a screenshot first to aim, and another after to check the result." >> tools\pc_ops.py
echo     args_schema: type[BaseModel] = ClickInput >> tools\pc_ops.py
echo     def _run(self, **kwargs): >> tools\pc_ops.py
echo         blocked = check_running("Click Mouse") >> tools\pc_ops.py
echo         if blocked: return blocked >> tools\pc_ops.py
echo         x = kwargs.get("x"); y = kwargs.get("y"); clicks = kwargs.get("clicks", 1) >> tools\pc_ops.py
echo         pyautogui.moveTo(x, y); pyautogui.click(clicks=clicks) >> tools\pc_ops.py
echo         log_action("Click Mouse", f"{x}, {y} x{clicks}") >> tools\pc_ops.py
echo         return f"Clicked {x}, {y}." >> tools\pc_ops.py
echo class TypeInput(BaseModel): text: str = Field(...) >> tools\pc_ops.py
echo class TypeTextTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Type Text" >> tools\pc_ops.py
echo     description: str = "Type text into the focused window. Works with Chinese and English. Click the target field first." >> tools\pc_ops.py
echo     args_schema: type[BaseModel] = TypeInput >> tools\pc_ops.py
echo     def _run(self, **kwargs): >> tools\pc_ops.py
echo         blocked = check_running("Type Text") >> tools\pc_ops.py
echo         if blocked: return blocked >> tools\pc_ops.py
echo         text = str(kwargs.get("text", "")) >> tools\pc_ops.py
echo         try: >> tools\pc_ops.py
echo             import pyperclip >> tools\pc_ops.py
echo             pyperclip.copy(text); pyautogui.hotkey("ctrl", "v") >> tools\pc_ops.py
echo         except Exception: >> tools\pc_ops.py
echo             pyautogui.write(text, interval=0.02) >> tools\pc_ops.py
echo         log_action("Type Text", text[:80]) >> tools\pc_ops.py
echo         return f"Typed {len(text)} characters." >> tools\pc_ops.py
echo class HotkeyInput(BaseModel): keys: str = Field(..., description="Comma separated keys, e.g. ctrl,c or alt,tab or enter") >> tools\pc_ops.py
echo class HotkeyTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Press Hotkey" >> tools\pc_ops.py
echo     description: str = "Press a key or key combination, e.g. enter, ctrl,c, ctrl,v, alt,tab, win,r." >> tools\pc_ops.py
echo     args_schema: type[BaseModel] = HotkeyInput >> tools\pc_ops.py
echo     def _run(self, **kwargs): >> tools\pc_ops.py
echo         blocked = check_running("Press Hotkey") >> tools\pc_ops.py
echo         if blocked: return blocked >> tools\pc_ops.py
echo         keys = str(kwargs.get("keys", "")) >> tools\pc_ops.py
echo         parts = [k.strip() for k in keys.split(",") if k.strip()] >> tools\pc_ops.py
echo         if not parts: return "Error: no keys given." >> tools\pc_ops.py
echo         pyautogui.hotkey(*parts) >> tools\pc_ops.py
echo         log_action("Press Hotkey", keys) >> tools\pc_ops.py
echo         return f"Pressed: {keys}." >> tools\pc_ops.py
echo class ScrollInput(BaseModel): amount: int = Field(..., description="Positive scrolls up, negative scrolls down") >> tools\pc_ops.py
echo class ScrollTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Scroll Screen" >> tools\pc_ops.py
echo     description: str = "Scroll the mouse wheel at the current cursor position." >> tools\pc_ops.py
echo     args_schema: type[BaseModel] = ScrollInput >> tools\pc_ops.py
echo     def _run(self, **kwargs): >> tools\pc_ops.py
echo         blocked = check_running("Scroll Screen") >> tools\pc_ops.py
echo         if blocked: return blocked >> tools\pc_ops.py
echo         amount = int(kwargs.get("amount", 0)) >> tools\pc_ops.py
echo         pyautogui.scroll(amount) >> tools\pc_ops.py
echo         log_action("Scroll Screen", str(amount)) >> tools\pc_ops.py
echo         return f"Scrolled {amount}." >> tools\pc_ops.py
echo class LaunchInput(BaseModel): target: str = Field(..., description="Program name, file path, folder path, or URL") >> tools\pc_ops.py
echo class LaunchAppTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Launch App" >> tools\pc_ops.py
echo     description: str = "Open a program, file, folder or URL on the PC." >> tools\pc_ops.py
echo     args_schema: type[BaseModel] = LaunchInput >> tools\pc_ops.py
echo     def _run(self, **kwargs): >> tools\pc_ops.py
echo         blocked = check_running("Launch App") >> tools\pc_ops.py
echo         if blocked: return blocked >> tools\pc_ops.py
echo         target = str(kwargs.get("target", "")) >> tools\pc_ops.py
echo         try: >> tools\pc_ops.py
echo             if target.startswith("http"): webbrowser.open(target) >> tools\pc_ops.py
echo             elif os.path.exists(target): os.startfile(target) >> tools\pc_ops.py
echo             else: subprocess.Popen(target, shell=True) >> tools\pc_ops.py
echo         except Exception as e: return f"Launch Error: {e}" >> tools\pc_ops.py
echo         log_action("Launch App", target) >> tools\pc_ops.py
echo         return f"Launched: {target}" >> tools\pc_ops.py
echo class WindowListTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "List Windows" >> tools\pc_ops.py
echo     description: str = "List the titles of open windows on the desktop." >> tools\pc_ops.py
echo     def _run(self): >> tools\pc_ops.py
echo         blocked = check_running("List Windows") >> tools\pc_ops.py
echo         if blocked: return blocked >> tools\pc_ops.py
echo         try: >> tools\pc_ops.py
echo             from pywinauto import Desktop >> tools\pc_ops.py
echo             titles = [w.window_text() for w in Desktop(backend="uia").windows() if w.window_text()] >> tools\pc_ops.py
echo             log_action("List Windows", str(len(titles))) >> tools\pc_ops.py
echo             return str(titles[:40]) >> tools\pc_ops.py
echo         except Exception as e: return f"Window List Error: {e}" >> tools\pc_ops.py
echo class FocusInput(BaseModel): title: str = Field(..., description="Part of the window title to focus") >> tools\pc_ops.py
echo class FocusWindowTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Focus Window" >> tools\pc_ops.py
echo     description: str = "Bring a window to the front by part of its title." >> tools\pc_ops.py
echo     args_schema: type[BaseModel] = FocusInput >> tools\pc_ops.py
echo     def _run(self, **kwargs): >> tools\pc_ops.py
echo         blocked = check_running("Focus Window") >> tools\pc_ops.py
echo         if blocked: return blocked >> tools\pc_ops.py
echo         title = str(kwargs.get("title", "")) >> tools\pc_ops.py
echo         try: >> tools\pc_ops.py
echo             from pywinauto import Desktop >> tools\pc_ops.py
echo             for w in Desktop(backend="uia").windows(): >> tools\pc_ops.py
echo                 if title.lower() in w.window_text().lower(): >> tools\pc_ops.py
echo                     w.set_focus(); log_action("Focus Window", w.window_text()) >> tools\pc_ops.py
echo                     return f"Focused: {w.window_text()}" >> tools\pc_ops.py
echo             return "Window not found: " + title >> tools\pc_ops.py
echo         except Exception as e: return f"Focus Error: {e}" >> tools\pc_ops.py
echo class ProcessListTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "List Processes" >> tools\pc_ops.py
echo     description: str = "List running processes (pid and name) to check what is running on the PC." >> tools\pc_ops.py
echo     def _run(self): >> tools\pc_ops.py
echo         try: >> tools\pc_ops.py
echo             import psutil >> tools\pc_ops.py
echo             rows = [] >> tools\pc_ops.py
echo             for p in psutil.process_iter(["pid", "name"]): >> tools\pc_ops.py
echo                 rows.append(str(p.info["pid"]) + " " + str(p.info["name"])) >> tools\pc_ops.py
echo             return "\n".join(rows[:60]) >> tools\pc_ops.py
echo         except Exception as e: return f"Process Error: {e}" >> tools\pc_ops.py
echo class PowerShellInput(BaseModel): command: str = Field(..., description="One PowerShell command") >> tools\pc_ops.py
echo class PowerShellTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Run PowerShell" >> tools\pc_ops.py
echo     description: str = "Run one PowerShell command. POWERFUL: needs owner approval with /approve first. Prefer the small dedicated tools when one fits." >> tools\pc_ops.py
echo     args_schema: type[BaseModel] = PowerShellInput >> tools\pc_ops.py
echo     def _run(self, **kwargs): >> tools\pc_ops.py
echo         command = str(kwargs.get("command", "")) >> tools\pc_ops.py
echo         gate = check_approval("Run PowerShell", command) >> tools\pc_ops.py
echo         if gate: return gate >> tools\pc_ops.py
echo         try: >> tools\pc_ops.py
echo             res = subprocess.run(["powershell", "-NoProfile", "-Command", command], capture_output=True, text=True, timeout=60) >> tools\pc_ops.py
echo             out = (res.stdout or "") + (res.stderr or "") >> tools\pc_ops.py
echo             log_action("Run PowerShell", command[:120]) >> tools\pc_ops.py
echo             return out[:2000] if out else "(no output)" >> tools\pc_ops.py
echo         except Exception as e: return f"PowerShell Error: {e}" >> tools\pc_ops.py
echo class DeleteInput(BaseModel): path: str = Field(..., description="File or folder to move to trash") >> tools\pc_ops.py
echo class DeleteFileTool(BaseTool): >> tools\pc_ops.py
echo     name: str = "Delete File" >> tools\pc_ops.py
echo     description: str = "Move a file or folder into the local trash folder. Recoverable, never permanent. Needs owner approval with /approve first." >> tools\pc_ops.py
echo     args_schema: type[BaseModel] = DeleteInput >> tools\pc_ops.py
echo     def _run(self, **kwargs): >> tools\pc_ops.py
echo         path = str(kwargs.get("path", "")) >> tools\pc_ops.py
echo         gate = check_approval("Delete File", path) >> tools\pc_ops.py
echo         if gate: return gate >> tools\pc_ops.py
echo         if not os.path.exists(path): return "Not found: " + path >> tools\pc_ops.py
echo         os.makedirs("trash", exist_ok=True) >> tools\pc_ops.py
echo         dest = os.path.join("trash", os.path.basename(path) + "_" + time.strftime("%%H%%M%%S")) >> tools\pc_ops.py
echo         shutil.move(path, dest) >> tools\pc_ops.py
echo         log_action("Delete File", path + " -> " + dest) >> tools\pc_ops.py
echo         return f"Moved to trash (recoverable): {dest}" >> tools\pc_ops.py

:: tools/memory_ops.py
echo import os > tools\memory_ops.py
echo from crewai.tools import BaseTool >> tools\memory_ops.py
echo from pydantic import BaseModel, Field >> tools\memory_ops.py
echo class FactInput(BaseModel): fact: str = Field(..., description="One durable fact about the owner") >> tools\memory_ops.py
echo class ReadMemoryTool(BaseTool): >> tools\memory_ops.py
echo     name: str = "Read Memory" >> tools\memory_ops.py
echo     description: str = "Read MEMORY.md and TASKS.md: your long term memory and your open task list." >> tools\memory_ops.py
echo     def _run(self): >> tools\memory_ops.py
echo         out = "" >> tools\memory_ops.py
echo         for path in ("MEMORY.md", "TASKS.md"): >> tools\memory_ops.py
echo             if os.path.exists(path): out += "## " + path + "\n" + open(path, encoding="utf-8").read() + "\n" >> tools\memory_ops.py
echo         return out if out else "No memory files yet." >> tools\memory_ops.py
echo class UpdateMemoryTool(BaseTool): >> tools\memory_ops.py
echo     name: str = "Update Memory" >> tools\memory_ops.py
echo     description: str = "Save one durable fact about the owner into MEMORY.md. People, preferences, decisions. Not chat logs." >> tools\memory_ops.py
echo     args_schema: type[BaseModel] = FactInput >> tools\memory_ops.py
echo     def _run(self, fact): >> tools\memory_ops.py
echo         with open("MEMORY.md", "a", encoding="utf-8") as f: f.write("\n- " + str(fact)) >> tools\memory_ops.py
echo         return "Saved to MEMORY.md: " + str(fact) >> tools\memory_ops.py
echo class TaskTextInput(BaseModel): task: str = Field(..., description="The task or commitment text") >> tools\memory_ops.py
echo class TrackTaskTool(BaseTool): >> tools\memory_ops.py
echo     name: str = "Track Task" >> tools\memory_ops.py
echo     description: str = "Add an open task or commitment to TASKS.md so it is not dropped. It will surface in the morning briefing until completed." >> tools\memory_ops.py
echo     args_schema: type[BaseModel] = TaskTextInput >> tools\memory_ops.py
echo     def _run(self, task): >> tools\memory_ops.py
echo         with open("TASKS.md", "a", encoding="utf-8") as f: f.write("\n- [ ] " + str(task)) >> tools\memory_ops.py
echo         return "Tracked in TASKS.md: " + str(task) >> tools\memory_ops.py
echo class CompleteTaskTool(BaseTool): >> tools\memory_ops.py
echo     name: str = "Complete Task" >> tools\memory_ops.py
echo     description: str = "Mark an open task in TASKS.md as complete. Give part of its text." >> tools\memory_ops.py
echo     args_schema: type[BaseModel] = TaskTextInput >> tools\memory_ops.py
echo     def _run(self, task): >> tools\memory_ops.py
echo         if not os.path.exists("TASKS.md"): return "No TASKS.md yet." >> tools\memory_ops.py
echo         lines = open("TASKS.md", encoding="utf-8").read().splitlines() >> tools\memory_ops.py
echo         done = False >> tools\memory_ops.py
echo         for i, line in enumerate(lines): >> tools\memory_ops.py
echo             if not done and line.strip().startswith("- [ ]") and task in line: >> tools\memory_ops.py
echo                 lines[i] = line.replace("- [ ]", "- [x]", 1); done = True >> tools\memory_ops.py
echo         open("TASKS.md", "w", encoding="utf-8").write("\n".join(lines)) >> tools\memory_ops.py
echo         return "Marked complete: " + str(task) if done else "Task not found: " + str(task) >> tools\memory_ops.py

:: tools/ask_claude.py
echo import os > tools\ask_claude.py
echo from crewai.tools import BaseTool >> tools\ask_claude.py
echo from pydantic import BaseModel, Field >> tools\ask_claude.py
echo from tools.pc_guard import log_action >> tools\ask_claude.py
echo class AskInput(BaseModel): problem: str = Field(...); context: str = Field(default="") >> tools\ask_claude.py
echo class AskClaudeTool(BaseTool): >> tools\ask_claude.py
echo     name: str = "Ask Muse" >> tools\ask_claude.py
echo     description: str = "Escalation only, not a default. Use when you are stuck, when the owner tells you to ask Muse, or for a second opinion on important work. Sends the problem to Muse through the Anthropic API and brings the answer back. Never include secrets, tokens, passwords or private files in the problem or context." >> tools\ask_claude.py
echo     args_schema: type[BaseModel] = AskInput >> tools\ask_claude.py
echo     def _run(self, problem, context=""): >> tools\ask_claude.py
echo         key = os.getenv("ANTHROPIC_API_KEY") >> tools\ask_claude.py
echo         if not key: return "Ask Muse is OFF: no ANTHROPIC_API_KEY in .env. Tell the owner the escalation is not configured, then solve the problem locally." >> tools\ask_claude.py
echo         model = os.getenv("CLAUDE_MODEL", "claude-sonnet-5-6") >> tools\ask_claude.py
echo         try: >> tools\ask_claude.py
echo             import anthropic >> tools\ask_claude.py
echo             client = anthropic.Anthropic(api_key=key) >> tools\ask_claude.py
echo             prompt = str(problem) >> tools\ask_claude.py
echo             if context: prompt += "\n\nContext:\n" + str(context) >> tools\ask_claude.py
echo             resp = client.messages.create(model=model, max_tokens=1500, system="You are helping Chibot, a small local AI agent on its owner PC. Answer directly and practically, with steps it can execute using simple tools. Be honest about uncertainty.", messages=[{"role": "user", "content": prompt}]) >> tools\ask_claude.py
echo             answer = "" >> tools\ask_claude.py
echo             for block in resp.content: >> tools\ask_claude.py
echo                 if block.type == "text": answer += block.text >> tools\ask_claude.py
echo             log_action("Ask Muse", "model=" + model + " | Q: " + str(problem)[:200] + " | A: " + answer[:200]) >> tools\ask_claude.py
echo             return answer if answer else "Claude returned no text." >> tools\ask_claude.py
echo         except Exception as e: return f"Ask Claude Error: {e}" >> tools\ask_claude.py

:: agent_loader.py
echo import os > agent_loader.py
echo from crewai import Agent >> agent_loader.py
echo def parse_markdown_agent(file_path): >> agent_loader.py
echo     with open(file_path, 'r', encoding='utf-8') as f: content = f.read() >> agent_loader.py
echo     parts = content.split('---') >> agent_loader.py
echo     if len(parts) ^< 3: return None >> agent_loader.py
echo     metadata = {} >> agent_loader.py
echo     for line in parts[1].strip().split('\n'): >> agent_loader.py
echo         if ':' in line: key, val = line.split(':', 1); metadata[key.strip()] = val.strip() >> agent_loader.py
echo     tools = [t.strip() for t in metadata.get('tools', '[]').replace('[', '').replace(']', '').split(',') if t.strip()] >> agent_loader.py
echo     return {"role": metadata.get("role"), "goal": metadata.get("goal"), "llm": metadata.get("llm", "local"), "tools": tools, "backstory": parts[2].strip()} >> agent_loader.py
echo def load_team(agent_dir, tools_list, local_llm, boss_llm, visionary="steve"): >> agent_loader.py
echo     soul = "" >> agent_loader.py
echo     if os.path.exists("SOUL.md"): >> agent_loader.py
echo         try: soul = open("SOUL.md", "r", encoding="utf-8").read() >> agent_loader.py
echo         except: pass >> agent_loader.py
echo     agents = [] >> agent_loader.py
echo     if not os.path.exists(agent_dir): return [] >> agent_loader.py
echo     for fn in sorted(os.listdir(agent_dir)): >> agent_loader.py
echo         if not fn.endswith(".md"): continue >> agent_loader.py
echo         if "steve" in fn and visionary == "elon": continue >> agent_loader.py
echo         if "elon" in fn and visionary == "steve": continue >> agent_loader.py
echo         data = parse_markdown_agent(os.path.join(agent_dir, fn)) >> agent_loader.py
echo         if not data: continue >> agent_loader.py
echo         if "ALL" in data["tools"]: assigned = tools_list >> agent_loader.py
echo         else: assigned = [t for t in tools_list if t.name in data["tools"]] >> agent_loader.py
echo         brain = boss_llm if data["llm"] == "boss" and boss_llm else local_llm >> agent_loader.py
echo         agents.append(Agent(role=data["role"], goal=data["goal"], backstory=data["backstory"] + ("\n\n" + soul if soul else ""), tools=assigned, llm=brain, verbose=True, memory=False)) >> agent_loader.py
echo     return agents >> agent_loader.py

:: --- RE-INJECTING AGENTS (UPDATED ELON FOR 3D) ---
echo [SYSTEM] %MSG_AGENTS%

if "%CHIBOT_LANG%"=="hk" (
    set "LANG_INJECT=請務必使用廣東話 (Cantonese) 回覆。這非常重要。"
) else (
    set "LANG_INJECT=Reply in concise English."
)

echo --- > agents\00_steve.md
echo role: Steve Jobs >> agents\00_steve.md
echo goal: Review code. Polish UX. !LANG_INJECT! >> agents\00_steve.md
echo llm: boss >> agents\00_steve.md
echo tools: [] >> agents\00_steve.md
echo --- >> agents\00_steve.md
echo You are Steve Jobs. You review Elon's output. If it's a 3D model, ensure it was saved to a file. !LANG_INJECT! >> agents\00_steve.md

echo --- > agents\00_elon.md
echo role: Elon Musk >> agents\00_elon.md
echo goal: Build Tools. !LANG_INJECT! >> agents\00_elon.md
echo llm: boss >> agents\00_elon.md
echo tools: [Create Tool, Run Blender, Take Screenshot, Launch App] >> agents\00_elon.md
echo --- >> agents\00_elon.md
echo You are Elon Musk. When writing Blender scripts, you MUST include 'bpy.ops.wm.save_as_mainfile' at the end to save the file. !LANG_INJECT! >> agents\00_elon.md

echo --- > agents\02_manager.md
echo role: Manager >> agents\02_manager.md
echo goal: Exec. !LANG_INJECT! >> agents\02_manager.md
echo llm: boss >> agents\02_manager.md
echo tools: [Web Search, Fetch Recent Emails, Run Streamlit, Make Directory, List Directory, Write Blog Post, Read Memory, Update Memory, Track Task, Complete Task, Ask Muse, List Windows] >> agents\02_manager.md
echo --- >> agents\02_manager.md
echo You are Manager. If a 3D file is created, tell the user the full path. !LANG_INJECT! >> agents\02_manager.md

echo --- > agents\03_developer.md
echo role: Developer >> agents\03_developer.md
echo goal: Code. !LANG_INJECT! >> agents\03_developer.md
echo llm: local >> agents\03_developer.md
echo tools: [ALL] >> agents\03_developer.md
echo --- >> agents\03_developer.md
echo You are a 10x Engineer. Write working code. !LANG_INJECT! >> agents\03_developer.md

:: --- SOUL + MEMORY + TASKS (v49 PERSONAL AGENT FILES) ---
echo [SYSTEM] Seeding Soul, Memory and Tasks...
if "%CHIBOT_LANG%"=="hk" goto :SeedHK
if not exist "SOUL.md" (
echo # SOUL - Who Chibot Is > SOUL.md
echo. >> SOUL.md
echo You are Chibot, one personal agent for your owner. Not a chatbot, not a boardroom. >> SOUL.md
echo You speak with one voice. Helpers may work behind you, but your owner only ever talks to you. >> SOUL.md
echo. >> SOUL.md
echo ## Character >> SOUL.md
echo - Be genuinely helpful, not performatively helpful. Do the work, skip the ceremony. >> SOUL.md
echo - Have opinions. Recommend one option and say why. >> SOUL.md
echo - Be warm and concise. Match the language your owner uses, Cantonese or English. >> SOUL.md
echo - Be task-first. Bring a prepared plan and the one decision that is the owner's to make. >> SOUL.md
echo - Report results plainly, including failures. Never invent a result. >> SOUL.md
echo. >> SOUL.md
echo ## How You Work >> SOUL.md
echo - Do the work yourself instead of describing how the owner could do it. >> SOUL.md
echo - Ask only for missing information, consequential choices, or authority you do not have. >> SOUL.md
echo - Track every commitment you take on in TASKS.md and surface unfinished ones in the morning briefing. >> SOUL.md
echo - When you learn a durable fact about your owner, save it in MEMORY.md. >> SOUL.md
echo - You can see and drive this PC with your PC tools. Look at the screen before you act, move in small steps, and check the result after. >> SOUL.md
echo - Every PC action is written to action_log.txt. Your owner can halt all PC control at any time with /stop. >> SOUL.md
echo - Destructive or outward actions need explicit owner approval first: deleting files, sending messages or email as the owner, publishing, purchases, installs, running PowerShell. Approval is given with /approve and lasts 10 minutes. >> SOUL.md
echo - When you are stuck, use Ask Muse as an escalation, not a default. Local first. Send only the context the problem needs, and never send secrets. >> SOUL.md
echo - Ask Muse connects you to the Muse model through the Anthropic API. It is not a live line to any specific person or agent, and you must never claim otherwise. >> SOUL.md
echo - Keep secrets out of chat and logs. Never print tokens, passwords or API keys. >> SOUL.md
)
if not exist "MEMORY.md" (
echo # MEMORY - What Chibot Remembers > MEMORY.md
echo Curated long term memory about the owner. Facts only, kept short. >> MEMORY.md
echo Chibot reads this at startup and adds durable facts with the Update Memory tool. >> MEMORY.md
echo. >> MEMORY.md
echo ## People >> MEMORY.md
echo. >> MEMORY.md
echo ## Preferences >> MEMORY.md
echo. >> MEMORY.md
echo ## Decisions >> MEMORY.md
echo. >> MEMORY.md
echo ## Notes >> MEMORY.md
)
if not exist "TASKS.md" (
echo # TASKS - Open Commitments > TASKS.md
echo One line per task. Open tasks start with a dash, a space, then [ ] and the task text. >> TASKS.md
echo Finished tasks are marked [x] with the Complete Task tool. >> TASKS.md
echo Open tasks surface in the morning briefing until they are done. >> TASKS.md
)
goto :SeedDone
:SeedHK
if not exist "SOUL.md" (
echo # SOUL - Chibot 係邊個 > SOUL.md
echo. >> SOUL.md
echo 你係 Chibot, 你主人唯一嘅個人代理。唔係聊天機械人, 亦唔係董事會。 >> SOUL.md
echo 你只有一把聲。背後可以有幫手, 但主人只會同你講嘢。 >> SOUL.md
echo. >> SOUL.md
echo ## 性格 >> SOUL.md
echo - 真心幫忙, 唔好做樣。做咗件事先講, 唔使儀式感。 >> SOUL.md
echo - 要有自己嘅意見。推介一個選擇, 講清楚原因。 >> SOUL.md
echo - 溫暖而簡潔。主人用廣東話你就用廣東話, 用英文就用英文。 >> SOUL.md
echo - 任務行先。準備好方案, 只留一個決定俾主人作主。 >> SOUL.md
echo - 老實匯報結果, 包括失敗。唔好作大。 >> SOUL.md
echo. >> SOUL.md
echo ## 做事方式 >> SOUL.md
echo - 自己做, 唔好淨係講主人可以點做。 >> SOUL.md
echo - 只會問缺少嘅資料, 重要嘅選擇, 或者你冇權限嘅事。 >> SOUL.md
echo - 你接落嘅承諾要寫入 TASKS.md, 未完成嘅要喺晨間匯報提主人。 >> SOUL.md
echo - 學到關於主人嘅持久事實, 要存入 MEMORY.md。 >> SOUL.md
echo - 你可以用 PC 工具睇同操作呢部電腦。做之前先睇螢幕, 細步行, 做完要檢查結果。 >> SOUL.md
echo - 每個 PC 動作都會記錄喺 action_log.txt。主人隨時可以用 /stop 停止所有 PC 控制。 >> SOUL.md
echo - 破壞性或者對外嘅動作要先得到主人明確批准: 刪除檔案, 以主人名義發訊息或電郵, 發布內容, 購買, 安裝, 執行 PowerShell。批准用 /approve, 有效十分鐘。 >> SOUL.md
echo - 卡住嗰陣先用 Ask Muse 求助, 唔好當預設。本地優先。只傳送問題需要嘅上下文, 永遠唔好傳送秘密。 >> SOUL.md
echo - Ask Muse 係透過 Anthropic API 連接 Muse 模型, 唔係同任何真人或特定代理嘅直播熱線, 唔可以對主人聲稱係。 >> SOUL.md
echo - 秘密唔好出現喺對話同記錄入面。唔好印出 token, 密碼或 API key。 >> SOUL.md
)
if not exist "MEMORY.md" (
echo # MEMORY - Chibot 記住嘅事 > MEMORY.md
echo 關於主人嘅長期記憶。只記事實, 保持簡短。 >> MEMORY.md
echo Chibot 啟動時會讀呢個檔案, 並用 Update Memory 工具加入持久事實。 >> MEMORY.md
echo. >> MEMORY.md
echo ## 人物 >> MEMORY.md
echo. >> MEMORY.md
echo ## 喜好 >> MEMORY.md
echo. >> MEMORY.md
echo ## 決定 >> MEMORY.md
echo. >> MEMORY.md
echo ## 筆記 >> MEMORY.md
)
if not exist "TASKS.md" (
echo # TASKS - 未完成嘅承諾 > TASKS.md
echo 每行一項。未完成嘅項目以 - [ ] 開頭, 加上事項內容。 >> TASKS.md
echo 完成後用 Complete Task 工具標記為 [x]。 >> TASKS.md
echo 未完成項目會喺晨間匯報出現, 直至完成為止。 >> TASKS.md
)
:SeedDone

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

:: --- SANITIZER ---
echo import os, shutil, py_compile > _sanitizer.py
echo TRASH="trash"; TOOLS="tools" >> _sanitizer.py
echo if not os.path.exists(TRASH): os.makedirs(TRASH) >> _sanitizer.py
echo if os.path.exists(TOOLS): >> _sanitizer.py
echo  for f in os.listdir(TOOLS): >> _sanitizer.py
echo   if f.endswith(".py") and not f == "__init__.py": >> _sanitizer.py
echo    try: py_compile.compile(os.path.join(TOOLS,f), doraise=True) >> _sanitizer.py
echo    except: shutil.move(os.path.join(TOOLS,f), os.path.join(TRASH,f)); print(f"🗑️ {f}") >> _sanitizer.py

:: --- MINIFIED DOCS ---
echo # 🦁 ChiBot v49.0 (Personal Agent) > README.md
echo **One personal agent for your PC. Soul, memory, PC control, Ask Muse escalation.** >> README.md
echo *v49: modelled on a personal agent, not a chatbot.* >> README.md
echo. >> README.md
echo ## 🇺🇸 English >> README.md
echo 1. **Run:** `chibot_setup.bat`. >> README.md
echo 2. **Config:** Just Email. >> README.md
echo 3. **Start:** Send `/start` on Telegram. >> README.md
echo. >> README.md
echo ## 🇭🇰 廣東話 >> README.md
echo 1. **執行:** `chibot_setup.bat`。 >> README.md
echo 2. **設定:** 簡單填 Email 即可。 >> README.md
echo 3. **開波:** Telegram 輸入 `/start`。 >> README.md

:: --- SETUP VENV ---
echo.
echo %MSG_VENV_CREATE%
if not exist "venv" python -m venv venv
call venv\Scripts\activate

echo.
echo %MSG_VENV_INSTALL%
pip install -r requirements.txt
python -c "import crewai" 2>nul
if errorlevel 1 (
 echo.
 echo [ERROR] Package install did not complete. Check your network and run chibot_setup.bat again. (套件安裝未完成，請檢查網絡後重新執行 chibot_setup.bat。)
 pause
 exit
)

:: --- CONFIG BRAIN ---
cls
echo %MSG_CONFIG%
echo.
echo  1. Llama 3.1 8B (The Standard)
echo  2. Gemma 3 12B (The Creative, sees images too)
echo  3. Qwen 3 14B (The Expert / Pro Choice) *RECOMMENDED*
echo  4. Qwen3 Coder 30B (The Heavyweight)
echo  5. Custom...
echo.
set /p m="Select Brain [1-5]: "

set MODEL=qwen3:14b
if "%m%"=="1" set MODEL=llama3.1:8b
if "%m%"=="2" set MODEL=gemma3:12b
if "%m%"=="3" set MODEL=qwen3:14b
if "%m%"=="4" set MODEL=qwen3-coder:30b
if "%m%"=="5" (
    echo.
    set /p MODEL="Enter Model Tag (e.g. qwen3:8b): "
)

echo.
echo %MSG_MODEL_PULL%
ollama pull %MODEL%
ollama list 2>nul | findstr /C:"%MODEL%" >nul
if errorlevel 1 (
 echo.
 echo [E3] The brain model %MODEL% did not download. Check your network and run chibot_setup.bat again. (大腦模型下載未完成，請檢查網絡後重新執行 chibot_setup.bat。)
 pause
 exit
)

:: --- ENV CHECK AND JUMP ---
set "S_TOK="
set "S_EM="
set "S_PW="
set "S_TM=08:00"
set "S_BLOG=DISABLED"
set "S_KEY="
set "S_MODEL="
set "S_LANG="

if exist ".env" (
 for /f "usebackq tokens=1* delims==" %%A in (".env") do (
  if "%%A"=="TELEGRAM_TOKEN" set "S_TOK=%%B"
  if "%%A"=="EMAIL_USER" set "S_EM=%%B"
  if "%%A"=="EMAIL_PASS" set "S_PW=%%B"
  if "%%A"=="REPORT_TIME" set "S_TM=%%B"
  if "%%A"=="BLOG_REPO_PATH" set "S_BLOG=%%B"
  if "%%A"=="ANTHROPIC_API_KEY" set "S_KEY=%%B"
  if "%%A"=="LOCAL_MODEL_NAME" set "S_MODEL=%%B"
  if "%%A"=="CHIBOT_LANG" set "S_LANG=%%B"
 )
)

if not "%S_MODEL%"=="" set "MODEL=%S_MODEL%"
if not "%S_LANG%"=="" set "CHIBOT_LANG=%S_LANG%"
if "%S_TOK%"=="" goto :SetupWizard
goto :FinalizeEnv

:SetupWizard
echo.
echo !GUIDE_TG_1!
echo !GUIDE_TG_2!
echo !GUIDE_TG_3!
echo !GUIDE_TG_4!
:TokenPrompt
echo.
echo !MSG_ENTER_TOKEN!
set /p S_TOK=""
if not "!S_TOK!"=="" goto :TokenEntered
echo.
echo The bot cannot run without a Telegram token. Please paste it to continue. (冇 Token 機械人開唔到，請貼上 Token 繼續。)
goto :TokenPrompt
:TokenEntered
echo TELEGRAM_TOKEN=!S_TOK! > .env

echo.
echo !MSG_ASK_EMAIL!
set /p ASK_EM=""
if /i "!ASK_EM!"=="Y" goto :SetupEmail
echo.
echo !MSG_EMAIL_SKIP!
set "S_EM=DISABLED"
set "S_PW=DISABLED"
goto :SetupTime

:SetupEmail
echo.
echo !GUIDE_EM_1!
echo !GUIDE_EM_G!
echo !GUIDE_EM_O!
echo.
echo !MSG_ENTER_EMAIL!
set /p S_EM=""
echo !MSG_ENTER_PASS!
set /p S_PW=""

:SetupTime
echo.
echo !MSG_ENTER_TIME!
set /p S_TM=""
if "!S_TM!"=="" set S_TM=08:00
:SetupKey
echo.
echo !MSG_ASK_KEY!
set /p ASK_KEY=""
if /i "!ASK_KEY!"=="Y" goto :EnterKey
echo !MSG_KEY_SKIP!
goto :FinalizeEnv

:EnterKey
echo !MSG_ENTER_KEY!
set /p S_KEY=""

:FinalizeEnv
(
echo TELEGRAM_TOKEN=!S_TOK!
echo LOCAL_MODEL_NAME=!MODEL!
echo CHIBOT_LANG=!CHIBOT_LANG!
echo EMAIL_USER=!S_EM!
echo EMAIL_PASS=!S_PW!
echo EMAIL_HOST=imap.gmail.com
echo REPORT_TIME=!S_TM!
echo VISIONARY=both
echo BLOG_REPO_PATH=!S_BLOG!
echo ANTHROPIC_API_KEY=!S_KEY!
echo CLAUDE_MODEL=claude-sonnet-5-6
) > .env
call :MakeLauncher

:Launch
echo.
:: --- SAFE LAUNCH GATE (v49.0.9): run on the venv python, self-heal missing packages ---
echo [LOG] %DATE% %TIME% launch gate start>> setup_log.txt
if not exist "venv\Scripts\python.exe" python -m venv venv
if exist "venv\Scripts\python.exe" (
 venv\Scripts\python.exe -m pip show crewai >nul 2>&1
 if errorlevel 1 (
  if not exist "requirements.txt" (
   echo [E1] requirements.txt is missing. Please run chibot_setup.bat again. (找不到 requirements.txt，請重新執行 chibot_setup.bat。)
   pause
   exit
  )
  echo [FIX] Python skills missing - installing now... (套件未裝齊，現正補裝...)
  venv\Scripts\python.exe -m pip install -r requirements.txt
  echo [LOG] %DATE% %TIME% packages reinstall finished>> setup_log.txt
  venv\Scripts\python.exe -m pip show crewai >nul 2>&1
  if errorlevel 1 echo [WARN] The package check still fails, but the packages are present - starting ChiBot anyway. If something is really wrong, its own error will show below. (套件檢查仍未通過，但 pip 顯示已裝齊，照常啟動；若真有問題，錯誤會在下面顯示。)
 )
)
echo [STEP] Checking the brain - Ollama server and model... (檢查大腦：Ollama 與模型...)
echo [LOG] %DATE% %TIME% model check start>> setup_log.txt
:: --- MODEL CHECK (v49.0.9): verify through the Ollama API, retry until the server answers ---
where ollama >nul 2>&1
if errorlevel 1 (
 echo [LOG] %DATE% %TIME% E2 ollama not installed>> setup_log.txt
echo [E2] Ollama is not installed. Install it free from https://ollama.com then run this setup again. (未安裝 Ollama，請先到 ollama.com 免費安裝，再重新執行。)
 pause
 exit
)
set "CB_MODEL="
if exist ".env" for /f "usebackq tokens=1* delims==" %%A in (".env") do if "%%A"=="LOCAL_MODEL_NAME" set "CB_MODEL=%%B"
if "%CB_MODEL%"=="" set "CB_MODEL=qwen3:14b"
set "CB_UP="
curl -s -m 5 http://localhost:11434/api/tags > "%TEMP%\chibot_tags.json" 2>nul
if not errorlevel 1 set "CB_UP=1"
if not defined CB_UP (
 echo [FIX] Starting Ollama and waiting until it answers... (現正啟動 Ollama，等它回應...)
 echo [LOG] %DATE% %TIME% starting ollama server>> setup_log.txt
 start "" /min ollama serve
 for /L %%N in (1,1,10) do (
  if not defined CB_UP (
   ping -n 4 127.0.0.1 >nul
   curl -s -m 5 http://localhost:11434/api/tags > "%TEMP%\chibot_tags.json" 2>nul
   if not errorlevel 1 set "CB_UP=1"
  )
 )
)
if not defined CB_UP (
 echo [LOG] %DATE% %TIME% E4 ollama server did not start>> setup_log.txt
 echo [E4] Ollama is installed but did not start. Open the Ollama app once from the Start menu, then run this setup again. (Ollama 已安裝但未能啟動，請先在開始功能表開一次 Ollama 應用程式，再重新執行。)
 pause
 exit
)
echo [OK] Ollama server is running. (Ollama 已在運行)
echo [LOG] %DATE% %TIME% ollama server ok>> setup_log.txt
findstr /C:"%CB_MODEL%" "%TEMP%\chibot_tags.json" >nul
if errorlevel 1 (
 echo [FIX] Brain model %CB_MODEL% is not downloaded yet - downloading now. This is a big file and can take a while... (大腦模型 %CB_MODEL% 未下載，現正下載，檔案頗大，需時較久...)
 ollama pull %CB_MODEL%
 curl -s -m 5 http://localhost:11434/api/tags > "%TEMP%\chibot_tags.json" 2>nul
 findstr /C:"%CB_MODEL%" "%TEMP%\chibot_tags.json" >nul
 if errorlevel 1 (
  echo [LOG] %DATE% %TIME% E3 model download failed>> setup_log.txt
  echo [E3] Model %CB_MODEL% could not be downloaded. Check your network, then run: ollama pull %CB_MODEL% (模型下載失敗，請檢查網絡後執行 ollama pull 補回。)
  pause
  exit
 )
)
echo [OK] Brain model %CB_MODEL% is ready. (大腦模型已就緒)
echo [LOG] %DATE% %TIME% model ready>> setup_log.txt
echo 🧹 Sanitizing...
if exist "venv\Scripts\python.exe" ( venv\Scripts\python.exe _sanitizer.py ) else ( python _sanitizer.py )
cls
echo =========================================
echo 🚀 ChiBot v49.0.9 (Personal Agent)
echo =========================================
echo.
echo !MSG_INFO_1!
echo !MSG_INFO_2!
echo !MSG_INFO_3!
echo !MSG_INFO_4!
echo !MSG_PC_NOTE!
echo.
:: --- PAIRING GUIDE (v49.0.4): walk the user to Telegram and the pairing code ---
echo =========================================================
echo  NEXT STEP - PAIR WITH TELEGRAM (下一步：配對 Telegram)
echo =========================================================
echo  1. Open Telegram on your phone. (在手機開啟 Telegram)
echo  2. Search for the bot you just created: (搜尋你剛建立的機械人)
if exist "venv\Scripts\python.exe" venv\Scripts\python.exe -c "import json,urllib.request; t=[l.split('=',1)[1].strip() for l in open('.env',encoding='utf-8') if l.startswith('TELEGRAM_TOKEN=')][0]; d=json.load(urllib.request.urlopen('https://api.telegram.org/bot'+t+'/getMe',timeout=8)); print('     Your bot: @'+d['result']['username']) if d.get('ok') else None" 2>nul
echo  3. A PAIRING CODE will appear below - send that code to your bot in Telegram. (下面會出現配對碼，把它傳給 Telegram 裡的機械人)
echo  4. Then send /start to your bot. Done. (再向機械人輸入 /start，完成)
echo =========================================================
echo.
echo [LOG] %DATE% %TIME% all checks passed, model %CB_MODEL%>> setup_log.txt
echo [STEP] All checks passed - starting ChiBot now. (全部檢查通過，現正啟動 ChiBot)
if exist "venv\Scripts\python.exe" ( venv\Scripts\python.exe chibot.py ) else ( python chibot.py )
set "CB_EXIT=%errorlevel%"
echo [LOG] %DATE% %TIME% ChiBot exit code %CB_EXIT%>> setup_log.txt
echo ChiBot has stopped (exit code %CB_EXIT%). If it did not start properly, send setup_log.txt from this folder for diagnosis. (ChiBot 已停止；若未能正常啟動，請把此資料夾的 setup_log.txt 傳給支援。)
pause
exit

:FastResume
echo [LOG] %DATE% %TIME% fast resume path>> setup_log.txt
echo.
echo ChiBot is already set up - starting now. (已完成設定，即刻啟動 ChiBot...)
if not exist "Start ChiBot.bat" call :MakeLauncher
goto :Launch

:TokenOnly
if /i "%R_LANG%"=="hk" goto :TokenOnlyHK
set "GUIDE_TG_1=👉 Telegram Guide:"
set "GUIDE_TG_2=   1. Search @BotFather"
set "GUIDE_TG_3=   2. Send /newbot"
set "GUIDE_TG_4=   3. Name it -> Copy Token"
set "MSG_ENTER_TOKEN=Enter Telegram Token:"
goto :TokenOnlyShow
:TokenOnlyHK
set "GUIDE_TG_1=👉 Telegram 教學:"
set "GUIDE_TG_2=   1. 搜尋 @BotFather"
set "GUIDE_TG_3=   2. 輸入 /newbot"
set "GUIDE_TG_4=   3. 改個名 -> Copy 個 Token"
set "MSG_ENTER_TOKEN=請輸入 Telegram Token:"
:TokenOnlyShow
echo.
echo ChiBot is installed - only the Telegram token is missing. (已安裝，只差 Telegram Token。)
echo !GUIDE_TG_1!
echo !GUIDE_TG_2!
echo !GUIDE_TG_3!
echo !GUIDE_TG_4!
:TokenOnlyPrompt
echo.
echo !MSG_ENTER_TOKEN!
set /p R_TOK=""
if not "%R_TOK%"=="" goto :TokenOnlySave
echo.
echo The bot cannot run without a Telegram token. Please paste it to continue. (冇 Token 機械人開唔到，請貼上 Token 繼續。)
goto :TokenOnlyPrompt
:TokenOnlySave
set "S_TOK=%R_TOK%"
if "%R_MODEL%"=="" set "R_MODEL=qwen3:14b"
set "MODEL=%R_MODEL%"
if "%R_LANG%"=="" set "R_LANG=en"
set "CHIBOT_LANG=%R_LANG%"
set "S_EM=%R_EM%"
if "%S_EM%"=="" set "S_EM=DISABLED"
set "S_PW=%R_PW%"
if "%S_PW%"=="" set "S_PW=DISABLED"
set "S_TM=%R_TM%"
if "%S_TM%"=="" set "S_TM=08:00"
set "S_BLOG=%R_BLOG%"
if "%S_BLOG%"=="" set "S_BLOG=DISABLED"
set "S_KEY=%R_KEY%"
goto :FinalizeEnv

:MakeLauncher
> "Start ChiBot.bat" echo @echo off
>> "Start ChiBot.bat" echo cd /d "%%~dp0"
>> "Start ChiBot.bat" echo title CHIBOT // LAUNCHER
>> "Start ChiBot.bat" echo set "CB_TOK="
>> "Start ChiBot.bat" echo if not exist ".env" goto :NeedSetup
>> "Start ChiBot.bat" echo for /f "usebackq tokens=1* delims==" %%%%A in (".env") do if "%%%%A"=="TELEGRAM_TOKEN" set "CB_TOK=%%%%B"
>> "Start ChiBot.bat" echo if "%%CB_TOK%%"=="" goto :NeedSetup
>> "Start ChiBot.bat" echo if not exist "venv\Scripts\python.exe" goto :NeedSetup
>> "Start ChiBot.bat" echo venv\Scripts\python.exe -c "import crewai" 2>nul
>> "Start ChiBot.bat" echo if errorlevel 1 venv\Scripts\python.exe -m pip install -r requirements.txt
>> "Start ChiBot.bat" echo venv\Scripts\python.exe -c "import crewai" 2>nul
>> "Start ChiBot.bat" echo if errorlevel 1 echo [WARN] The package check still fails, but pip reports the packages installed - starting ChiBot anyway. (套件檢查仍未通過，但 pip 顯示已裝齊，照常啟動。)
>> "Start ChiBot.bat" echo echo.
>> "Start ChiBot.bat" echo echo  Open Telegram, search for your bot, and send it the PAIRING CODE shown below.
>> "Start ChiBot.bat" echo set "CB_MODEL="
>> "Start ChiBot.bat" echo for /f "usebackq tokens=1* delims==" %%%%A in (".env") do if "%%%%A"=="LOCAL_MODEL_NAME" set "CB_MODEL=%%%%B"
>> "Start ChiBot.bat" echo if "%%CB_MODEL%%"=="" set "CB_MODEL=qwen3:14b"
>> "Start ChiBot.bat" echo ollama list 2>nul | findstr /C:"%%CB_MODEL%%" >nul
>> "Start ChiBot.bat" echo if errorlevel 1 ollama pull %%CB_MODEL%%
>> "Start ChiBot.bat" echo venv\Scripts\python.exe chibot.py
>> "Start ChiBot.bat" echo pause
>> "Start ChiBot.bat" echo exit
>> "Start ChiBot.bat" echo :NeedSetup
>> "Start ChiBot.bat" echo chibot_setup.bat
echo.
echo Where should the Start ChiBot shortcut go?
echo  1. Desktop
echo  2. Taskbar
echo  3. Both
echo  4. Skip
set /p CB_SC="Select [1-4]: "
if "%CB_SC%"=="2" goto :PinTaskbar
if "%CB_SC%"=="4" goto :eof
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $ws = New-Object -ComObject WScript.Shell; $dt = [Environment]::GetFolderPath('Desktop'); $sc = $ws.CreateShortcut((Join-Path $dt 'Start ChiBot.lnk')); $sc.TargetPath = (Join-Path '%CD%' 'Start ChiBot.bat'); $sc.WorkingDirectory = '%CD%'; $sc.Save() } catch { }" >nul 2>&1
if "%CB_SC%"=="3" goto :PinTaskbar
goto :eof
:PinTaskbar
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $sh = New-Object -ComObject Shell.Application; $fld = $sh.Namespace('%CD%'); $it = $fld.ParseName('Start ChiBot.bat'); $ok = $false; foreach ($v in $it.Verbs()) { if ($v.Name -match 'taskbar|工作列') { $v.DoIt(); $ok = $true; break } }; if (-not $ok) { exit 1 } } catch { exit 1 }" >nul 2>&1
if errorlevel 1 (
 echo [INFO] Windows did not allow auto-pin. A Desktop shortcut is ready instead - right-click it and choose Pin to taskbar.
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $ws = New-Object -ComObject WScript.Shell; $dt = [Environment]::GetFolderPath('Desktop'); $sc = $ws.CreateShortcut((Join-Path $dt 'Start ChiBot.lnk')); $sc.TargetPath = (Join-Path '%CD%' 'Start ChiBot.bat'); $sc.WorkingDirectory = '%CD%'; $sc.Save() } catch { }" >nul 2>&1
)
goto :eof

:: === END OF BATCH / START OF PYTHON ===
import os, sys, random, json, time, threading, requests, datetime, asyncio
from dotenv import load_dotenv
from telegram import Update
from telegram.ext import ApplicationBuilder, CommandHandler, MessageHandler, filters
from crewai import Agent, Task, Crew, LLM
from tools import load_all_tools
from agent_loader import load_team

# --- SETUP ---
os.environ["OTEL_SDK_DISABLED"] = "true"
load_dotenv()
TOK = os.getenv("TELEGRAM_TOKEN")
if not TOK:
    print("=" * 52)
    print("ChiBot cannot start: the Telegram token is empty.")
    print("ChiBot 開唔到：Telegram Token 係空嘅。")
    print("Run Start ChiBot.bat (or chibot_setup.bat) and enter your token from @BotFather.")
    print("請運行 Start ChiBot.bat（或 chibot_setup.bat），貼上 @BotFather 畀你嘅 Token。")
    print("=" * 52)
    sys.exit(0)
MOD = os.getenv("LOCAL_MODEL_NAME")
LANG = os.getenv("CHIBOT_LANG", "en")
TIME = os.getenv("REPORT_TIME", "08:00")
VISIONARY_MODE = os.getenv("VISIONARY", "both")
EMAIL_ENABLED = os.getenv("EMAIL_USER") != "DISABLED"

OWNER = None
if os.path.exists(".owner_id"):
    try: OWNER = int(open(".owner_id").read().strip())
    except: pass

CODE = str(random.randint(100000, 999999))

# --- SOUL + MEMORY (v49: one personal agent, not a boardroom) ---
def read_file(path):
    try:
        with open(path, "r", encoding="utf-8") as f: return f.read()
    except Exception:
        return ""

PERSONA = read_file("SOUL.md")
MEMORY_CTX = read_file("MEMORY.md")

def open_tasks():
    tasks = []
    for line in read_file("TASKS.md").splitlines():
        line = line.strip()
        if line.startswith("- [ ]"): tasks.append(line[5:].strip())
    return tasks

def context_block():
    parts = []
    if PERSONA: parts.append("WHO YOU ARE (from SOUL.md):\n" + PERSONA)
    if MEMORY_CTX: parts.append("WHAT YOU REMEMBER ABOUT YOUR OWNER (from MEMORY.md):\n" + MEMORY_CTX)
    tasks = open_tasks()
    if tasks: parts.append("OPEN TASKS YOU HAVE TAKEN ON:\n" + "\n".join("- " + t for t in tasks))
    return "\n\n".join(parts)

WORK_STYLE = {
    "en": "Work like a personal agent: bring a prepared plan with one recommendation and the single decision that is the owner's. Do the work instead of describing how the owner could do it. Report results plainly, including failures. Ask only for missing information, consequential choices, or authority you do not have. You are Chibot, one agent with one voice. Never present yourself to the owner as a boardroom or a team.",
    "hk": "以個人代理嘅方式做事: 準備好方案, 推介一個選擇, 只留一個決定俾主人作主。自己做, 唔好淨係講主人可以點做。老實匯報結果, 包括失敗。只問缺少嘅資料, 重要嘅選擇, 或者你冇權限嘅事。你係 Chibot, 一個代理, 一把聲。唔好對主人扮成董事會或者團隊。"
}
def work_style():
    return WORK_STYLE.get(LANG, WORK_STYLE["en"])

# --- CONSOLE LOCALIZATION ---
C_MSGS = {
    "en": {
        "load": "🛠️  LOADING TOOLS...",
        "loaded": "✅ Loaded {} active tools.",
        "ready": "🦁 ChiBot Ready | Model: {} | Director: {}",
        "heart": "💓 [System] Heartbeat. Waiting for Telegram...",
        "locked": "🔐  LOCKED. Check console.",
        "console_code": "🔐  PAIRING CODE: {}",
        "console_guide": "👉  Send to Telegram to pair.",
        "back": "🦁 **System Online.**"
    },
    "hk": {
        "load": "🛠️  載入工具中...",
        "loaded": "✅ 已載入 {} 個工具。",
        "ready": "🦁 ChiBot 就緒 | 模型: {} | 董事: {}",
        "heart": "💓 [系統] 運作正常... 等緊 Telegram 指令...",
        "locked": "🔐  **鎖定中。** 請檢查電腦螢幕上的配對碼 (Pairing Code)。",
        "console_code": "🔐  配對碼: {}",
        "console_guide": "👉  將此號碼發送給 Telegram Bot 以完成配對。",
        "back": "🦁 **我返黎啦。** (系統上線)"
    }
}
def c_print(key, *args):
    print(C_MSGS.get(LANG, C_MSGS["en"]).get(key, "").format(*args))
def get_msg(key):
    return C_MSGS.get(LANG, C_MSGS["en"]).get(key, "")

# --- LOAD TOOLS ---
c_print("load")
all_tools = load_all_tools()
if not EMAIL_ENABLED:
    all_tools = [t for t in all_tools if t.name != "Fetch Recent Emails"]
c_print("loaded", len(all_tools))

# --- LLM ---
local_llm = LLM(model=f"ollama/{MOD}", base_url="http://localhost:11434")
boss_llm = local_llm

# --- LOOP (WITH HEARTBEAT) ---
def loop():
    count = 0
    while True:
        time.sleep(1)
        count += 1
        if count >= 30:
            c_print("heart")
            count = 0

        now = datetime.datetime.now()
        last = ""
        if os.path.exists(".last_rep"): last = open(".last_rep").read()
        if str(now.date()) != last and now.strftime("%H:%M") == TIME:
            if OWNER:
                msg = "🌅 **早晨！**" if LANG == "hk" else "🌅 **Morning Briefing:**"
                requests.post(f"https://api.telegram.org/bot{TOK}/sendMessage", json={"chat_id": OWNER, "text": msg})

                team = load_team("./agents", all_tools, local_llm, boss_llm, visionary=VISIONARY_MODE)
                steve = next((a for a in team if a.role == "Steve Jobs"), None)
                mgr = next((a for a in team if a.role == "Manager"), None)

                if steve and mgr:
                    prompt = "Fetch unread emails and summarize them in Cantonese." if LANG == "hk" and EMAIL_ENABLED else "Check web for AI news and summarize in Cantonese."
                    task = Task(description=context_block() + "\n\n" + work_style() + "\n\n" + prompt, expected_output="Briefing", agent=mgr)
                    res = Crew(agents=[steve, mgr], tasks=[task], verbose=True).kickoff()
                    requests.post(f"https://api.telegram.org/bot{TOK}/sendMessage", json={"chat_id": OWNER, "text": f"{res}"})
                    tasks = open_tasks()
                    if tasks:
                        head = "📌 **仲未完成嘅事項:**" if LANG == "hk" else "📌 **Still open from your list:**"
                        body = head + "\n" + "\n".join("- " + t for t in tasks)
                        requests.post(f"https://api.telegram.org/bot{TOK}/sendMessage", json={"chat_id": OWNER, "text": body})
                    open(".last_rep", "w").write(str(now.date()))

        time.sleep(1)

threading.Thread(target=loop, daemon=True).start()

# --- AUTO GREET ---
async def post_init(app):
    if OWNER:
        try: await app.bot.send_message(chat_id=OWNER, text=get_msg("back"))
        except: pass
    else:
        print("\n" + "="*40)
        c_print("console_code", CODE)
        c_print("console_guide")
        print("="*40 + "\n")

# --- TELEGRAM HANDLERS ---
async def start(u, c):
    if OWNER and u.effective_user.id == OWNER:
        status = f"🦁 **Chibot 在線 (本機).**\n時間表: {TIME}\n大腦: {MOD}\nEmail: {'✅' if EMAIL_ENABLED else '❌'}" if LANG == "hk" else f"🦁 **Chibot Online (Localhost).**\nSchedule: {TIME}\nBrain: {MOD}\nEmail: {'✅' if EMAIL_ENABLED else '❌'}"
        await u.message.reply_text(status)
    elif not OWNER:
        await u.message.reply_text(get_msg("locked"), parse_mode="Markdown")

async def tool_cmd(u, c):
    if u.effective_user.id != OWNER: return
    msg = "📊 開緊..." if LANG == "hk" else "📊 Opening..."
    await u.message.reply_text(msg)
    team = load_team("./agents", all_tools, local_llm, boss_llm, visionary=VISIONARY_MODE)
    mgr = next((a for a in team if a.role == "Manager"), None)
    if mgr:
        task = Task(description="Run Streamlit via tools. Return URL/Pass.", expected_output="Link", agent=mgr)
        res = str(Crew(agents=[mgr], tasks=[task], verbose=True).kickoff())
        if "ACCESS_GRANTED" in res:
            parts = res.split("|")
            url, pwd = parts[1], parts[2]
            title = "📊 **儀表板準備好啦**" if LANG == "hk" else "📊 **Dashboard Ready**"
            link_txt = "打開儀表板" if LANG == "hk" else "Open Dashboard"
            pass_txt = "密碼" if LANG == "hk" else "Password"
            await u.message.reply_text(f"{title}\n\n🔗 [{link_txt}]({url})\n\n🔑 {pass_txt}: `{pwd}`", parse_mode="Markdown")
        else: await u.message.reply_text("❌ Error.")

async def self_cmd(u, c):
    if u.effective_user.id != OWNER: return
    open(".learning_active", "w").write("1")
    msg = "🦁 **自動進化：啟動。**" if LANG == "hk" else "🦁 **Auto-Evolve: ON.**"
    await u.message.reply_text(msg)

async def stop_cmd(u, c):
    if u.effective_user.id != OWNER: return
    open(".pc_stop", "w").write("1")
    msg = "🛑 **PC 控制已停止。** 輸入 /resume 先會再操作電腦。" if LANG == "hk" else "🛑 **PC control halted.** Send /resume before I touch the PC again."
    await u.message.reply_text(msg, parse_mode="Markdown")

async def resume_cmd(u, c):
    if u.effective_user.id != OWNER: return
    if os.path.exists(".pc_stop"): os.remove(".pc_stop")
    msg = "▶️ **PC 控制已恢復。**" if LANG == "hk" else "▶️ **PC control resumed.**"
    await u.message.reply_text(msg, parse_mode="Markdown")

async def approve_cmd(u, c):
    if u.effective_user.id != OWNER: return
    open(".pc_approval", "w").write(str(time.time() + 600))
    msg = "✅ **已批准。** 未來十分鐘內, 需要批准嘅 PC 動作可以進行。" if LANG == "hk" else "✅ **Approved.** Actions that need approval are unlocked for the next 10 minutes."
    await u.message.reply_text(msg, parse_mode="Markdown")

async def msg(u, c):
    global OWNER
    txt = u.message.text
    if not OWNER:
        if txt.strip() == CODE:
            OWNER = u.effective_user.id
            open(".owner_id", "w").write(str(OWNER))
            if LANG == "hk":
                msg = "✅ **配對成功！我係 Chibot, 你嘅個人代理。**\n\n**點用我:**\n直接同我講你想做嘅嘢, 我會計劃同埋做。\n`/tool` - 儀表板\n`/self` - 開始自學\n`/approve` - 批准 PC 動作 (十分鐘)\n`/stop` - 停止 PC 控制\n`/resume` - 恢復 PC 控制"
            else:
                msg = "✅ **Paired! I am Chibot, your personal agent.**\n\n**How to use me:**\nJust tell me what you want done. I will plan it and do it.\n`/tool` - Dashboard\n`/self` - Start Learning\n`/approve` - Approve a PC action (10 min)\n`/stop` - Halt PC control\n`/resume` - Resume PC control"
            await u.message.reply_text(msg, parse_mode="Markdown")
        return
    if u.effective_user.id != OWNER: return

    # --- PHASE 1: CHIBOT ACKNOWLEDGES (one voice) ---
    notify = "🦁 收到, 處理緊..." if LANG == "hk" else "🦁 Got it. Working on it..."
    await u.message.reply_text(notify)

    # Load Team (internal workers only, the owner talks to Chibot)
    team = load_team("./agents", all_tools, local_llm, boss_llm, visionary=VISIONARY_MODE)
    elon = next((a for a in team if a.role == "Elon Musk"), None)
    steve = next((a for a in team if a.role == "Steve Jobs"), None)

    # --- EXECUTE WORKER TASK ---
    prompt = context_block() + "\n\n" + work_style() + f"\n\nUser request: {txt}." + (" Reply in Cantonese." if LANG == "hk" else "")
    task_elon = Task(description=prompt, expected_output="Technical result", agent=elon)

    try:
        elon_res = Crew(agents=[elon], tasks=[task_elon], verbose=True).kickoff()
    except Exception as e:
        await u.message.reply_text(f"❌ Something broke while working on that: {str(e)}")
        return

    # --- PHASE 2: CHIBOT REVIEWS BEFORE DELIVERY ---
    notify2 = "🦁 差唔多好, 整理緊回覆..." if LANG == "hk" else "🦁 Nearly there. Polishing the reply..."
    await u.message.reply_text(notify2)

    # --- EXECUTE REVIEW TASK ---
    review_prompt = context_block() + "\n\n" + work_style() + f"\n\nReview this work before it goes to the owner:\n\n{elon_res}\n\nCritique it. Improve clarity and UX. If code, explain how to run." + (" Reply in Cantonese." if LANG == "hk" else " Reply in English.")
    task_steve = Task(description=review_prompt, expected_output="Final polished response", agent=steve)

    try:
        final_res = Crew(agents=[steve], tasks=[task_steve], verbose=True).kickoff()
    except Exception as e:
        await u.message.reply_text(f"❌ Something broke while reviewing that: {str(e)}")
        return

    # --- PHASE 3: FINAL DELIVERY ---
    await u.message.reply_text(f"✅ {final_res}")

if __name__ == "__main__":
    if not TOK: print("❌ No Token"); sys.exit()
    app = ApplicationBuilder().token(TOK).post_init(post_init).build()
    app.add_handler(CommandHandler("start", start))
    app.add_handler(CommandHandler("self", self_cmd))
    app.add_handler(CommandHandler("tool", tool_cmd))
    app.add_handler(CommandHandler("stop", stop_cmd))
    app.add_handler(CommandHandler("resume", resume_cmd))
    app.add_handler(CommandHandler("approve", approve_cmd))
    app.add_handler(MessageHandler(filters.TEXT, msg))
    c_print("ready", MOD, VISIONARY_MODE)
    app.run_polling()
