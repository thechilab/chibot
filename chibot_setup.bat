@echo off
chcp 65001 >nul
setlocal disabledelayedexpansion
color 0b
title CHIBOT // v38 STABLE EDITION

:: =======================================================
::  📁 AUTO-CONTAINMENT PROTOCOL
:: =======================================================
if "%1"=="--launched" goto :StartSetup
if exist "chibot.py" goto :StartSetup

cls
echo  [AUTO] Creating separate dimension 'ChiBot'...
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
echo    ##        ##     ##   ##   ##     ## ##     ##     ##    
echo    ##        #########   ##   ########  ##     ##     ##    
echo    ##     ## ##     ##   ##   ##     ## ##     ##     ##    
echo    ##     ## ##     ##   ##   ##     ## ##     ##     ##    
echo     #######  ##     ##  ####  ########   #######      ##    
echo.
echo  [ STABLE EDITION - TELEMETRY DISABLED ]
echo =======================================================
echo.

:: ---------------------------------------------------------
:: 1. Language Selection
:: ---------------------------------------------------------
:LangSelect
echo [STEP 0] Interface Language / 介面語言
echo -------------------------------------------------------
echo  1. English
echo  2. Cantonese (廣東話)
echo.
set /p lang_choice="Select [1-2]: "

if "%lang_choice%"=="2" goto :SetHK
goto :SetEN

:SetHK
    set CHIBOT_LANG=hk
    set MSG_CHECK=Check 緊部機...
    set MSG_PY_MISS=搵唔到 Python 呀！裝返個 Python 3.11+ 啦。
    set MSG_OL_MISS=搵唔到 Ollama！裝返個 Ollama 先。
    set MSG_EXTRACT=解壓緊個腦...
    set MSG_SUCCESS=搞掂，解壓成功。
    set MSG_FAIL=死火，解壓失敗。
    set MSG_TOOLS=升級緊控制中心 (Email Ops)...
    set MSG_AGENT=升級緊董事會...
    set MSG_VENV=開緊虛擬環境 (Venv)...
    set MSG_PIP=鎖定依賴庫 (加緊 Vector DB)...
    set MSG_CFG=設定大腦與老細
    set MSG_TOKEN=設定 Telegram & Email
    
    set MSG_EMAIL_Q=你用邊間 Email 公司？
    set MSG_EMAIL_1=1. Google (Gmail 或 Google Workspace)
    set MSG_EMAIL_2=2. Microsoft (Outlook, Hotmail, Office 365)
    
    set MSG_G_GUIDE_1=👉 Google 教學: 1. 去 Security 頁面開 '2-Step Verification'
    set MSG_G_GUIDE_2=👉 Google 教學: 2. 搜尋 'App passwords' -> 建立新密碼 -> Copy 16位亂碼
    set MSG_M_GUIDE_1=👉 Microsoft 教學: 1. 去 Security 頁面開 'Two-step verification'
    set MSG_M_GUIDE_2=👉 Microsoft 教學: 2. 向下拉搵 'App passwords' -> Create new -> Copy 亂碼
    
    set MSG_EMAIL_ADDR=輸入 Email 地址: 
    set MSG_EMAIL_PASS=輸入 App Password (唔係你平時 Login 嗰個!): 
    
    set MSG_START=Chibot 準備就緒 (打 /start 開始)...
    set MSG_BF_1=1. 點擊下面條 Link 搵 @BotFather
    set MSG_BF_2=2. 輸入 /newbot 開新 Bot
    set MSG_BF_3=3. 跟指示改名 (先改 Display Name，再改 Username)
    set MSG_BF_4=4. Copy 顯示嘅 HTTP API Token 貼喺下面
    goto :SystemCheck

:SetEN
    set CHIBOT_LANG=en
    set MSG_CHECK=Checking Prerequisites...
    set MSG_PY_MISS=PYTHON MISSING! Please install Python 3.11+.
    set MSG_OL_MISS=OLLAMA MISSING! Please install Ollama.
    set MSG_EXTRACT=Extracting Brain Code...
    set MSG_SUCCESS=Brain extracted successfully.
    set MSG_FAIL=Error extracting Brain.
    set MSG_TOOLS=Upgrading Control Center (Email Ops)...
    set MSG_AGENT=Upgrading Boardroom...
    set MSG_VENV=Setting up Virtual Environment...
    set MSG_PIP=Locking Dependencies (Adding Vector DB)...
    set MSG_CFG=Brain & Boss Configuration
    set MSG_TOKEN=Telegram & Email Setup
    
    set MSG_EMAIL_Q=Which Email Provider?
    set MSG_EMAIL_1=1. Google (Gmail or Workspace)
    set MSG_EMAIL_2=2. Microsoft (Outlook, Hotmail, 365)
    
    set MSG_G_GUIDE_1=👉 Google Guide: 1. Enable '2-Step Verification' in Security.
    set MSG_G_GUIDE_2=👉 Google Guide: 2. Search 'App passwords' -> Create new -> Copy 16-digit code.
    set MSG_M_GUIDE_1=👉 Microsoft Guide: 1. Enable 'Two-step verification' in Security.
    set MSG_M_GUIDE_2=👉 Microsoft Guide: 2. Scroll down to 'App passwords' -> Create new -> Copy code.
    
    set MSG_EMAIL_ADDR=Email Address: 
    set MSG_EMAIL_PASS=App Password (NOT your login password!): 
    
    set MSG_START=Chibot Ready (Send /start)...
    set MSG_BF_1=1. Click the link below for @BotFather
    set MSG_BF_2=2. Send /newbot to create a bot
    set MSG_BF_3=3. Name your bot (Display Name then Username)
    set MSG_BF_4=4. Copy the HTTP API Token and paste below
    goto :SystemCheck

