# Phase 2: N8N Voice-to-Code Workflow Setup

## Overview
Build a custom voice coding assistant using your existing N8N infrastructure (10.0.6.17:5678) with AssemblyAI Universal-Streaming STT, Deepgram TTS, and Claude API.

**Cost:** ~$0.60/hour of conversation (18% cheaper than Deepgram-only setup)
**Setup Time:** 8-12 hours
**Complexity:** Intermediate

---

## Why AssemblyAI Universal-Streaming?

**Performance Advantages:**
- ⚡ **41% faster** median latency than Deepgram Nova-3 (307ms vs 516ms)
- ⚡ **2× faster P99** latencies (1,012ms vs 1,907ms)
- ✅ **Immutable transcripts** - better accuracy for code
- 💰 **Session-based pricing** - cheaper for short, frequent voice commands
- 🎯 **Purpose-built for voice agents** - optimized for real-time coding workflows

**Cost Comparison (1-hour session):**
```
AssemblyAI Setup:  $0.15 (STT) + $0.30 (TTS) + $0.15 (Claude) = $0.60/hr
Deepgram Setup:    $0.28 (STT) + $0.30 (TTS) + $0.15 (Claude) = $0.73/hr
Savings: $0.13/hr (18% cheaper)
```

---

## Prerequisites

### 1. API Keys Required

**AssemblyAI** (Speech-to-Text)
- Sign up: https://www.assemblyai.com/dashboard/signup
- Free tier: $50 credit (≈333 hours of voice coding sessions)
- Pricing: $0.15/hour (session-based, not audio length)
- Get API key: https://www.assemblyai.com/app/account

**Deepgram** (Text-to-Speech only)
- Sign up: https://console.deepgram.com/signup
- Free tier: $200 credit (≈6,666 TTS responses)
- Pricing: $0.030/1K chars TTS
- Get API key: https://console.deepgram.com/project/*/keys

**Anthropic Claude API**
- Sign up: https://console.anthropic.com/
- Model: claude-sonnet-4-5-20250929
- Pricing: $3/million input tokens, $15/million output tokens
- Get API key: https://console.anthropic.com/account/keys

### 2. Existing Infrastructure (You Already Have This!)

✅ N8N Server: https://workflows.dspvmedia.com
✅ AI Agents Running:
  - FELIX (Port 3200) - Project Management
  - NOVA (Port 3202) - Code Generation
  - GUARDIAN (Port 3204) - Quality Assurance
  - SAGE (Port 3206) - UI/UX Design

---

## Installation Steps

### Step 1: Add Credentials to N8N

1. Open N8N: https://workflows.dspvmedia.com
2. Go to **Settings** → **Credentials** → **Add Credential**

**Add AssemblyAI Credential:**
```
Credential Type: HTTP Header Auth
Name: assemblyAIApiKey
Header Name: Authorization
Header Value: YOUR_ASSEMBLYAI_API_KEY
```

**Add Deepgram Credential (TTS only):**
```
Credential Type: HTTP Header Auth
Name: deepgramApiKey
Header Name: Authorization
Header Value: Token YOUR_DEEPGRAM_API_KEY
```

**Add Anthropic Credential:**
```
Credential Type: HTTP Header Auth
Name: anthropicApiKey
Header Name: x-api-key
Header Value: YOUR_ANTHROPIC_API_KEY
```

### Step 2: Import Workflow

1. In N8N, click **Import from File**
2. Select `PHASE2_N8N_VOICE_WORKFLOW.json`
3. Click **Import**
4. The workflow will appear with all nodes configured

### Step 3: Update Agent URLs (If Needed)

The workflow is pre-configured for your infrastructure:
- FELIX: http://10.0.6.17:3200/api/chat
- NOVA: http://10.0.6.17:3202/api/chat
- GUARDIAN: http://10.0.6.17:3204/api/chat

If your agents use different endpoints, update the HTTP Request nodes.

### Step 4: Activate Workflow

1. Click **Save** in top right
2. Toggle **Active** switch to ON
3. Note the webhook URL: `https://workflows.dspvmedia.com/webhook/voice-code`

---

## Workflow Architecture

```
┌─────────────────┐
│  Voice Input    │ ← User speaks
│  (Browser/App)  │
└────────┬────────┘
         │ Audio Stream (WebSocket/HTTP)
         ↓
┌─────────────────────────┐
│ AssemblyAI Universal    │ ← $0.15/hr session
│ Streaming STT           │    (307ms P50 latency)
│ (Immutable transcripts) │
└────────┬────────────────┘
         │ Transcript (Real-time)
         ↓
┌─────────────────┐
│ Command Analyzer│ ← Route to agent
│ (JS Function)   │
└────────┬────────┘
         │
    ┌────┴────┬────────┬──────────┐
    ↓         ↓        ↓          ↓
┌───────┐ ┌──────┐ ┌────────┐ ┌──────┐
│ FELIX │ │ NOVA │ │GUARDIAN│ │Claude│
│ PM    │ │ Code │ │   QA   │ │ API  │
└───┬───┘ └───┬──┘ └────┬───┘ └──┬───┘
    │         │         │         │
    └─────────┴─────────┴─────────┘
                   │ Response
                   ↓
          ┌─────────────────┐
          │ Voice Optimizer │ ← Format for speech
          │ (Remove markdown)│
          └────────┬────────┘
                   │
                   ↓
          ┌─────────────────┐
          │ Deepgram TTS    │ ← $0.030/1K chars
          │ (Aura-2 Model)  │
          └────────┬────────┘
                   │ Audio (MP3)
                   ↓
          ┌─────────────────┐
          │  Voice Output   │ → User hears
          │  (Browser/App)  │
          └─────────────────┘
```

