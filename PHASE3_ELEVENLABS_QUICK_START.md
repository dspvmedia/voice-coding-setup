# Phase 3: ElevenLabs Conversational AI - Quick Start

## Overview

Production-grade voice coding with ElevenLabs Agents Platform.

**Cost:** $0.08/min (~$0.60-$1.20/hr depending on talk time)
**Setup Time:** 1-2 hours (easiest of all phases!)
**Best For:** Production apps, phone integration, multi-language support

---

## Why ElevenLabs?

### vs Phase 2 (AssemblyAI + N8N)

| Feature | Phase 2 | Phase 3 (ElevenLabs) |
|---------|---------|---------------------|
| Latency | 307ms | **<100ms** (3× faster) |
| Setup Time | 8-12 hours | **2 hours** (5× faster) |
| Voice Quality | Good | **Exceptional** (3,000+ voices) |
| Phone Calls | Complex (Twilio) | **Native** (built-in) |
| Turn-taking | Manual | **AI-powered** |
| Multi-language | 20+ | **32+ with auto-detect** |
| Maintenance | High | **Zero** (managed) |
| Cost/hr | $0.60 | $0.60-$1.20 |

**Bottom line:** Same or slightly higher cost, but **dramatically better UX** and **90% less setup time**.

---

## Cost Breakdown (2025 Pricing)

### ElevenLabs Conversational AI Pricing

**Starting at $0.08/min with intelligent silence detection:**
- Active conversation: $0.08/min
- Silence >10s: $0.004/min (95% discount - automatic!)
- Setup/testing: $0.04/min (50% discount)

### Realistic Voice Coding Cost

```
1-hour session (typical usage pattern):
- 10 min active talking: 10 × $0.08 = $0.80
- 50 min thinking/silence: 50 × $0.004 = $0.20
Total: $1.00/hour

Add Claude API passthrough: ~$0.15/hour
Grand Total: ~$1.15/hour
```

**vs Phase 2:** 92% more expensive ($1.15 vs $0.60)

**But you get:**
- 3× faster responses
- Professional voice quality
- Native phone integration (saves $500+ dev time)
- AI turn-taking (saves weeks of development)
- Zero maintenance

**ROI:** If your time is worth >$20/hr, Phase 3 pays for itself in setup time savings alone.

---

## Quick Setup (Method 1: Managed Platform - Recommended)

### Step 1: Create Account & Agent (10 min)

1. Sign up: https://elevenlabs.io/conversational-ai
2. Choose plan:
   - **Free**: 15 min (testing)
   - **Starter**: $8/mo, 100 min (light use)
   - **Creator**: $30/mo, 500 min (**recommended for dev**)
3. Click **Create Agent**

### Step 2: Configure Voice Assistant (15 min)

**Basic Settings:**
```yaml
Name: Voice Coding Assistant
Voice: Rachel (professional, clear) or browse 3,000+ options
Language: English (with 32-language auto-detect)
Model: Claude Sonnet 4.5
```

**System Prompt:**
```
You are an expert voice coding assistant helping developers write code,
debug issues, and manage projects using voice commands.

Key behaviors:
- Keep responses under 30 seconds for voice delivery
- Ask clarifying questions when ambiguous
- Provide code snippets when requested
- Route complex tasks to specialized AI agents

Available AI Agents:
- FELIX (project management, planning)
- NOVA (code generation, React, TypeScript)
- GUARDIAN (code review, security)
- SAGE (UI/UX design, styling)

When user mentions an agent name, route the request using the
corresponding tool.

Style: Direct, actionable, conversational. No markdown formatting.
```

### Step 3: Add Custom Tools (30 min)

Connect your AI agents as tools that ElevenLabs can call.

**Tool 1: NOVA Code Generator**
```json
{
  "name": "generate_code",
  "description": "Generate code using NOVA AI agent for React, TypeScript, Node.js",
  "parameters": {
    "type": "object",
    "properties": {
      "prompt": {
        "type": "string",
        "description": "What code to generate"
      },
      "language": {
        "type": "string",
        "enum": ["typescript", "javascript", "python", "go"],
        "description": "Programming language"
      }
    },
    "required": ["prompt"]
  },
  "webhook_url": "https://workflows.dspvmedia.com/webhook/nova-code"
}
```

