@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
color 0b
title CHIBOT // v48.8 3D ARCHITECT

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
echo  [ FIXED BLENDER OUTPUT / FORCED SAVE LOGIC / STABLE ]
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
    set MSG_EXTRACT=解壓緊個腦 (v48.8 3D修復)...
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
    goto :SystemCheck

:SetEN
    set CHIBOT_LANG=en
    set MSG_CHECK=Checking Prerequisites...
    set MSG_EXTRACT=Extracting Brain Code (v48.8 3D Fix)...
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
echo crewai > requirements.txt
echo litellm>=1.40.0 >> requirements.txt
echo fastapi >> requirements.txt
echo uvicorn >> requirements.txt
echo apscheduler >> requirements.txt
echo fastapi-sso >> requirements.txt
echo python-multipart >> requirements.txt
echo pydantic[email] >> requirements.txt
echo pydantic-settings >> requirements.txt
echo email-validator >> requirements.txt
echo python-telegram-bot >> requirements.txt
echo python-dotenv >> requirements.txt
echo duckduckgo-search>=6.0.0 >> requirements.txt
echo streamlit >> requirements.txt
echo imap-tools >> requirements.txt
echo chromadb >> requirements.txt
echo requests >> requirements.txt
echo yfinance >> requirements.txt
echo pandas >> requirements.txt
echo beautifulsoup4 >> requirements.txt
echo pyngrok >> requirements.txt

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
echo from duckduckgo_search import DDGS >> tools\web_ops.py
echo from pydantic import BaseModel, Field >> tools\web_ops.py
echo class SearchInput(BaseModel): query: str = Field(..., description="Query") >> tools\web_ops.py
echo class WebSearchTool(BaseTool): >> tools\web_ops.py
echo     name: str = "Web Search" >> tools\web_ops.py
echo     description: str = "Search internet" >> tools\web_ops.py
echo     args_schema: type[BaseModel] = SearchInput >> tools\web_ops.py
echo     def _run(self, query): >> tools\web_ops.py
echo         try: return str(DDGS().text(query, max_results=3)) >> tools\web_ops.py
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
echo         agents.append(Agent(role=data["role"], goal=data["goal"], backstory=data["backstory"], tools=assigned, llm=brain, verbose=True, memory=False)) >> agent_loader.py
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
echo tools: [Create Tool, Run Blender] >> agents\00_elon.md
echo --- >> agents\00_elon.md
echo You are Elon Musk. When writing Blender scripts, you MUST include 'bpy.ops.wm.save_as_mainfile' at the end to save the file. !LANG_INJECT! >> agents\00_elon.md

echo --- > agents\02_manager.md
echo role: Manager >> agents\02_manager.md
echo goal: Exec. !LANG_INJECT! >> agents\02_manager.md
echo llm: boss >> agents\02_manager.md
echo tools: [Web Search, Fetch Recent Emails, Run Streamlit, Make Directory, List Directory, Write Blog Post] >> agents\02_manager.md
echo --- >> agents\02_manager.md
echo You are Manager. If a 3D file is created, tell the user the full path. !LANG_INJECT! >> agents\02_manager.md

echo --- > agents\03_developer.md
echo role: Developer >> agents\03_developer.md
echo goal: Code. !LANG_INJECT! >> agents\03_developer.md
echo llm: local >> agents\03_developer.md
echo tools: [ALL] >> agents\03_developer.md
echo --- >> agents\03_developer.md
echo You are a 10x Engineer. Write working code. !LANG_INJECT! >> agents\03_developer.md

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
echo # 🦁 ChiBot v48.8 (3D Architect) > README.md
echo **Autonomous AI Boardroom** >> README.md
echo *Fixed 3D Save Logic. Manager Updated.* >> README.md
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

:: --- CONFIG BRAIN ---
cls
echo %MSG_CONFIG%
echo.
echo  1. Llama 3.1 8B (The Standard)
echo  2. Mistral NeMo 12B (The Creative)
echo  3. Qwen 2.5 Coder 14B (The Expert / Pro Choice) *RECOMMENDED*
echo  4. DeepSeek Coder V2 16B (The Heavyweight)
echo  5. Custom...
echo.
set /p m="Select Brain [1-5]: "

set MODEL=mistral-nemo
if "%m%"=="1" set MODEL=llama3.1:8b
if "%m%"=="2" set MODEL=mistral-nemo
if "%m%"=="3" set MODEL=qwen2.5-coder:14b
if "%m%"=="4" set MODEL=deepseek-coder-v2:16b
if "%m%"=="5" (
    echo.
    set /p MODEL="Enter Model Tag (e.g. gemma2:9b): "
)

echo.
echo %MSG_MODEL_PULL%
ollama pull %MODEL%

:: --- ENV CHECK AND JUMP ---
set "S_TOK="
set "S_EM="
set "S_PW="
set "S_TM=08:00"
set "S_BLOG=DISABLED"