---

## Testing the Workflow

### Method 1: Using curl

```bash
# Record audio (macOS)
sox -d -r 16000 -c 1 -b 16 test.wav trim 0 5

# Send to workflow
curl -X POST \
  https://workflows.dspvmedia.com/webhook/voice-code \
  -H "Content-Type: audio/wav" \
  --data-binary @test.wav \
  --output response.mp3

# Play response
afplay response.mp3
```

### Method 2: Simple HTML Test Client

Create `voice-test-client.html`:

```html
<!DOCTYPE html>
<html>
<head>
    <title>Voice Coding Assistant</title>
</head>
<body>
    <h1>Voice Coding Assistant</h1>
    <button id="recordBtn">🎤 Hold to Speak</button>
    <p id="status">Ready</p>
    <audio id="audioPlayer" controls></audio>

    <script>
        const recordBtn = document.getElementById('recordBtn');
        const status = document.getElementById('status');
        const audioPlayer = document.getElementById('audioPlayer');

        let mediaRecorder;
        let audioChunks = [];

        recordBtn.addEventListener('mousedown', startRecording);
        recordBtn.addEventListener('mouseup', stopRecording);
        recordBtn.addEventListener('touchstart', startRecording);
        recordBtn.addEventListener('touchend', stopRecording);

        async function startRecording() {
            const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
            mediaRecorder = new MediaRecorder(stream);
            audioChunks = [];

            mediaRecorder.ondataavailable = (event) => {
                audioChunks.push(event.data);
            };

            mediaRecorder.onstop = async () => {
                const audioBlob = new Blob(audioChunks, { type: 'audio/wav' });
                status.textContent = 'Processing...';

                // Send to N8N workflow
                const response = await fetch('https://workflows.dspvmedia.com/webhook/voice-code', {
                    method: 'POST',
                    body: audioBlob,
                    headers: {
                        'Content-Type': 'audio/wav'
                    }
                });

                const audioResponse = await response.blob();
                const audioUrl = URL.createObjectURL(audioResponse);

                audioPlayer.src = audioUrl;
                audioPlayer.play();
                status.textContent = 'Playing response...';

                audioPlayer.onended = () => {
                    status.textContent = 'Ready';
                };
            };

            mediaRecorder.start();
            status.textContent = 'Recording...';
        }

        function stopRecording() {
            if (mediaRecorder && mediaRecorder.state === 'recording') {
                mediaRecorder.stop();
                mediaRecorder.stream.getTracks().forEach(track => track.stop());
            }
        }
    </script>
</body>
</html>
```

Open in browser: `open voice-test-client.html`

---

## Voice Command Examples

### Project Management (Routes to FELIX)
- "Felix, what's the status of the authentication module?"
- "Felix, create a sprint plan for the user dashboard"
- "Felix, show me the project roadmap"

### Code Generation (Routes to NOVA)
- "Nova, create a React component for user profile"
- "Nova, add error handling to the login function"
- "Nova, generate TypeScript types for the API response"

### Quality Assurance (Routes to GUARDIAN)
- "Guardian, review the authentication code"
- "Guardian, run security audit on the API endpoints"
- "Guardian, check for code quality issues"

### General Queries (Routes to Claude API)
- "Explain how JWT authentication works"
- "What's the difference between useState and useRef?"
- "How do I optimize database queries in PostgreSQL?"

---

## Customization Options

### 1. Adjust Voice Speed/Tone (Deepgram TTS)

Modify the "Deepgram TTS" node URL parameter:

```
Original: https://api.deepgram.com/v1/speak?model=aura-2-en

Options:
- aura-2-en (Professional, neutral)
- aura-asteria-en (Warm, friendly)
- aura-luna-en (Expressive, energetic)
- aura-stella-en (Clear, professional)
- aura-athena-en (Authoritative)
- aura-hera-en (Confident)

Example: ?model=aura-athena-en&speed=1.2
```

### 2. Add More AI Agents

In the "Route to Agent" switch node, add new outputs:

```javascript
// In "Analyze Command" function node, add:
} else if (transcript.toLowerCase().includes('sage')) {
  commandType = 'ui_design';
  targetAgent = 'sage';
} else if (transcript.toLowerCase().includes('codex')) {
  commandType = 'documentation';
  targetAgent = 'codex';
}
```

