# nexus-core-rs
Ultra-low latency AI agent orchestration engine. Built in Rust with WebAssembly (Wasm) and Tauri. Binary protocol (MessagePack), zero cloud, local-first architecture. The sovereign core for next-gen decentralized AI agents.
<div align="center">

# 🧠 Nexus AI Kernel

**Ultra-low latency AI agent orchestration engine.**

[![Rust](https://img.shields.io/badge/Rust-1.75%2B-orange.svg)](https://www.rust-lang.org/)
[![WebAssembly](https://img.shields.io/badge/WebAssembly-Ready-blue.svg)](https://webassembly.org/)
[![Tauri](https://img.shields.io/badge/Tauri-v2-yellow.svg)](https://tauri.app/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

</div>

---

## 🚀 Overview

`Nexus AI Kernel` is a high-performance, local-first orchestration engine designed for the next generation of autonomous AI agents. 

Unlike heavy Electron-based solutions, Nexus is built on a **compiled Rust core** and exposed via **WebAssembly (Wasm)**. It uses **MessagePack** for binary communication, ensuring sub-millisecond latency for task distribution between agents.

**Sovereign by design. Zero cloud. Zero bloat.**

---

## 🏗️ Architecture

The project is structured as a monorepo with three distinct layers:

```text
nexus-core-rs/
├── Cargo.toml (Rust Workspace)
├── kernel/           <-- Le cerveau (Rust pur)
│   ├── src/
│   │   ├── router.rs <-- Distribution des tâches (MessagePack)
│   │   ├── agent.rs  <-- Le modèle d'un agent
│   │   └── ollama.rs <-- Le connecteur local
│   └── Cargo.toml
├── wasm-bridge/      <-- Le pont WebAssembly
│   ├── src/lib.rs    <-- Expose le Kernel en Wasm
│   └── Cargo.toml
└── app-tauri/        <-- L'interface Desktop (Tauri + HTML/JS)
    ├── src-tauri/
    │   └── src/main.rs <-- Le backend Tauri
    └── src/          <-- Le frontend (ForgeHub UI)

The Three Pillars

    kernel/ (The Brain): Pure Rust. Handles task routing, agent state, and local LLM connections (Ollama). Optimized for zero-allocation memory management.

    wasm-bridge/ (The Bridge): Compiles the kernel to WebAssembly. This allows the exact same logic to run in a desktop app, a web browser, or a serverless edge environment.

    app-tauri/ (The Interface): Built with Tauri (Rust + OS Webview). It's 10x lighter than Electron and provides a native, secure desktop experience.

⚡ Why Rust + Wasm + Tauri?

    Performance: MessagePack serialization reduces payload size by ~70% compared to JSON, drastically reducing parsing time.

    Security: Rust's memory safety guarantees no buffer overflows, even when loading external AI models.

    Portability: The Wasm bridge means your orchestration logic isn't locked to a desktop. It can run anywhere.

    Footprint: No Chromium bundle. The Tauri app uses the OS's native webview.

🚀 Quick Start
Prerequisites

    Rust (stable)

    Node.js (for Tauri frontend)

    Ollama (for local LLM inference)
