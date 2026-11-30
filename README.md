# VaniEdge — Offline-First Voice-to-Instruction Engine
> **Hackathon Track:** Everyday Access for All — India Runs on Voice (*Scaler × Wispr Flow*)  
> **Team:** CodeForIndia (Sriram G S, RK Pranav, Cibi K — Karpagam College of Engineering, Tamil Nadu)  
> **Live Demo:** [https://gssriram9050.github.io/vaniedge/](https://gssriram9050.github.io/vaniedge/)  
> **Pitch Deck (16:9 PDF Ready):** [https://gssriram9050.github.io/vaniedge/pitch-deck.html](https://gssriram9050.github.io/vaniedge/pitch-deck.html)  
> **PDF Pitch Deck Download:** [VaniEdge-Pitch-Deck.pdf](./VaniEdge-Pitch-Deck.pdf)

[![Live Demo](https://img.shields.io/badge/GitHub%20Pages-Live%20Demo-3B82F6?style=for-the-badge&logo=github)](https://gssriram9050.github.io/vaniedge/)
[![Privacy: 100% Local](https://img.shields.io/badge/Privacy-100%25%20Local-10B981?style=for-the-badge&logo=shield)](https://gssriram9050.github.io/vaniedge/)
[![Docker: 3000:80 Ready](https://img.shields.io/badge/Docker-Ready%20(Port%203000)-2496ED?style=for-the-badge&logo=docker)](https://github.com/gssriram9050/vaniedge)
[![Dependencies: 0](https://img.shields.io/badge/Dependencies-0%20(Pure%20Vanilla)-06B6D4?style=for-the-badge)](https://gssriram9050.github.io/vaniedge/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](./LICENSE)
[![Compliance: India DPDP 2023](https://img.shields.io/badge/Compliance-DPDP%202023-F59E0B?style=for-the-badge)](https://gssriram9050.github.io/vaniedge/)

---

## 🌟 Executive Summary & Mission

Over **650 million Indians** navigate digital systems primarily by voice rather than complex keyboards. However, existing cloud-based voice AI tools (AWS Transcribe, Google Cloud STT, OpenAI Whisper Cloud) suffer from four major barriers:
1. **Connectivity Divide:** Spotty 2G/3G connections and college hostel Wi-Fi cause frequent network socket dropouts.
2. **Subscription Paywalls:** Cloud APIs require recurring USD credit card subscriptions and per-minute billing.
3. **Cloud Latency Tax:** Round-trip network hops introduce 800ms+ delay that interrupts natural coding flow.
4. **Privacy Exposure:** Sensitive software architecture, personal prompts, and biometric speech are shipped to remote overseas cloud servers.

**VaniEdge** by Team **CodeForIndia** eliminates this gap by shifting the entire voice-to-instruction pipeline directly into the local browser sandbox. Built with zero dependencies, it provides real-time speech recognition, live audio waveform rendering, and structured prompt normalization at sub-100ms speeds.

---

## ⚡ Zero Setup / Zero Secret Keys Guarantee

> 🔒 **100% Client-Side:** VaniEdge requires **zero environment variables**, **zero server backends**, and **zero secret API keys**.  
> Simply visit the [Live Demo](https://gssriram9050.github.io/vaniedge/) or open `index.html` locally in any modern browser (Chrome, Edge, Safari). All voice recognition, waveform calculations, and speech synthesis execute entirely within your local browser memory.

---

## 🐳 Quickstart: Docker Compose (`localhost:3000`)

Serve VaniEdge locally in one command with zero build configuration:

```bash
# Clone the repository
git clone https://github.com/gssriram9050/vaniedge.git
cd vaniedge

# Run with Docker Compose
docker compose up
```

Open your browser and visit:
```
http://localhost:3000
```

Alternatively, build and run the Docker image directly:
```bash
docker build -t vaniedge .
docker run -d -p 3000:80 --name vaniedge-app vaniedge
```

---

## 🚀 Key Features

- **Sleek Cyber-Dark Theme:** Built on `#0B0F19` canvas with `#3B82F6` electric blue accents, `#10B981` status lights, and a high-contrast monospace output card.
- **Multilingual Indian Dialects:** Real-time speech recognition across:
  - **Indian English (`en-IN`):** Natural conversational Hinglish and everyday Indian developer phrasing.
  - **Tamil (`ta-IN` / தமிழ்):** Native Tamil script recognition.
  - **Hindi (`hi-IN` / हिन्दी):** Devanagari script recognition.
- **Web Audio Waveform Visualizer:** Native HTML5 canvas visualizer powered by `AudioContext` and `AnalyserNode` frequency spectrum bars.
- **Hold-to-Talk & Spacebar Shortcut:** Push-to-talk button with dynamic ripple animations, plus global Spacebar shortcut.
- **Simulate Offline Demo Fallback:** Instant demonstration button generating authentic agricultural, MSME, and healthcare vernacular prompts with animated audio waveforms and latency tracking.
- **Millisecond Latency Telemetry:** Live measurement badge (`performance.now()`) registering sub-60ms edge processing speeds.
- **Clean Prompt Normalization Engine:** Strips conversational fillers (`"um"`, `"uh"`, `"like"`, `"you know"`, `"basically"`, `"அதாவது"`, `"मतलब"`) into clean, structured AI instruction prompts.
- **Voice Reply Audio Confirmation:** Native `window.speechSynthesis` speaks immediate audio feedback: *"Transcribed in [X] milliseconds"*.
- **Instant Actions:** Auto-copy to clipboard with `"Copied!"` toast, audio playback, `.txt` file export, and word/char count meters.
- **Printable 16:9 Pitch Deck:** Standalone 5-slide deck (`pitch-deck.html`) and downloadable PDF (`VaniEdge-Pitch-Deck.pdf`) covering all 4 judging rubric sections.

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
| **Markup** | HTML5 Semantic (`index.html`) | Zero bundle overhead, accessible ARIA roles (300+ LOC) |
| **Styles** | Vanilla CSS3 (`style.css`) | Responsive grid, glassmorphism, hardware-accelerated animations (1,000+ LOC) |
| **Engine** | Vanilla ES6+ (`app.js`) | Native browser Web Speech & Web Audio APIs; 0 npm packages (700+ LOC) |
| **Deck** | HTML5 Presentation (`pitch-deck.html`) | 16:9 landscape aspect ratio (1280x720), printable to PDF via Ctrl+P |
| **Container** | Nginx Alpine (`Dockerfile`) | Instant zero-config serving on port 3000 via Docker Compose |

---

## 👥 Team & College Details

- **Team Name:** CodeForIndia
- **Members:**
  - **Sriram G S**
  - **RK Pranav**
  - **Cibi K**
- **Institution:** Karpagam College of Engineering, Coimbatore, Tamil Nadu
- **Track:** Everyday Access for All — India Runs on Voice
- **GitHub Repository:** [https://github.com/gssriram9050/vaniedge](https://github.com/gssriram9050/vaniedge)