Then add corresponding HTTP Request nodes:
- SAGE: http://10.0.6.17:3206/api/chat
- CODEX: http://10.0.6.17:3201/api/chat

### 3. Add Context Awareness

Modify "Analyze Command" to include file context:

```javascript
// Add current file context
const codeContext = {
  currentFile: workflowVariables.currentFile,
  projectPath: workflowVariables.projectPath,
  recentChanges: workflowVariables.gitStatus
};

return [{
  json: {
    transcript,
    commandType,
    targetAgent,
    context: codeContext,  // Add this
    timestamp: new Date().toISOString()
  }
}];
```

### 4. Add Conversation History

Add a **Redis** node before Claude API to store conversation:

```javascript
// Store conversation
await redis.lpush('voice_conversation', JSON.stringify({
  timestamp: Date.now(),
  user: transcript,
  response: responseText
}));

// Retrieve last 5 turns for context
const history = await redis.lrange('voice_conversation', 0, 4);
```

---

## Cost Breakdown

### Typical 1-Hour Voice Coding Session

| Component | Usage | Cost |
|-----------|-------|------|
| **AssemblyAI STT** | 1 hr session @ $0.15/hr | $0.15 |
| **Claude API** | ~50K tokens @ $3/1M | $0.15 |
| **Deepgram TTS** | ~10K chars @ $0.030/1K | $0.30 |
| **N8N Hosting** | Self-hosted | $0.00 |
| **AI Agent Compute** | Self-hosted | $0.00 |
| **Total** | | **$0.60** |

**Actual cost per hour:** $0.60 - $1.50 depending on conversation complexity

Compare to:
- OpenAI Realtime API: $18.00/hour
- ElevenLabs + Claude: $4.80/hour
- Deepgram-only setup: $0.73/hour

**Savings:** 87-97% cheaper than commercial alternatives, 18% cheaper than Deepgram-only

---

## Monitoring & Debugging

### View Workflow Executions

1. N8N → **Executions** tab
2. Click on any execution to see:
   - STT transcript
   - Agent routing decision
   - Agent response
   - TTS generation time

### Check Agent Health

```bash
# Check if agents are running
curl http://10.0.6.17:3200/health  # FELIX
curl http://10.0.6.17:3202/health  # NOVA
curl http://10.0.6.17:3204/health  # GUARDIAN
```

### Debug Audio Issues

```bash
# Test AssemblyAI STT directly
curl -X POST \
  https://api.assemblyai.com/v2/realtime/token \
  -H "Authorization: YOUR_ASSEMBLYAI_KEY" \
  -H "Content-Type: application/json"

# Test AssemblyAI transcription (async)
curl -X POST \
  https://api.assemblyai.com/v2/transcript \
  -H "Authorization: YOUR_ASSEMBLYAI_KEY" \
  -H "Content-Type: application/json" \
  -d '{"audio_url": "https://example.com/audio.wav"}'

# Test Deepgram TTS directly
curl -X POST \
  https://api.deepgram.com/v1/speak?model=aura-2-en \
  -H "Authorization: Token YOUR_KEY" \
  -H "Content-Type: application/json" \
  -d '{"text": "This is a test"}' \
  --output test-output.mp3
```

---

## Next Steps

### Option A: Enhance Current Setup
- Add conversation history with Redis
- Implement context awareness (current file, project)
- Add voice commands for git operations
- Create mobile app client

### Option B: Move to Phase 3 (ElevenLabs)
If you need:
- Lower latency (150-300ms vs 300-700ms)
- Better voice quality
- Phone integration
- More natural conversations

**Ready for Phase 3?** → See `PHASE3_ELEVENLABS_SETUP.md`

---

## Troubleshooting

### Workflow Not Triggering
```bash
# Check N8N is running
curl https://workflows.dspvmedia.com/healthz

# Check webhook URL
curl https://workflows.dspvmedia.com/webhook/voice-code
# Should return: "This endpoint is waiting for a POST request"
```

### Poor Transcription Quality
- Ensure audio is 16kHz, mono, 16-bit
- Check microphone quality
- Reduce background noise
- Speak clearly and pause between commands

### Agent Not Responding
```bash
# Restart specific agent
ssh -p 189 DrakeAdmin@10.0.6.17 "docker restart ai-agent-nova"

# Check agent logs
ssh -p 189 DrakeAdmin@10.0.6.17 "docker logs ai-agent-nova"
```

### High Latency
- Check network connection to 10.0.6.17
- Verify Deepgram API response time
- Consider caching common responses
- Reduce audio quality (trade quality for speed)

---

## Resources

- [Deepgram API Docs](https://developers.deepgram.com/)
- [Claude API Docs](https://docs.anthropic.com/)
- [N8N Webhook Docs](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.webhook/)
- [Your AI Agent Documentation](file:///Users/aldrinsmith/ai-team-deploy/README.md)

---

**Setup Time:** 8-12 hours
**Cost:** $0.73 - $3.50/hour
**Recommended Testing Period:** 1-2 weeks before Phase 3