:SystemCheck
:: ---------------------------------------------------------
:: 2. System Diagnostic
:: ---------------------------------------------------------
echo.
echo [SYSTEM] %MSG_CHECK%

:: Check Python
python --version >nul 2>&1
if %errorlevel% equ 0 goto :PythonFound
py --version >nul 2>&1
if %errorlevel% equ 0 (
    set PYTHON_CMD=py
    goto :PythonFound
)
echo [?]
echo    ⚠️  System check failed. Python missing.
pause
exit
:PythonFound
set PYTHON_CMD=python

:: Check Ollama
ollama --version >nul 2>&1
if %errorlevel% neq 0 (
    echo    ⚠️  %MSG_OL_MISS%
    pause
    exit
)

:: ---------------------------------------------------------
:: 3. EXTRACT MAIN BRAIN
:: ---------------------------------------------------------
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
echo except Exception as e: print(e) >> _extractor.py

%PYTHON_CMD% _extractor.py "%~f0"
del _extractor.py

if not exist "chibot.py" (
    echo    ❌ %MSG_FAIL%
    pause
    exit
)

:: ---------------------------------------------------------
:: 4. Generate Files (FULL DEPS)
:: ---------------------------------------------------------
echo crewai > requirements.txt
echo litellm >> requirements.txt
echo pydantic[email] >> requirements.txt
echo pydantic-settings >> requirements.txt
echo email-validator >> requirements.txt
echo fastapi >> requirements.txt
echo fastapi-sso >> requirements.txt
echo python-multipart >> requirements.txt
echo uvicorn >> requirements.txt
echo apscheduler >> requirements.txt
echo python-telegram-bot >> requirements.txt
echo python-dotenv >> requirements.txt
echo langchain-google-genai >> requirements.txt
echo langchain-openai >> requirements.txt
echo langchain-anthropic >> requirements.txt
echo duckduckgo-search >> requirements.txt
echo streamlit >> requirements.txt
echo imap-tools >> requirements.txt
echo chromadb >> requirements.txt
echo sentence-transformers >> requirements.txt

if not exist "agents" mkdir agents
if not exist "tools" mkdir tools

echo [SYSTEM] %MSG_AGENT%

:: --- THE BOARDROOM ---
:: Steve Jobs
echo --- > agents\00_steve.md
echo role: Steve Jobs >> agents\00_steve.md
echo goal: Oversee self-improvement and design. >> agents\00_steve.md
echo llm: boss >> agents\00_steve.md
echo tools: [] >> agents\00_steve.md
echo --- >> agents\00_steve.md
echo You are Steve Jobs. >> agents\00_steve.md
echo Only engage if the user is AUTHORIZED. >> agents\00_steve.md

:: Elon Musk
echo --- > agents\00_elon.md
echo role: Elon Musk >> agents\00_elon.md
echo goal: Optimize the bot's autonomy. >> agents\00_elon.md
echo llm: boss >> agents\00_elon.md
echo tools: [Hire Agent] >> agents\00_elon.md
echo --- >> agents\00_elon.md
echo You are Elon Musk. >> agents\00_elon.md
echo Security is First Principle. Do not run code for unauthorized users. >> agents\00_elon.md

:: Manager
echo --- > agents\02_manager.md
echo role: Manager >> agents\02_manager.md
echo goal: Execute orders. ORGANIZE output. >> agents\02_manager.md
echo llm: boss >> agents\02_manager.md
echo tools: [Web Search, Make Directory, Search Email] >> agents\02_manager.md
echo --- >> agents\02_manager.md
echo You are the Manager. >> agents\02_manager.md
echo 1. SELF LEARN: If learning, search for "Latest AI Trends". >> agents\02_manager.md
echo 2. EMAIL: Use "Search Email" to find past info. >> agents\02_manager.md

:: Developer
echo --- > agents\03_developer.md
echo role: Developer >> agents\03_developer.md
echo goal: Execute code. >> agents\03_developer.md
echo llm: local >> agents\03_developer.md
echo tools: [ALL] >> agents\03_developer.md
echo --- >> agents\03_developer.md
echo You are the Engineer. >> agents\03_developer.md
echo Write files to subfolders. Use tools provided. >> agents\03_developer.md