**Tool 2: GUARDIAN Code Reviewer**
```json
{
  "name": "review_code",
  "description": "Review code for security, performance, and best practices",
  "parameters": {
    "type": "object",
    "properties": {
      "code": {"type": "string", "description": "Code to review"},
      "focus": {
        "type": "string",
        "enum": ["security", "performance", "general"],
        "description": "Review focus area"
      }
    },
    "required": ["code"]
  },
  "webhook_url": "https://workflows.dspvmedia.com/webhook/guardian-review"
}
```

**Tool 3: FELIX Project Manager**
```json
{
  "name": "project_status",
  "description": "Get project status, create plans, manage tasks",
  "parameters": {
    "type": "object",
    "properties": {
      "query": {"type": "string", "description": "What to ask about the project"}
    },
    "required": ["query"]
  },
  "webhook_url": "https://workflows.dspvmedia.com/webhook/felix-pm"
}
```

### Step 4: Create N8N Webhook Endpoints (20 min)

**Import this workflow to N8N:**

```json
{
  "name": "ElevenLabs AI Agent Router",
  "nodes": [
    {
      "name": "NOVA Webhook",
      "type": "n8n-nodes-base.webhook",
      "parameters": {"path": "nova-code", "method": "POST"}
    },
    {
      "name": "Call NOVA",
      "type": "n8n-nodes-base.httpRequest",
      "parameters": {
        "url": "http://10.0.6.17:3202/api/chat",
        "method": "POST",
        "body": {
          "message": "={{ $json.prompt }}",
          "language": "={{ $json.language }}",
          "context": "voice_coding"
        }
      }
    },
    {
      "name": "Format Response",
      "type": "n8n-nodes-base.function",
      "parameters": {
        "code": "return [{ json: { result: items[0].json.response } }];"
      }
    }
  ]
}
```

**Repeat for GUARDIAN and FELIX webhooks.**

### Step 5: Test Your Agent (5 min)

In ElevenLabs dashboard:
1. Click **Test Agent**
2. Allow microphone
3. Try commands:

```
"Nova, create a React login component with TypeScript"
→ Calls your NOVA webhook → Generates code → Speaks result

"Guardian, review this code for security issues: [paste code]"
→ Calls GUARDIAN → Reviews code → Speaks findings

"Felix, what's the status of the authentication module?"
→ Calls FELIX → Gets status → Speaks update
```

### Step 6: Deploy (10 min)

**Web Integration:**
```html
<!-- Add to any webpage -->
<script src="https://elevenlabs.io/convai-widget/index.js" async></script>
<elevenlabs-convai agent-id="YOUR_AGENT_ID"></elevenlabs-convai>
```

**Or get mobile/desktop code from dashboard.**

---

## Phone Integration with Twilio (Optional)

### Quick Setup (15 min)

1. **Get Twilio number:**
   - Sign up: https://www.twilio.com/try-twilio
   - Buy number: ~$1/month
   - Calls: $0.0085/min

2. **Connect to ElevenLabs:**
   - ElevenLabs dashboard → Phone Numbers
   - Click "Add Twilio Number"
   - Enter Twilio credentials
   - Done! (ElevenLabs auto-configures webhooks)

3. **Test:**
   - Call your Twilio number
   - Speak: "Nova, create a user authentication function"
   - Agent responds via voice

**Total cost:** $1/mo + $0.0085/min calls

---

## Advanced: Custom API Integration

For full control, use the SDK:

```javascript
const { ElevenLabsClient } = require("elevenlabs");

const client = new ElevenLabsClient({
  apiKey: process.env.ELEVENLABS_API_KEY
});

// Start conversation
const conversation = await client.conversationalAI.startConversation({
  agentId: "YOUR_AGENT_ID",

  // Override LLM
  llm: {
    provider: "anthropic",
    model: "claude-sonnet-4-5-20250929",
    apiKey: process.env.ANTHROPIC_API_KEY
  },

  // Add custom tools
  tools: [
    {
      name: "generate_code",
      async execute({ prompt, language }) {
        const res = await fetch("http://10.0.6.17:3202/api/chat", {
          method: "POST",
          body: JSON.stringify({ message: prompt })
        });
        return await res.json();
      }
    }
  ]
});

// Handle audio I/O
conversation.on("audioResponse", (audio) => playAudio(audio));
conversation.sendAudio(microphoneData);
```

---

