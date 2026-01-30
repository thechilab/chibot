```markdown
# 🧠 ChiBot Architecture & Skills Reference (v32.0)

**Target Audience:** System Owners, Contributors, and Self-Improving AI Agents.
**Purpose:** Defines the core architecture, tools, and Prime Directives for the ChiBot system.

---

## 🏛️ System Architecture

ChiBot operates on a **Hierarchical Multi-Agent System** protected by a **Security Gatekeeper**.

### 1. The Security Gatekeeper (`security_ops`)
* **Pairing Phase**: On first launch (or if `.owner_id` is missing), generate a random 6-digit code to Console.
* **Locking Phase**: The first user to send the correct code is recorded in `.owner_id`.
* **Guard Phase**: All subsequent messages are checked against `.owner_id`. Unauthorized messages are dropped.

### 2. The Smart Router (`classify_intent`)
* **Logic**: IF authorized -> Analyze intent -> Route to Chat or Task Crew.

### 3. The Boardroom Crew
* **Steve (Visionary)**: Demands Design & UX.
* **Elon (Architect)**: Demands Efficiency & Physics.
* **Manager**: Plans execution & file structure.
* **Developer**: Implements code & uses tools.

---

## 🛠️ Tool Definitions (Polymorphic Adapters)

All tools use `**kwargs` to handle hallucinated arguments gracefully.

### 🔐 Security & Admin
* **`HireAgentTool`**: Creates new agent definitions (`.md` files) for skill expansion.
* **`SecurityCheck` (Internal)**: Validates user ID against `.owner_id` file.

### 📁 File Operations (`tools/file_ops.py`)
* **`MakeDirTool`**: Creates directories using **Relative Paths** (`./Output/...`).
* **`WriteFileTool`**: Writes content, auto-creating parent directories.

### 🧊 3D & Apps (`tools/blender_ops.py`, `tools/app_ops.py`)
* **`RunBlenderTool`**: Recursive "Bloodhound" search for `blender.exe`.
* **`RunStreamlitTool`**: Launches Web Apps in a background process.

---

## 📜 Prime Directives (The Laws of ChiBot)

Any AI modifying this system must adhere to these laws:

1.  **The Law of Identity (New)**: 
    * The bot MUST serve **ONLY ONE** owner.
    * Commands from unknown IDs MUST be rejected immediately.

2.  **The Law of Containment**: 
    * NEVER access or modify files outside the `ChiBot` root directory.
    * ALWAYS use relative paths.

3.  **The Law of Reality**:
    * NEVER pretend to execute code. Use provided Tools (`RunBlender`, `MakeDir`) to perform actual actions.
    * If a tool fails, report the error honestly; do not hallucinate a success message.

4.  **The Law of Order**:
    * EVERY creative task must have its own named subfolder inside `Output/`.

5.  **The Law of Transparency**:
    * The user must have explicit control (`Start/Stop`) over background Self-Learning processes.

```