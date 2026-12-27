# ⚽ ARA 5470 · Planner · Sports for Kids

[![CI](https://github.com/allyxzs/ara5470/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5470/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5470/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5470/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5470/)

## About
A local-first, trilingual family agent for **Sports for Kids** in the **Planner** role. Plan tasks, deadlines, budget and countdown.

- ⚽ Sports for Kids goals
- ⚽ Sports for Kids kit
- ⚽ Sports for Kids calendar
- ⚽ Sports for Kids favorites

## Screenshot
![ARA 5470 screenshot](docs/screenshot.png)

## Demo
![ARA 5470 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. No child data ever leaves this device; educational content following child-safety guidance.

## Development
Crystal is the primary language: the tested core lives in `src/ara5470.cr` with specs in `spec/ara5470_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