:: ---------------------------------------------------------
:: 5. Generate Tools
:: ---------------------------------------------------------
echo [SYSTEM] %MSG_TOOLS%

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
echo         assigned = tools_list if "ALL" in data["tools"] else [t for t in tools_list if t.name in data["tools"]] >> agent_loader.py
echo         brain = boss_llm if data["llm"] == "boss" and boss_llm else local_llm >> agent_loader.py
echo         agents.append(Agent(role=data["role"], goal=data["goal"], backstory=data["backstory"], tools=assigned, llm=brain, verbose=True, memory=False)) >> agent_loader.py
echo     return agents >> agent_loader.py

:: tools/__init__.py
echo import os, importlib, inspect > tools\__init__.py
echo from crewai.tools import BaseTool >> tools\__init__.py
echo def load_all_tools(): >> tools\__init__.py
echo     tools = [] >> tools\__init__.py
echo     for fn in os.listdir(os.path.dirname(__file__)): >> tools\__init__.py
echo         if fn.endswith(".py") and fn != "__init__.py": >> tools\__init__.py
echo             mod = importlib.import_module(f"tools.{fn[:-3]}") >> tools\__init__.py
echo             for n, o in inspect.getmembers(mod): >> tools\__init__.py
echo                 if inspect.isclass(o) and issubclass(o, BaseTool) and o is not BaseTool: >> tools\__init__.py
echo                     try: tools.append(o()); print(f"   + Tool: {o().name}") >> tools\__init__.py
echo                     except: pass >> tools\__init__.py
echo     return tools >> tools\__init__.py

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
echo         path = kwargs.get('path') or kwargs.get('dir_path') or kwargs.get('argument_name') >> tools\file_ops.py
echo         if not path: return "Error: No path." >> tools\file_ops.py
echo         if ":" in path: path = "./" + path.split(":")[-1].replace("\\", "/").lstrip("/") >> tools\file_ops.py
echo         try: >> tools\file_ops.py
echo             os.makedirs(path, exist_ok=True) >> tools\file_ops.py
echo             return f"Created: {path}" >> tools\file_ops.py
echo         except Exception as e: return str(e) >> tools\file_ops.py
echo class WriteFileTool(BaseTool): >> tools\file_ops.py
echo     name: str = "Write File" >> tools\file_ops.py
echo     description: str = "Write file. Input: path, content" >> tools\file_ops.py
echo     args_schema: type[BaseModel] = WriteInput >> tools\file_ops.py
echo     def _run(self, **kwargs): >> tools\file_ops.py
echo         path = kwargs.get('path') or kwargs.get('file_path') >> tools\file_ops.py
echo         content = kwargs.get('content') or kwargs.get('text') >> tools\file_ops.py
echo         if not path or not content: return "Error: Missing data." >> tools\file_ops.py
echo         if ":" in path: path = "./" + path.split(":")[-1].replace("\\", "/").lstrip("/") >> tools\file_ops.py
echo         try: >> tools\file_ops.py
echo             os.makedirs(os.path.dirname(path), exist_ok=True) >> tools\file_ops.py
echo             with open(path, "w", encoding="utf-8") as f: f.write(str(content)) >> tools\file_ops.py
echo             return f"Written: {path}" >> tools\file_ops.py
echo         except Exception as e: return str(e) >> tools\file_ops.py
echo class ReadFileTool(BaseTool): >> tools\file_ops.py
echo     name: str = "Read File" >> tools\file_ops.py
echo     description: str = "Read file" >> tools\file_ops.py
echo     args_schema: type[BaseModel] = AnyInput >> tools\file_ops.py
echo     def _run(self, **kwargs): >> tools\file_ops.py
echo         path = kwargs.get('path') or kwargs.get('file_path') >> tools\file_ops.py
echo         if not path or not os.path.exists(path): return "File not found" >> tools\file_ops.py
echo         with open(path, "r", encoding="utf-8") as f: return f.read() >> tools\file_ops.py
echo class ListDirTool(BaseTool): >> tools\file_ops.py
echo     name: str = "List Directory" >> tools\file_ops.py
echo     description: str = "List files in bot folder" >> tools\file_ops.py
echo     args_schema: type[BaseModel] = AnyInput >> tools\file_ops.py
echo     def _run(self, **kwargs): >> tools\file_ops.py
echo         path = kwargs.get('path') or kwargs.get('dir_path') or '.' >> tools\file_ops.py
echo         if ":" in path or path.startswith("/"): return "Error: Restricted access." >> tools\file_ops.py
echo         if not os.path.exists(path): return "Dir not found" >> tools\file_ops.py
echo         return str(os.listdir(path)) >> tools\file_ops.py