## Monitoring & Optimization

### Built-in Analytics

ElevenLabs dashboard shows:
- ✅ Conversation minutes used
- ✅ Latency metrics (P50, P95, P99)
- ✅ Cost breakdown
- ✅ Function calling success rate
- ✅ User satisfaction indicators

### Cost Optimization

**1. Use silence detection (automatic 95% discount)**
```yaml
Silence Threshold: 10 seconds
Billing: $0.004/min for silence vs $0.08/min active
```

**2. Batch testing at 50% cost**
Enable "Test Mode" in dashboard for development.

**3. Choose optimal model**
| Model | Latency | Cost | Best For |
|-------|---------|------|----------|
| Flash 2.5 | 75ms | $0.08/min | ✅ Production |
| Turbo 3.0 | 150ms | $0.10/min | Quality focus |
| Multilingual v3 | 200ms | $0.12/min | Multi-language |

**4. Cache common responses in N8N**
```
Common question → Check Redis → Return cached → Free
New question → Call ElevenLabs → Cache → Pay once
```

Saves ~30% on FAQ-type questions.

---

## Security & Compliance

**ElevenLabs provides:**
- ✅ SOC 2 Type II certified
- ✅ GDPR compliant
- ✅ HIPAA available (Enterprise plan)
- ✅ Zero retention mode (no conversation storage)
- ✅ EU data residency option

**Enable in dashboard:**
```yaml
Security Settings:
  Data Retention: Zero (immediate deletion)
  EU Data Residency: Enabled
  Encryption: TLS 1.3 (transit), AES-256 (rest)
```

---

## Troubleshooting

### Poor Recognition
- Use headset microphone
- Reduce background noise
- Adjust sensitivity: Dashboard → Settings → Recognition Sensitivity

### High Latency
- Switch to Flash 2.5 model (fastest)
- Optimize webhook response time
- Check: `ping api.elevenlabs.io`

### Tools Not Being Called
- Test webhook manually: `curl -X POST https://workflows.dspvmedia.com/webhook/nova-code`
- Check tool descriptions are clear
- Verify webhook returns `{"result": "..."}`

---

## Phase Comparison Summary

| Aspect | Phase 1 (Free) | Phase 2 (AssemblyAI) | Phase 3 (ElevenLabs) |
|--------|----------------|---------------------|---------------------|
| Setup | 5 min | 8-12 hrs | **2 hrs** ✅ |
| Cost/hr | $0 | $0.60 | $0.60-$1.20 |
| Latency | 200-500ms | 307ms | **<100ms** ✅ |
| Voice Quality | Good | Good | **Exceptional** ✅ |
| Phone Calls | ❌ | Complex | **Native** ✅ |
| Maintenance | None | High | **None** ✅ |
| Best For | Learning | Custom dev | **Production** ✅ |

---

## Migration from Phase 2

**Already using Phase 2? Here's how to migrate:**

1. **Keep your N8N webhooks** (they work with both!)
2. **Create ElevenLabs agent** (30 min)
3. **Connect to existing webhooks** (already done)
4. **Test side-by-side** (1 week)
5. **Switch when ready** (instant)

**You can run both simultaneously** - same infrastructure works for both.

---

## Next Steps

### This Week
- ✅ Create ElevenLabs account (free 15 min)
- ✅ Build first agent (30 min)
- ✅ Connect 1-2 AI agents
- ✅ Test voice commands

### Next Week
- ✅ Connect all AI agents
- ✅ Add knowledge base (upload docs)
- ✅ Test phone integration
- ✅ Optimize prompts

### Month 1
- ✅ Deploy to team
- ✅ Monitor usage
- ✅ Gather feedback
- ✅ Iterate on commands

---

## Resources

- **Docs:** https://elevenlabs.io/docs
- **Agents Platform:** https://elevenlabs.io/docs/agents-platform
- **Phone Integration:** https://elevenlabs.io/docs/agents-platform/phone-numbers
- **API Reference:** https://elevenlabs.io/docs/api-reference
- **Discord:** https://discord.gg/elevenlabs
- **Support:** support@elevenlabs.io

---

**Total Setup:** 1-2 hours
**Cost:** $0.60-$1.20/hour
**Production Ready:** ✅ Yes
**Phone Integration:** ✅ Native

**Start here:** https://elevenlabs.io/conversational-ai
