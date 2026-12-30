# Homebrew Tap for LucidShot

Official Homebrew Cask tap for **[LucidShot](https://github.com/congxiao9399/LucidShot)** — ultra-lightweight native macOS screenshot, Smart PII auto-redact, auto-zoom recording, offline OCR, translation & AI vision studio.

## Install

```bash
brew install --cask congxiao9399/tap/lucidshot
```

Or tap first:

```bash
brew tap congxiao9399/tap
brew install --cask lucidshot
```

## Upgrade

```bash
brew upgrade --cask lucidshot
```

## CLI Usage

Installing via Homebrew automatically links the global `lucidshot` CLI into your `PATH`:

```bash
lucidshot --version
lucidshot ocr screenshot.png
lucidshot redact input.png redacted.png --style mosaic --custom "ProjectX,/secret-[0-9]+/"
```

## Uninstall

```bash
brew uninstall --cask lucidshot
```

Website: https://congxiao9399.github.io/LucidShot/