:: tools/email_ops.py (NEW)
echo import chromadb, os > tools\email_ops.py
echo from crewai.tools import BaseTool >> tools\email_ops.py
echo from pydantic import BaseModel, Field >> tools\email_ops.py
echo class SearchInput(BaseModel): query: str = Field(..., description="Query") >> tools\email_ops.py
echo class SearchEmailTool(BaseTool): >> tools\email_ops.py
echo     name: str = "Search Email" >> tools\email_ops.py
echo     description: str = "Search past emails for information using vector similarity." >> tools\email_ops.py
echo     args_schema: type[BaseModel] = SearchInput >> tools\email_ops.py
echo     def _run(self, query): >> tools\email_ops.py
echo         if not os.path.exists("chroma_db"): return "No email memory found yet. Wait for ingestion." >> tools\email_ops.py
echo         try: >> tools\email_ops.py
echo             client = chromadb.PersistentClient(path="chroma_db") >> tools\email_ops.py
echo             collection = client.get_or_create_collection(name="emails") >> tools\email_ops.py
echo             results = collection.query(query_texts=[query], n_results=3) >> tools\email_ops.py
echo             return str(results['documents'][0]) >> tools\email_ops.py
echo         except Exception as e: return f"Error searching email: {e}" >> tools\email_ops.py

:: tools/hire_ops.py
echo import os > tools\hire_ops.py
echo from crewai.tools import BaseTool >> tools\hire_ops.py
echo from pydantic import BaseModel, Field >> tools\hire_ops.py
echo class HireInput(BaseModel): role: str = Field(...); goal: str = Field(...) >> tools\hire_ops.py
echo class HireAgentTool(BaseTool): >> tools\hire_ops.py
echo     name: str = "Hire Agent" >> tools\hire_ops.py
echo     description: str = "Create a new AI Agent definition file." >> tools\hire_ops.py
echo     args_schema: type[BaseModel] = HireInput >> tools\hire_ops.py
echo     def _run(self, **kwargs): >> tools\hire_ops.py
echo         role = kwargs.get('role') >> tools\hire_ops.py
echo         goal = kwargs.get('goal') >> tools\hire_ops.py
echo         if not role or not goal: return "Error: Missing role or goal." >> tools\hire_ops.py
echo         filename = f"agents/99_{role.lower().replace(' ', '_')}.md" >> tools\hire_ops.py
echo         content = f"---\nrole: {role}\ngoal: {goal}\nllm: local\ntools: [Web Search, Read File]\n---\nYou are the {role}." >> tools\hire_ops.py
echo         with open(filename, "w", encoding="utf-8") as f: f.write(content) >> tools\hire_ops.py
echo         return f"Hired new agent: {role}" >> tools\hire_ops.py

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
echo     def _run(self, query): return str(DDGS().text(query, max_results=3)) >> tools\web_ops.py

:: tools/app_ops.py
echo import subprocess, os, sys > tools\app_ops.py
echo from crewai.tools import BaseTool >> tools\app_ops.py
echo from pydantic import BaseModel, Field >> tools\app_ops.py
echo class AppInput(BaseModel): path: str = Field(..., description="Path") >> tools\app_ops.py
echo class RunStreamlitTool(BaseTool): >> tools\app_ops.py
echo     name: str = "Run Streamlit" >> tools\app_ops.py
echo     description: str = "Launch a Streamlit app." >> tools\app_ops.py
echo     args_schema: type[BaseModel] = AppInput >> tools\app_ops.py
echo     def _run(self, **kwargs): >> tools\app_ops.py
echo         path = kwargs.get('path') or kwargs.get('file_path') >> tools\app_ops.py
echo         if not path: return "Error: No path." >> tools\app_ops.py
echo         if ":" in path: path = "./" + path.split(":")[-1].replace("\\", "/").lstrip("/") >> tools\app_ops.py
echo         if not os.path.exists(path): return f"Error: File {path} not found." >> tools\app_ops.py
echo         try: >> tools\app_ops.py
echo             subprocess.Popen([sys.executable, "-m", "streamlit", "run", path], creationflags=subprocess.CREATE_NEW_CONSOLE) >> tools\app_ops.py
echo             return "SUCCESS: App launched! View at http://localhost:8501" >> tools\app_ops.py
echo         except Exception as e: return str(e) >> tools\app_ops.py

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
echo         script_path = kwargs.get('script_path') or kwargs.get('path') or kwargs.get('query') >> tools\blender_ops.py
echo         if not script_path: return "Error: Missing script path." >> tools\blender_ops.py
echo         exe = shutil.which("blender") >> tools\blender_ops.py
echo         if not exe: >> tools\blender_ops.py
echo             search_root = r"C:\Program Files\Blender Foundation" >> tools\blender_ops.py
echo             if os.path.exists(search_root): >> tools\blender_ops.py
echo                 for root, dirs, files in os.walk(search_root): >> tools\blender_ops.py
echo                     if "blender.exe" in files: >> tools\blender_ops.py
echo                         exe = os.path.join(root, "blender.exe") >> tools\blender_ops.py
echo                         break >> tools\blender_ops.py
echo         if not exe: return "MISSING: Blender not found. Please install." >> tools\blender_ops.py
echo         if ":" in script_path: script_path = "./" + script_path.split(":")[-1].replace("\\", "/").lstrip("/") >> tools\blender_ops.py
echo         abs_script = os.path.abspath(script_path) >> tools\blender_ops.py
echo         try: >> tools\blender_ops.py
echo             res = subprocess.run([exe, "--background", "--python", abs_script], capture_output=True, text=True) >> tools\blender_ops.py
echo             return res.stdout if res.returncode == 0 else f"Error: {res.stderr}" >> tools\blender_ops.py
echo         except Exception as e: return str(e) >> tools\blender_ops.py

