# Contributing to VaniEdge

Thank you for your interest in contributing to **VaniEdge**!  
VaniEdge is an ultra-lightweight, offline-first voice-to-instruction engine developed by **Team CodeForIndia** for the *Everyday Access for All — India Runs on Voice* hackathon (Scaler × Wispr Flow).

---

## 🧭 Core Architectural Philosophy

Before making contributions, please review our core architectural constraints:

1. **Zero External Runtime Dependencies (`node_modules: 0`):**  
   VaniEdge runs purely on open web standards: the native browser **Web Speech API** and **Web Audio API** (`AudioContext`, `AnalyserNode`, `window.speechSynthesis`). We intentionally do not bundle heavy runtime npm packages.

2. **100% Client-Side Privacy (India DPDP Act 2023):**  
   No voice streams, biometric data, or transcribed text should ever leave the user's local browser volatile memory. Zero telemetry, zero external trackers, and zero cloud API keys.

3. **High Accessibility & Performance:**  
   Execution latency must remain sub-100ms. All UI components must adhere to high-contrast WCAG AAA standards on our `#0B0F19` deep slate dark canvas.

---

## 🛠️ Local Development Quickstart

You do **not** need Node.js, npm, or Python build pipelines to develop on VaniEdge.

### Option 1: Direct File Open
Double click `index.html` or open it with your browser:
```bash
# Windows
start index.html

# macOS
open index.html

# Linux
xdg-open index.html
```

### Option 2: Docker Compose (Port 3000)
Verify the production container setup:
```bash
docker compose up
# Open http://localhost:3000
```

---

## 🌐 Adding New Indian Regional Dialects

We actively welcome community contributions expanding VaniEdge across India's 22 Scheduled Languages (e.g., Telugu `te-IN`, Kannada `kn-IN`, Bengali `bn-IN`, Marathi `mr-IN`, Malayalam `ml-IN`).

To add a new language dialect:
1. In `index.html`, add the dialect `<option>` to `#langSelect`:
   ```html
   <option value="te-IN">తెలుగు · Telugu (te-IN)</option>
   ```
2. In `app.js`, add authentic vernacular simulation prompts in `DEMO_SAMPLES`:
   ```javascript
   'te-IN': [
     "రైతు బంధు పథకం వివరాలు మరియు దరఖాస్తు విధానాన్ని వివరించండి."
   ]
   ```
3. In `cleanAndStructurePrompt` in `app.js`, add common conversational filler words for that language.

---

## 📝 Pull Request Guidelines

1. Fork the repository and create your feature branch from `main`:
   ```bash
   git checkout -b feat/your-feature-name
   ```
2. Write clean, accessible, well-commented code.
3. Test locally across Chrome, Microsoft Edge, and mobile viewports.
4. Commit your changes using conventional commits:
   - `feat: add Telugu dialect support`
   - `fix: prevent spacebar bubbling in select dropdown`
   - `docs: update quickstart instructions`
5. Open a Pull Request against `main` with a clear description of your changes.

---

## 📄 License

By contributing to VaniEdge, you agree that your contributions will be licensed under the project's [MIT License](./LICENSE).
