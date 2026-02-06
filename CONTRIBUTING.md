# 🤝 Contributing to ChiBot

## The Philosophy
**ChiBot** is not just a collection of Python scripts. It is a philosophy of **Digital Sovereignty**.

We follow two main principles:
1.  **The Steve Principle (Experience):** Complexity must be hidden. The user should never see a traceback. The UX must be frictionless.
2.  **The Elon Principle (Engineering):** Code must be efficient, robust, and functional. No bloat. First principles thinking.

If you want to contribute, you are joining the "Boardroom".

## 🛠️ How to Contribute

### 1. Development Environment
* We use **Windows Batch** (`chibot_setup.bat`) for orchestration to keep the entry barrier low for Windows users.
* We use **CrewAI** for agent orchestration.
* We use **Ollama** for local inference.

**Setup:**
1.  Fork this repo.
2.  Run `chibot_setup.bat` to create your local environment.
3.  Activate venv: `venv\Scripts\activate`.

### 2. Adding New Tools
ChiBot is modular. To add a new capability (e.g., Stock Analysis, Home Automation):

1.  Create a new file in `tools/`. Example: `tools/stock_ops.py`.
2.  Inherit from `crewai.tools.BaseTool`.
3.  Use `pydantic` for argument validation.
4.  **CRITICAL:** Your tool must handle its own errors. Do not crash the bot. Return a string starting with "Error:".

**Example Template:**
```python
from crewai.tools import BaseTool
from pydantic import BaseModel, Field

class StockInput(BaseModel):
    ticker: str = Field(..., description="The stock ticker symbol (e.g. AAPL)")

class StockTool(BaseTool):
    name: str = "Check Stock Price"
    description: str = "Checks the current price of a stock using yfinance."
    args_schema: type[BaseModel] = StockInput

    def _run(self, ticker: str):
        try:
            # Your logic here
            return f"The price of {ticker} is $100."
        except Exception as e:
            return f"Error checking stock: {e}"

```

### 3. Modifying Agents

Agents are defined in `agents/`.

* **Steve Jobs (`00_steve.md`):** Focuses on critique, review, and final output formatting.
* **Elon Musk (`00_elon.md`):** Focuses on Python code generation and tool usage.

If you edit prompts, ensure they include the `!LANG_INJECT!` placeholder to support bilingual switching (English/Cantonese).

### 4. Pull Request Standards

* **Clean History:** Squash your commits.
* **Tested:** Ensure `chibot.py` starts without crashing.
* **No Hardcoding:** Never hardcode paths (use `.env` or relative paths).
* **Privacy First:** Never commit `.env` or personal data.

### 🦁 Join the Revolution

We are building the future of personal AI.
Code strong. Stay sovereign.

---

*The Chi Lab Team*