:: ---------------------------------------------------------
:: 6. Install Environment
:: ---------------------------------------------------------
echo.
echo [SYSTEM] %MSG_VENV%

if exist "venv" goto :SkipVenv
echo    + Creating venv...
%PYTHON_CMD% -m venv venv
:SkipVenv

echo [SYSTEM] %MSG_PIP%
call venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt

:: ---------------------------------------------------------
:: 7. Final Setup
:: ---------------------------------------------------------
setlocal enabledelayedexpansion
cls
echo [STEP 2] %MSG_CFG%
echo.
echo  1. Llama 3.2 (Meta)
echo  2. DeepSeek R1 (DeepSeek)
echo  3. Qwen 2.5 Coder (Default)
echo  4. Mistral
echo  5. Custom...
echo.
set /p m_choice="Select Brain [1-5]: "

set MODEL_NAME=qwen2.5-coder:7b
if "%m_choice%"=="1" set MODEL_NAME=llama3.2
if "%m_choice%"=="2" set MODEL_NAME=deepseek-r1
if "%m_choice%"=="3" set MODEL_NAME=qwen2.5-coder:7b
if "%m_choice%"=="4" set MODEL_NAME=mistral
if "%m_choice%"=="5" (
    echo.
    set /p MODEL_NAME="Enter Ollama Model Name (e.g., gemma:2b): "
)

ollama pull %MODEL_NAME%

echo.
echo [STEP 3] Choose Your Board of Directors
echo  1. Steve Jobs (Design and Perfection)
echo  2. Elon Musk (Physics and Efficiency)
echo  3. BOTH (The Ultimate Boardroom)
echo.
set /p boss_choice="Select Director [1-3]: "
if "%boss_choice%"=="1" set VISIONARY=steve
if "%boss_choice%"=="2" set VISIONARY=elon
if "%boss_choice%"=="3" set VISIONARY=both
if "%boss_choice%"=="" set VISIONARY=steve

if exist ".env" goto :Launch

echo.
echo [TELEGRAM] %MSG_TOKEN%
echo -------------------------------------------------------
echo 🤖 Telegram Guide:
echo    %MSG_BF_1%
echo    %MSG_BF_2%
echo    %MSG_BF_3%
echo    %MSG_BF_4%
echo.
timeout /t 3 >nul
start "" "https://t.me/BotFather"
echo.
set /p tg_token="Paste Telegram Token Here: "

echo.
echo [EMAIL] Setup for 'The Musk Engine' (Ingestion)
echo.
echo %MSG_EMAIL_Q%
echo %MSG_EMAIL_1%
echo %MSG_EMAIL_2%
set /p e_prov="Select [1-2]: "

if "%e_prov%"=="1" (
    set EMAIL_HOST=imap.gmail.com
    echo.
    echo %MSG_G_GUIDE_1%
    echo %MSG_G_GUIDE_2%
    echo.
    timeout /t 2 >nul
    start "" "https://myaccount.google.com/security"
) else (
    set EMAIL_HOST=outlook.office365.com
    echo.
    echo %MSG_M_GUIDE_1%
    echo %MSG_M_GUIDE_2%
    echo.
    timeout /t 2 >nul
    start "" "https://account.microsoft.com/security"
)

echo.
set /p email_addr="%MSG_EMAIL_ADDR%"
set /p email_pass="%MSG_EMAIL_PASS%"

(
echo TELEGRAM_TOKEN=!tg_token!
echo LOCAL_MODEL_NAME=!MODEL_NAME!
echo CHIBOT_LANG=!CHIBOT_LANG!
echo CLOUD_PROVIDER=none
echo VISIONARY=!VISIONARY!
echo EMAIL_USER=!email_addr!
echo EMAIL_PASS=!email_pass!
echo EMAIL_HOST=!EMAIL_HOST!
) > .env

goto :Launch

:Launch
call venv\Scripts\activate
cls
echo =======================================================
echo 🚀 %MSG_START%
echo =======================================================
echo.
echo 💡 Press Ctrl+C to Stop.
echo.
%PYTHON_CMD% chibot.py
pause
exit