if exist ".env" (
 for /f "usebackq tokens=1* delims==" %%A in (".env") do (
  if "%%A"=="TELEGRAM_TOKEN" set "S_TOK=%%B"
  if "%%A"=="EMAIL_USER" set "S_EM=%%B"
  if "%%A"=="EMAIL_PASS" set "S_PW=%%B"
  if "%%A"=="REPORT_TIME" set "S_TM=%%B"
  if "%%A"=="BLOG_REPO_PATH" set "S_BLOG=%%B"
 )
)

if "%S_TOK%"=="" goto :SetupWizard
goto :FinalizeEnv

:SetupWizard
echo.
echo !GUIDE_TG_1!
echo !GUIDE_TG_2!
echo !GUIDE_TG_3!
echo !GUIDE_TG_4!
echo.
echo !MSG_ENTER_TOKEN!
set /p S_TOK=""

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
) > .env

:Launch
echo.
echo 🧹 Sanitizing...
python _sanitizer.py
cls
echo =========================================
echo 🚀 ChiBot v48.8 (3D Architect)
echo =========================================
echo.
echo !MSG_INFO_1!
echo !MSG_INFO_2!
echo !MSG_INFO_3!
echo !MSG_INFO_4!
echo.
python chibot.py
pause
exit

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
                    task = Task(description=prompt, expected_output="Briefing", agent=mgr)
                    res = Crew(agents=[steve, mgr], tasks=[task], verbose=True).kickoff()
                    requests.post(f"https://api.telegram.org/bot{TOK}/sendMessage", json={"chat_id": OWNER, "text": f"{res}"})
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
        status = f"🦁 **ChiBot 在線 (本機).**\n時間表: {TIME}\n大腦: {MOD}\nEmail: {'✅' if EMAIL_ENABLED else '❌'}" if LANG == "hk" else f"🦁 **Online (Localhost).**\nSchedule: {TIME}\nBrain: {MOD}\nEmail: {'✅' if EMAIL_ENABLED else '❌'}"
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
    open(".learning_active", "w").write("1")
    msg = "🦁 **自動進化：啟動。**" if LANG == "hk" else "🦁 **Auto-Evolve: ON.**"
    await u.message.reply_text(msg)

async def msg(u, c):
    global OWNER
    txt = u.message.text
    if not OWNER:
        if txt.strip() == CODE:
            OWNER = u.effective_user.id
            open(".owner_id", "w").write(str(OWNER))
            if LANG == "hk":
                msg = "✅ **配對成功！**\n\n**點玩:**\n`/self` - 開始自學\n`/tool` - 儀表板\n`/task [想法]` - 造工具"
            else:
                msg = "✅ **Paired!**\n\n**Instructions:**\n`/self` - Start Learning\n`/tool` - Dashboard\n`/task [job]` - Build Tool"
            await u.message.reply_text(msg, parse_mode="Markdown")
        return
    if u.effective_user.id != OWNER: return
    
    # --- PHASE 1: NOTIFY USER (ELON) ---
    notify = "🦁 收到。Elon Musk 正在處理..." if LANG == "hk" else "🦁 Copy. Elon Musk is working..."
    await u.message.reply_text(notify)
    
    # Load Team
    team = load_team("./agents", all_tools, local_llm, boss_llm, visionary=VISIONARY_MODE)
    elon = next((a for a in team if a.role == "Elon Musk"), None)
    steve = next((a for a in team if a.role == "Steve Jobs"), None)
    
    # --- EXECUTE ELON TASK ---
    prompt = f"User request: {txt}." + (" Reply in Cantonese." if LANG == "hk" else "")
    task_elon = Task(description=prompt, expected_output="Technical result", agent=elon)
    
    try:
        elon_res = Crew(agents=[elon], tasks=[task_elon], verbose=True).kickoff()
    except Exception as e:
        await u.message.reply_text(f"❌ Elon Crashed: {str(e)}")
        return

    # --- PHASE 2: NOTIFY USER (STEVE) ---
    notify2 = "🍎 Elon 完成。Steve Jobs 正在審查..." if LANG == "hk" else "🍎 Elon done. Steve Jobs reviewing..."
    await u.message.reply_text(notify2)

    # --- EXECUTE STEVE TASK ---
    review_prompt = f"Review this output from Elon:\n\n{elon_res}\n\nCritique it. Improve UX. If code, explain how to run. Reply in Cantonese."
    task_steve = Task(description=review_prompt, expected_output="Final polished response", agent=steve)
    
    try:
        final_res = Crew(agents=[steve], tasks=[task_steve], verbose=True).kickoff()
    except Exception as e:
        await u.message.reply_text(f"❌ Steve Crashed: {str(e)}")
        return

    # --- PHASE 3: FINAL DELIVERY ---
    await u.message.reply_text(f"✅ {final_res}")

if __name__ == "__main__":
    if not TOK: print("❌ No Token"); sys.exit()
    app = ApplicationBuilder().token(TOK).post_init(post_init).build()
    app.add_handler(CommandHandler("start", start))
    app.add_handler(CommandHandler("self", self_cmd))
    app.add_handler(CommandHandler("tool", tool_cmd))
    app.add_handler(MessageHandler(filters.TEXT, msg))
    c_print("ready", MOD, VISIONARY_MODE)
    app.run_polling()