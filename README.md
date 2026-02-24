
# 🚀 ComfyUI WebUI Generator

Turn any **ComfyUI workflow (API JSON)** into a beautiful, standalone **HTML Web App** — with **zero frontend coding**.

✅ Auto-detects parameters from your workflow  
✅ Generates a clean UI with sliders / dropdowns / uploads  
✅ Optional Presets, Gallery, Batch Mode, Progress Tracking, Dark Mode  
✅ Outputs **one single HTML file** you can share or deploy

---

## ✨ Why this exists

ComfyUI is insanely powerful… but sharing a workflow often means sharing:

- a complicated node graph  
- a bunch of “click here / connect that” instructions  
- screenshots and confusion

**This project turns your workflow into a real app** that anyone can use: creators, clients, teammates, non-technical friends.

---

## 🎯 Who is it for?

- 🎨 **Creators**: ship a simple UI for your workflow (instead of the node graph)
- 🎬 **Video / Image / Audio pipelines**: give yourself a “one-click generator app”
- 🏢 **Teams / studios**: internal tools without building a custom frontend
- 🤝 **Sharing**: distribute workflows to people who don’t want to learn ComfyUI

---

## 🧠 No coding required

You do **NOT** need to:

- write JavaScript
- modify ComfyUI internals
- build an API
- install NodeJS
- use Docker

If you can export a workflow JSON and click buttons, you can use this.

---

# 🛠 Step-by-step (Beginner Friendly)

> Screenshots below use the **exact filenames** in the repo root.  
> If you already uploaded them to the root, they will render automatically on GitHub.

---

## ✅ Step 1 — Export your workflow (API JSON)

In ComfyUI:

1. Open your workflow
2. Go to **Manager**
3. Click **Save (API format)**
4. Save the JSON file (example: `LTX_2_A2V_Dev_API.json`)

📸 **What it looks like:**

![Step 1 - Export workflow API JSON](step1_workflow_api.png)

---

## ✅ Step 2 — Upload the JSON + connect to ComfyUI

Open **ComfyUI WebUI Generator**.

1. Upload the workflow JSON
2. Confirm your ComfyUI URL (default: `http://127.0.0.1:8188`)
3. Click **Load & Analyze Workflow**

The app will automatically:

- connect to your ComfyUI API
- fetch available node types
- extract all editable parameters
- organize them into categories

📸 **What it looks like:**

![Step 2 - Load & Analyze Workflow](step2_load_and_analyze_workflow.png)

---

## ✅ Step 3 — Choose what the user should control

Now you get a list of detected parameters (grouped by category).

✔ Check what you want to expose in the UI  
❌ Leave unchecked what you want hidden

This is the key step that turns a complex graph into a clean app.

📸 **What it looks like:**

![Step 3 - Select parameters](step3_generate_workflow_to_html.png)

---

## ✅ Step 4 — Generate your HTML app

At the bottom:

1. Pick an **App Name**
2. Choose features (Dark mode, presets, gallery, etc.)
3. Click **Generate HTML**

You will get **one single HTML file** (example: `My_ComfyUI_Generator.html`).

📸 **What it looks like:**

![Step 4 - Generate HTML result](step3_generate_workflow_to_html.png)

---

## ✅ Step 5 — Run it like a real app

Open the generated HTML in your browser.

You get a clean UI with:

- categorized controls
- preset system
- batch generation
- gallery output viewer
- progress tracking
- a “Generate” button that triggers ComfyUI

This is what your users see (example UI generated from a workflow):

![Generated UI Example](step_4_serve_html.png)

---

# 🔥 Features

- **Automatic parameter extraction** from ComfyUI workflow API JSON
- **Clean categorized UI** (Loaders / Prompts / Images / Video / etc.)
- **Presets system** (save + load configurations)
- **Enhanced gallery** (view outputs cleanly)
- **Batch mode**
- **Progress tracking**
- **Keyboard shortcuts**
- **Auto-save parameters**
- **Dark mode / Light mode**
- Generates **a single standalone HTML file**

---

# ⚙ Requirements

- A working **ComfyUI** instance (running server)
- A workflow exported as **API JSON**
- Python environment to run the generator

---

# 🧩 What you actually generate

You don’t generate “a template”.  
You generate a real web interface that:

- talks to ComfyUI via its API
- sends prompts / images / audio / settings
- tracks progress
- displays outputs

**A workflow becomes a product-like app.**

---

# 💡 Tips

- Keep only the controls you want users to touch (hide the rest)
- Use presets for different styles or “modes” of the workflow
- Great for packaging “one workflow = one tool”

---

# ⭐ Support

If you like this project:

- ⭐ Star the repo
- 🐛 Open issues (bugs / feature requests)
- 🤝 PRs are welcome

---

Made with ❤️ to make ComfyUI workflows **shareable and user-friendly**.