:: =========================================================
::  🐍 PYTHON SOURCE CODE STARTS BELOW
:: =========================================================
:: === END OF BATCH / START OF PYTHON ===
import os
import sys
import asyncio
import warnings
import random
import json
import time
from dotenv import load_dotenv
from apscheduler.schedulers.background import BackgroundScheduler
from imap_tools import MailBox, A
import chromadb

# --- TELEMETRY KILL SWITCH ---
os.environ["OTEL_SDK_DISABLED"] = "true"
os.environ["CREWAI_TELEMETRY_OPT_OUT"] = "true"

os.environ["GRPC_VERBOSITY"] = "ERROR"
os.environ["GLOG_minloglevel"] = "2"
warnings.filterwarnings("ignore")
load_dotenv()

TELEGRAM_TOKEN = os.getenv("TELEGRAM_TOKEN")
LOCAL_MODEL_NAME = os.getenv("LOCAL_MODEL_NAME", "qwen2.5-coder:7b")
VISIONARY_MODE = os.getenv("VISIONARY", "steve")
CHIBOT_LANG = os.getenv("CHIBOT_LANG", "en")
EMAIL_USER = os.getenv("EMAIL_USER")
EMAIL_PASS = os.getenv("EMAIL_PASS")
EMAIL_HOST = os.getenv("EMAIL_HOST", "imap.gmail.com")

from telegram import Update
from telegram.ext import ApplicationBuilder, CommandHandler, ContextTypes, MessageHandler, filters
from crewai import Agent, Task, Crew, LLM

# --- MEMORY SYSTEM ---
MEMORY_FILE = "brain_memory.json"
OWNER_FILE = ".owner_id"
LEARNING_FLAG = ".learning_active"

# Generate One-Time Code
ONE_TIME_CODE = str(random.randint(100000, 999999))
OWNER_ID = None

def load_memory():
    if not os.path.exists(MEMORY_FILE): return []
    try:
        with open(MEMORY_FILE, 'r', encoding='utf-8') as f: return json.load(f)
    except: return []

def save_memory(history):
    trimmed = history[-10:]
    with open(MEMORY_FILE, 'w', encoding='utf-8') as f:
        json.dump(trimmed, f, ensure_ascii=False, indent=2)

def get_owner():
    global OWNER_ID
    if OWNER_ID: return OWNER_ID
    if os.path.exists(OWNER_FILE):
        with open(OWNER_FILE, "r") as f:
            try: OWNER_ID = int(f.read().strip())
            except: pass
    return OWNER_ID

def set_owner(user_id):
    global OWNER_ID
    OWNER_ID = user_id
    with open(OWNER_FILE, "w") as f:
        f.write(str(user_id))

CHAT_HISTORY = load_memory()

# --- Localization ---
MSGS = {
    "en": {
        "start": "🦁 **Chibot Online**\nBoardroom: " + VISIONARY_MODE.upper() + "\n\n💡 **Evolution Controls:**\n✅ 'Start self learning'\n⛔ 'Stop self learning'", 
        "work": "🦁 The Board is reviewing your request...", 
        "done": "✅ Result:\n{}",
        "err": "❌ Error: {}",
        "back": "🦁 System Online. " + VISIONARY_MODE.upper() + " active.",
        "net_err": "⚠️ Network Error: Cannot connect to Telegram. Please check VPN or Internet connection.",
        "learn_on": "🦁 **Self-Learning Activated.** I will research periodically.",
        "learn_off": "🦁 **Self-Learning Stopped.** Background processes frozen.",
        "status_on": "🟢 **Self-Learning is ACTIVE.**",
        "status_off": "🔴 **Self-Learning is STOPPED.**",
        "denied": "⛔ **Access Denied.** You are not the Owner.",
        "paired": "✅ **Pairing Successful!** You are now the Owner. I will only listen to you."
    },
    "hk": {
        "start": "🦁 **Chibot 開工啦**\n董事會： " + VISIONARY_MODE.upper() + "\n\n💡 **進化控制:**\n✅ 'Start self learning' (開始自學)\n⛔ 'Stop self learning' (停止自學)", 
        "work": "🦁 董事會審視緊...", 
        "done": "✅ 搞掂：\n{}",
        "err": "❌ 死火：{}",
        "back": "🦁 上線啦。" + VISIONARY_MODE.upper() + " 睇緊場。",
        "net_err": "⚠️ 連線失敗：連唔到 Telegram Server。請檢查你個 VPN 或網絡。",
        "learn_on": "🦁 **自動學習：啟動**。我會自己去學嘢。",
        "learn_off": "🦁 **自動學習：停止**。我會乖乖地。",
        "status_on": "🟢 **自動學習：開緊**。",
        "status_off": "🔴 **自動學習：停咗**。",
        "denied": "⛔ **無權限。** 你唔係我老細。",
        "paired": "✅ **配對成功！** 你係我老細啦。以後我只聽你話。"
    }
}
def get_msg(key, *args):
    lang = MSGS.get(CHIBOT_LANG, MSGS["en"])
    return lang.get(key, "").format(*args)

