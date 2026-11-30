# VaniEdge — Offline-First Voice-to-Instruction Engine
> **Team:** CodeForIndia  
> **Hackathon Track:** Everyday Access for All — India Runs on Voice  
> **Live Demo:** [https://gssriram9050.github.io/vaniedge/](https://gssriram9050.github.io/vaniedge/)  
> **Pitch Deck (16:9 PDF Ready):** [https://gssriram9050.github.io/vaniedge/pitch-deck.html](https://gssriram9050.github.io/vaniedge/pitch-deck.html)

[![Live Demo](https://img.shields.io/badge/GitHub%20Pages-Live%20Demo-3B82F6?style=for-the-badge&logo=github)](https://gssriram9050.github.io/vaniedge/)
[![Privacy: 100% Local](https://img.shields.io/badge/Privacy-100%25%20Local-10B981?style=for-the-badge&logo=shield)](https://gssriram9050.github.io/vaniedge/)
[![Dependencies: 0](https://img.shields.io/badge/Dependencies-0%20(Pure%20Vanilla)-06B6D4?style=for-the-badge)](https://gssriram9050.github.io/vaniedge/)
[![Compliance: India DPDP 2023](https://img.shields.io/badge/Compliance-DPDP%202023-F59E0B?style=for-the-badge)](https://gssriram9050.github.io/vaniedge/)

---

## 🌟 Executive Summary & Mission

Over **650 million Indians** navigate digital systems primarily by voice rather than traditional QWERTY typing. However, existing cloud-based voice AI models (AWS Transcribe, Google Cloud STT, OpenAI Whisper Cloud) face severe barriers:
1. **Connectivity Divide:** Spotty 2G/3G connections cause frequent network socket timeouts.
2. **Cloud Latency Tax:** Round-trip network hops introduce 800ms+ delay.
3. **Privacy Risks:** Citizen voice recordings and biometrics are shipped to remote overseas cloud servers.

**VaniEdge** by Team **CodeForIndia** eliminates this gap by shifting the entire voice-to-instruction pipeline directly into the client browser sandbox. Built with zero dependencies, it provides real-time speech recognition, live audio waveform rendering, and structured prompt normalization at sub-100ms speeds.

---

## ⚡ Zero Setup / Zero Secret Keys Guarantee

> 🔒 **100% Client-Side:** VaniEdge requires **zero environment variables**, **zero server backends**, and **zero secret API keys**.  
> Simply visit the [Live Demo](https://gssriram9050.github.io/vaniedge/) or open `index.html` locally in any modern browser (Chrome, Edge, Safari). All voice recognition, waveform calculations, and speech synthesis execute entirely within your local browser memory.

---

## 🚀 Key Features

- **Sleek Cyber-Dark Theme:** Designed with `#0B0F19` canvas, `#3B82F6` electric blue accents, and an ergonomic monospace output terminal.
- **Multilingual Indian Dialects:** Real-time speech recognition across:
  - **Indian English (`en-IN`):** Natural conversational Hinglish and everyday Indian phrasing.
  - **Tamil (`ta-IN` / தமிழ்):** Native Tamil script recognition.
  - **Hindi (`hi-IN` / हिन्दी):** Devanagari script recognition.
- **Web Audio Waveform Visualizer:** Native HTML5 canvas visualizer powered by `AudioContext` and `AnalyserNode` frequency spectrum bars.
- **Hold-to-Talk & Spacebar Shortcut:** Push-to-talk button with dynamic ripple animations, plus global Spacebar shortcut.
- **Simulate Offline Demo Fallback:** Instant demonstration button generating authentic agricultural, MSME, and healthcare vernacular prompts with animated audio waveforms and latency tracking.
- **Millisecond Latency Telemetry:** Live measurement badge (`performance.now()`) registering sub-60ms edge processing speeds.
- **Clean Prompt Normalization Engine:** Strips conversational fillers (`"um"`, `"uh"`, `"like"`, `"you know"`, `"basically"`, `"அதாவது"`, `"मतलब"`) into clean, structured AI instruction prompts.
- **Voice Reply Audio Confirmation:** Native `window.speechSynthesis` speaks immediate audio feedback: *"Transcribed in [X] milliseconds"*.
- **Instant Actions:** Auto-copy to clipboard with `"Copied!"` toast, audio playback, `.txt` file export, and word/char count meters.
- **Printable 16:9 Pitch Deck:** Standalone 5-slide deck (`pitch-deck.html`) styled for 1-click **Ctrl+P -> Save as PDF** landscape export.

---

## 🏗️ Architecture & Technology Flow

```
[ Spoken Voice ] 
       │
       ▼ (Microphone / Spacebar)
[ Web Audio API ] ────► [ AnalyserNode ] ────► [ Dynamic Waveform Canvas ]
       │
       ▼ (Local Audio Stream)
[ Web Speech API ] ───► [ en-IN / ta-IN / hi-IN ASR Engine ]
       │
       ├────► [ Interim Results ] ───► [ Streaming Preview ]
       │
       ▼ (Final Utterance)
[ Clean Prompt Engine ] ───► Strips Fillers ("um", "uh", "like")
       │                     Normalizes to Structured Instruction
       │
       ├────► [ Monospace Output Card ] (Auto-Copy / Export)
       │
       └────► [ SpeechSynthesis ] ───► Speaks "Transcribed in XX ms"
```

| Layer | Technology | Key Advantage |
| :--- | :--- | :--- |
| **Markup** | HTML5 Semantic (`index.html`) | Zero bundle overhead, accessible ARIA roles |
| **Styles** | Vanilla CSS3 (`style.css`) | Responsive grid, glassmorphism, hardware-accelerated animations |
| **Engine** | Vanilla ES6+ (`app.js`) | Native browser Web Speech & Web Audio APIs; 0 npm packages |
| **Deck** | HTML5 Presentation (`pitch-deck.html`) | 16:9 landscape aspect ratio, printable to PDF via Ctrl+P |

---

## 🏃 Quickstart Options

### 1. Web Link (Instant)
Visit: [https://gssriram9050.github.io/vaniedge/](https://gssriram9050.github.io/vaniedge/)

### 2. Local Open
Open `index.html` directly:
```bash
# Windows
start index.html

# macOS
open index.html

# Linux
xdg-open index.html
```

---

## 🔒 Privacy & India DPDP Act 2023 Alignment

- **Local Processing:** Audio data stays strictly inside device volatile RAM.
- **No Telemetry / No Tracking:** Zero external network calls or analytics scripts.
- **Zero API Keys:** Immune to credential leaks, unauthorized token scraping, or unexpected billing.

---

## 👥 Team & Track

- **Team Name:** CodeForIndia
- **Track:** Everyday Access for All — India Runs on Voice
- **Repository:** [https://github.com/gssriram9050/vaniedge](https://github.com/gssriram9050/vaniedge)
