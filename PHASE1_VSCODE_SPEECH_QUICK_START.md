# Phase 1: VS Code Speech Quick Start Guide

## Overview
Get started with voice coding in under 10 minutes using VS Code's built-in speech capabilities.

**Cost:** $0 (completely free)
**Time to Setup:** 5-10 minutes
**Works:** Online & Offline

---

## Installation Steps

### 1. Install VS Code Speech Extension

```bash
# Option A: Command Line
code --install-extension ms-vscode.vscode-speech

# Option B: VS Code UI
# 1. Open VS Code
# 2. Press Cmd+Shift+X (Mac) or Ctrl+Shift+X (Windows/Linux)
# 3. Search for "VS Code Speech"
# 4. Click Install
```

### 2. Enable Voice Features

Open VS Code Settings (Cmd+,) and search for "speech". Enable:

- ✅ **Speech: Keyword Recognition** - Enables "Hey Code" wake word
- ✅ **Speech: Voice Dictation** - Enables voice-to-text in editor
- ✅ **Speech: Voice Chat** - Enables voice conversation with AI

### 3. Configure Audio Input

```json
// Add to settings.json (Cmd+Shift+P → "Preferences: Open Settings (JSON)")
{
  "accessibility.voice.keywordActivation": "on",
  "accessibility.voice.autoSynthesize": "on",
  "speech.provider": "browser",  // or "onDevice" for offline
  "speech.language": "en-US"
}
```

---

## Usage Commands

### Voice Dictation in Editor

| Command | Action |
|---------|--------|
| **Cmd+Shift+P** → "Voice: Start Dictation" | Start voice-to-text in editor |
| Say **"Stop listening"** | End dictation |
| Say **"New line"** | Insert line break |
| Say **"Delete that"** | Delete last phrase |

### Voice Chat with Claude Code

```bash
# In terminal
claude-code

# Then say: "Hey Code, help me refactor this function"
```

### Continuous Listening Mode

```bash
# Enable always-on listening
# Settings → Search "Hey Code" → Enable keyword activation
```

Now you can say **"Hey Code"** followed by your command from anywhere in VS Code.

---

## Voice Commands for Coding

### Navigation
- "Go to line 42"
- "Show file explorer"
- "Open terminal"
- "Close sidebar"

### Editing
- "Select all"
- "Copy that"
- "Paste here"
- "Undo last change"

### Search
- "Find 'function name'"
- "Find and replace"
- "Search in files"

### Claude Code Integration
- "Hey Code, explain this code"
- "Hey Code, add error handling to this function"
- "Hey Code, write tests for this module"
- "Hey Code, what does this file do?"

---

## Tips for Best Results

### 1. Speak Clearly and Naturally
- Use normal conversational pace
- Pause briefly between commands
- Pronounce code terms clearly ("async function", "const variable")

### 2. Context-Aware Commands
```bash
# Select code first, then say:
"Hey Code, explain this"
"Hey Code, optimize this"
"Hey Code, add comments"
```

### 3. Dictation Tricks
- "Cap" or "Capitalize" - Next word uppercase
- "All caps" - NEXT WORD ALL UPPERCASE
- "Camel case" - nextWordCamelCase
- "Snake case" - next_word_snake_case
- "No space" - nextwordnospace

### 4. Punctuation
- "Period" → .
- "Comma" → ,
- "Question mark" → ?
- "Exclamation point" → !
- "Open paren" → (
- "Close paren" → )
- "Open bracket" → [
- "Close bracket" → ]

---

## Coding-Specific Voice Patterns

### Dictating Code

```
Say: "const user data equals open brace"
     "name colon quote John Doe quote comma"
     "email colon quote john at example dot com quote"
     "close brace"

Results in:
const userData = {
  name: "John Doe",
  email: "john@example.com"
}
```

### Using Claude Code CLI with Voice

```bash
# Start Claude Code CLI
claude-code

# Voice command examples:
"Hey Code, create a new React component called UserProfile"
"Hey Code, add TypeScript types to this file"
"Hey Code, fix the linting errors"
"Hey Code, explain the authentication flow in this project"
```

---

## Troubleshooting

### Microphone Not Working
```bash
# Check permissions
System Preferences → Security & Privacy → Microphone
# Ensure VS Code has microphone access
```

### Speech Recognition Inaccurate
```bash
# Switch to online provider for better accuracy
Settings → "speech.provider" → "browser"

# Or train your voice (macOS)
System Preferences → Accessibility → Dictation → Dictation Commands
```

### "Hey Code" Not Responding
```bash
# Verify keyword activation is on
Settings → "accessibility.voice.keywordActivation" → "on"

# Restart VS Code
Cmd+Q → Reopen VS Code
```

---

## Next Steps

### Option A: Continue with Free Setup
- Practice voice dictation for 1-2 days
- Learn which commands work best for your workflow
- Identify repetitive tasks to automate

### Option B: Move to Phase 2 (Enhanced N8N Setup)
Once comfortable with basic voice coding:
1. Build custom voice commands via N8N workflows
2. Add speech-to-text with Deepgram ($0.0047/min)
3. Integrate with your AI agent team (FELIX, NOVA, etc.)
4. Enable voice-controlled project management

**Ready for Phase 2?** → See `PHASE2_N8N_VOICE_WORKFLOW.md`

---

## Cost Comparison

| Feature | VS Code Speech (Phase 1) | N8N Custom (Phase 2) | ElevenLabs (Phase 3) |
|---------|-------------------------|---------------------|---------------------|
| **Cost/Hour** | $0 | $3.50 | $4.80 |
| **Latency** | 200-500ms | 300-700ms | 150-300ms |
| **Offline** | ✅ Yes | ❌ No | ❌ No |
| **Voice Quality** | Good | Excellent | Best |
| **AI Integration** | Basic | Advanced | Production |
| **Custom Commands** | Limited | Unlimited | Unlimited |

---

## Resources

- [VS Code Speech Documentation](https://code.visualstudio.com/docs/configure/accessibility/voice)
- [Claude Code CLI Docs](https://docs.claude.com/claude-code)
- [Voice Coding Best Practices](https://github.com/talon-voice/talon-community)

---

**Total Setup Time:** 5-10 minutes
**Total Cost:** $0
**Recommended Trial Period:** 1-2 days before deciding on Phase 2