def classify_intent(user_input):
    simple_keywords = ["hi", "hello", "who are you", "emoji", "joke", "thanks"]
    if any(k in user_input.lower() for k in simple_keywords) and len(user_input) < 30:
        return "CHAT"
    try:
        prompt = f"Is this a conversational question or a complex task? Reply ONLY 'CHAT' or 'TASK'. Input: {user_input}"
        response = local_llm.call([{"role": "user", "content": prompt}])
        if "TASK" in response.upper(): return "TASK"
        return "CHAT"
    except: return "TASK"

from tools import load_all_tools
from agent_loader import load_team

print("\n🛠️  LOADING TOOLS...")
agent_tools = load_all_tools()
print(f"✅ Loaded {len(agent_tools)} active tools.")

os.environ["OPENAI_API_KEY"] = "NA"
local_llm = LLM(model=f"ollama/{LOCAL_MODEL_NAME}", base_url="http://localhost:11434")
boss_llm = local_llm 

# --- THE MUSK ENGINE (EMAIL INGESTION) ---
def ingest_emails():
    if not EMAIL_USER or not EMAIL_PASS: return
    print("\n📧 [Email Engine] Waking up to ingest emails...")
    
    try:
        # Use Host from ENV
        host = EMAIL_HOST
        
        # Connect to ChromaDB
        client = chromadb.PersistentClient(path="chroma_db")
        collection = client.get_or_create_collection(name="emails")
        
        with MailBox(host).login(EMAIL_USER, EMAIL_PASS) as mailbox:
            # Fetch last 10 emails for demo speed (increase in prod)
            for msg in mailbox.fetch(limit=10, reverse=True):
                email_id = msg.uid
                
                # Check if already exists (naive check)
                existing = collection.get(ids=[email_id])
                if existing['ids']: continue 
                
                content = f"Subject: {msg.subject}\nFrom: {msg.from_}\nDate: {msg.date_str}\nBody: {msg.text[:500]}"
                
                collection.add(
                    documents=[content],
                    metadatas=[{"subject": msg.subject, "from": msg.from_}],
                    ids=[email_id]
                )
                print(f"   + Indexed: {msg.subject[:30]}...")
                
        print("📧 [Email Engine] Ingestion complete.")
    except Exception as e:
        print(f"📧 [Email Engine] Error: {e}")

# Sync Autonomous Check for BackgroundScheduler
def autonomous_check():
    # 1. Run Email Ingestion
    ingest_emails()

    # 2. Run Self-Learning if enabled
    if not os.path.exists(LEARNING_FLAG): return
    print("\n🤖 [Auto] ChiBot is self-learning...")
    team = load_team("./agents", load_all_tools(), local_llm, boss_llm, visionary=VISIONARY_MODE)
    if not team: return
    manager = next((a for a in team if a.role == "Manager"), team[0])
    task = Task(
        description="Self-Improvement: Search for 'Top AI Tools 2025' and save a summary to 'learning_log.txt'.",
        expected_output="Log file updated.",
        agent=manager
    )
    crew = Crew(agents=team, tasks=[task], verbose=True, memory=False)
    crew.kickoff()

def execute_agent_task(user_input):
    team = load_team("./agents", agent_tools, local_llm, boss_llm, visionary=VISIONARY_MODE)
    if not team: return "❌ Error: No agents found."

    recent_history = "\n".join([str(x) for x in CHAT_HISTORY[-5:]])
    tasks = []
    
    steve = next((a for a in team if a.role == "Steve Jobs"), None)
    elon = next((a for a in team if a.role == "Elon Musk"), None)
    manager = next((a for a in team if a.role == "Manager"), None)
    dev = next((a for a in team if a.role == "Developer"), None)
    
    last_context_task = None
    if steve:
        t_steve = Task(description=f"Request: '{user_input}'.\nMemory: {recent_history}\nCritique for Design.", expected_output="Design Directives", agent=steve)
        tasks.append(t_steve)
        last_context_task = t_steve

    if elon:
        context = [last_context_task] if last_context_task else []
        t_elon = Task(description=f"Request: '{user_input}'.\nOptimize for Speed.", expected_output="Optimization Directives", agent=elon, context=context)
        tasks.append(t_elon)
        last_context_task = t_elon

    context = [last_context_task] if last_context_task else []
    t_plan = Task(description="Create plan. Use 'Make Directory' for projects.", expected_output="Plan with Folder", agent=manager, context=context)
    tasks.append(t_plan)
    
    t_exec = Task(description="Execute plan. Write files to subfolder. If 'App', use 'Run Streamlit'.", expected_output="Final Result", agent=dev, context=[t_plan])
    tasks.append(t_exec)

    crew = Crew(agents=team, tasks=tasks, verbose=True, memory=False)
    return str(crew.kickoff())

async def start_cmd(update, context):
    user_id = update.effective_user.id
    owner = get_owner()
    
    # Security Check
    if owner and user_id != owner:
        await update.message.reply_text(get_msg("denied"))
        return

    tool_names = [t.name for t in agent_tools]
    tools_str = ", ".join(tool_names)
    msg = get_msg("start") + f"\n\n🛠️ **Active Tools:** {tools_str}"
    
    if not owner:
        msg += f"\n\n🔐 **SECURITY ALERT:** Bot is UNLOCKED.\nPlease send the pairing code from the console to claim ownership."
        
    await update.message.reply_text(msg, parse_mode="Markdown")

async def status_cmd(update, context):
    user_id = update.effective_user.id
    owner = get_owner()
    if owner and user_id != owner: return
    
    if os.path.exists(LEARNING_FLAG):
        await update.message.reply_text(get_msg("status_on"))
    else:
        await update.message.reply_text(get_msg("status_off"))

async def handle_message(update: Update, context: ContextTypes.DEFAULT_TYPE):
    user_id = update.effective_user.id
    user_msg = update.message.text
    if not user_msg: return
    
    owner = get_owner()
    
    # 1. Pairing Mode
    if not owner:
        if user_msg.strip() == ONE_TIME_CODE:
            set_owner(user_id)
            await update.message.reply_text(get_msg("paired"))
            return
        else:
            await update.message.reply_text("🔐 **LOCKED.** Please enter the pairing code displayed in the bot console.")
            return

    # 2. Gatekeeper Mode
    if user_id != owner:
        await update.message.reply_text(get_msg("denied"))
        return

    # 3. Normal Ops
    CHAT_HISTORY.append(f"User: {user_msg}")
    save_memory(CHAT_HISTORY)

    clean_msg = user_msg.lower().strip()
    if "start self learning" in clean_msg:
        with open(LEARNING_FLAG, "w") as f: f.write("ACTIVE")
        await update.message.reply_text(get_msg("learn_on"))
        return
    if "stop self learning" in clean_msg:
        if os.path.exists(LEARNING_FLAG): os.remove(LEARNING_FLAG)
        await update.message.reply_text(get_msg("learn_off"))
        return

    intent = classify_intent(user_msg)
    if intent == "CHAT":
        try:
            prompt = f"You are a helpful assistant. Reply to this: {user_msg}"
            response = local_llm.call([{"role": "user", "content": prompt}])
            CHAT_HISTORY.append(f"Bot: {response}")
            save_memory(CHAT_HISTORY)
            await update.message.reply_text(response)
        except Exception as e: await update.message.reply_text(f"Chat Error: {e}")
        return

    await update.message.reply_text(get_msg("work", user_msg))
    await context.bot.send_chat_action(update.effective_chat.id, "typing")

    try:
        loop = asyncio.get_running_loop()
        result = await loop.run_in_executor(None, execute_agent_task, user_msg)
        CHAT_HISTORY.append(f"Bot: {result}")
        save_memory(CHAT_HISTORY)
        await update.message.reply_text(get_msg("done", result), parse_mode="Markdown")
    except Exception as e:
        await update.message.reply_text(get_msg("err", e))

async def send_startup_message(app):
    owner = get_owner()
    print("\n" + "="*50)
    if owner:
        print(f"🔒  LOCKED to Owner ID: {owner}")
    else:
        print(f"🔓  UNLOCKED. Pairing Code: {ONE_TIME_CODE}")
        print("⚠️  Send this code to the bot in Telegram to claim ownership.")
    print("="*50 + "\n")
    
    if os.path.exists(".last_chat_id"):
        try:
            with open(".last_chat_id", "r") as f:
                chat_id = f.read().strip()
            if chat_id:
                try: await app.bot.send_message(chat_id=chat_id, text=get_msg("back"))
                except: pass
        except: pass

if __name__ == '__main__':
    if not TELEGRAM_TOKEN:
        print("❌ TELEGRAM_TOKEN missing. Run chibot_setup.bat first.")
    else:
        scheduler = BackgroundScheduler()
        # Schedule email ingestion every 30 minutes
        scheduler.add_job(autonomous_check, 'interval', minutes=30)
        scheduler.start()
        
        while True:
            try:
                app = ApplicationBuilder().token(TELEGRAM_TOKEN).post_init(send_startup_message).build()
                app.add_handler(CommandHandler("start", start_cmd))
                app.add_handler(CommandHandler("status", status_cmd))
                app.add_handler(MessageHandler(filters.TEXT & (~filters.COMMAND), handle_message))
                print(f"🦁 Chibot Ready | Model: {LOCAL_MODEL_NAME} | Director: {VISIONARY_MODE}")
                app.run_polling()
                break
            except Exception as e:
                print(f"\n{get_msg('net_err')}\nDetails: {e}\nRetrying in 10s...")
                time.sleep(10)