# AI Agent Voice Integration Guide

## Overview
Integrate voice control with your existing 8-agent AI team to enable natural language project management, code generation, and quality assurance.

**Your Current AI Team:**
- **FELIX** (Port 3200) - Project Management
- **CODEX** (Port 3201) - Documentation
- **NOVA** (Port 3202) - Code Generation
- **GUARDIAN** (Port 3204) - Quality Assurance
- **METRICS** (Port 3205) - Business Intelligence
- **SAGE** (Port 3206) - UI/UX Design
- **LAUNCHER** (Port 3207) - DevOps
- **ATLAS** (Port 3211) - System Architecture

---

## Voice Command Routing Strategy

### Natural Language Parsing

The system analyzes your voice commands and routes them to the appropriate agent based on keywords and intent.

```javascript
// Command Analysis Logic (from N8N workflow)
const routingRules = {
  // Project Management → FELIX
  project_management: {
    keywords: ['felix', 'status', 'sprint', 'roadmap', 'plan', 'schedule', 'deadline'],
    examples: [
      "Felix, what's the project status?",
      "Show me the sprint plan",
      "When is the deadline for authentication?"
    ],
    agent: 'felix',
    port: 3200
  },

  // Code Generation → NOVA
  code_generation: {
    keywords: ['nova', 'create', 'build', 'generate', 'write', 'code', 'function', 'component'],
    examples: [
      "Nova, create a React component for user profile",
      "Generate TypeScript types for the API",
      "Build a REST endpoint for property search"
    ],
    agent: 'nova',
    port: 3202
  },

  // Documentation → CODEX
  documentation: {
    keywords: ['codex', 'document', 'explain', 'what does', 'how does', 'describe'],
    examples: [
      "Codex, document this API endpoint",
      "Explain how the authentication flow works",
      "What does this function do?"
    ],
    agent: 'codex',
    port: 3201
  },

  // Quality Assurance → GUARDIAN
  quality_assurance: {
    keywords: ['guardian', 'review', 'test', 'check', 'quality', 'bug', 'security', 'audit'],
    examples: [
      "Guardian, review this pull request",
      "Run security audit on the API",
      "Check for code quality issues"
    ],
    agent: 'guardian',
    port: 3204
  },

  // Business Intelligence → METRICS
  analytics: {
    keywords: ['metrics', 'analytics', 'report', 'performance', 'stats', 'data', 'trends'],
    examples: [
      "Metrics, generate daily performance report",
      "Show me user engagement trends",
      "What are the key metrics for this sprint?"
    ],
    agent: 'metrics',
    port: 3205
  },

  // UI/UX Design → SAGE
  ui_design: {
    keywords: ['sage', 'design', 'ui', 'ux', 'layout', 'style', 'interface', 'user experience'],
    examples: [
      "Sage, suggest UI improvements for the dashboard",
      "Design a better user onboarding flow",
      "What's the best layout for this form?"
    ],
    agent: 'sage',
    port: 3206
  },

  // DevOps → LAUNCHER
  devops: {
    keywords: ['launcher', 'deploy', 'build', 'ci', 'cd', 'docker', 'infrastructure'],
    examples: [
      "Launcher, deploy to staging",
      "Check build status",
      "What's the infrastructure health?"
    ],
    agent: 'launcher',
    port: 3207
  },

  // System Architecture → ATLAS
  architecture: {
    keywords: ['atlas', 'architecture', 'design pattern', 'scalability', 'structure', 'system'],
    examples: [
      "Atlas, suggest architecture for the new feature",
      "Review system scalability",
      "What's the best database design for this?"
    ],
    agent: 'atlas',
    port: 3211
  }
};
```

---

## Voice Command Patterns

### Multi-Agent Workflows

Combine multiple agents for complex tasks:

**Example 1: Full Feature Development**
```
You: "I need to build a user authentication system"

System routes through:
1. ATLAS → Architecture design
2. NOVA → Code generation
3. GUARDIAN → Security review
4. CODEX → Documentation
5. LAUNCHER → Deployment plan
```

**Example 2: Code Review Pipeline**
```
You: "Review the payment processing code"

System routes through:
1. GUARDIAN → Security audit
2. CODEX → Documentation check
3. METRICS → Performance analysis
4. FELIX → Impact assessment
```

### Context-Aware Commands

The system maintains context across commands:

```
You: "Show me the user module"
CODEX: [Displays user.ts]

You: "Add TypeScript types to this"
NOVA: [Generates types based on current file context]

You: "Now test it"
GUARDIAN: [Creates unit tests for user.ts]

You: "How's this performing?"
METRICS: [Shows performance metrics for user module]
```

---

## Agent-Specific Voice Commands

### FELIX - Project Manager

**Project Status**
- "Felix, what's the current project status?"
- "Show me active tasks"
- "What's blocking the deployment?"

**Sprint Planning**
- "Felix, create sprint plan for user dashboard"
- "What's the timeline for authentication module?"
- "Prioritize the security issues"

**Team Coordination**
- "Felix, assign code review to Guardian"
- "Schedule deployment with Launcher"
- "Get design feedback from Sage"

### NOVA - Code Builder

**Component Creation**
- "Nova, create React component for user profile"
- "Build REST API for property search"
- "Generate GraphQL schema for listings"

**Code Refactoring**
- "Nova, refactor this function for better performance"
- "Convert this to TypeScript"
- "Add error handling to the login flow"

**Test Generation**
- "Nova, generate unit tests for this module"
- "Create integration tests for the API"
- "Write E2E tests for the checkout flow"

### GUARDIAN - QA Specialist

**Code Review**
- "Guardian, review the authentication code"
- "Check for security vulnerabilities"
- "What are the code quality issues?"

**Testing**
- "Guardian, run all tests"
- "Check test coverage"
- "Find failing tests"

**Security Audit**
- "Guardian, run security audit"
- "Check for SQL injection vulnerabilities"
- "Review API authentication"

### CODEX - Documentation Expert

**Documentation Generation**
- "Codex, document this API endpoint"
- "Create README for this module"
- "Generate API documentation"

**Code Explanation**
- "Codex, explain how this function works"
- "What does this middleware do?"
- "Describe the authentication flow"

**Knowledge Base**
- "Codex, how do I implement JWT auth?"
- "What's the project structure?"
- "Show me the API endpoints"

### METRICS - Business Intelligence

**Performance Reports**
- "Metrics, generate daily performance report"
- "Show me API response times"
- "What's the cache hit rate?"

**User Analytics**
- "Metrics, show user engagement trends"
- "How many active users today?"
- "What features are most used?"

**System Health**
- "Metrics, check system health"
- "Show database performance"
- "What's the error rate?"

### SAGE - UI/UX Designer

**Design Suggestions**
- "Sage, suggest UI improvements for the dashboard"
- "Design a better user onboarding flow"
- "What's the best layout for this form?"

**Component Design**
- "Sage, design a modal for user settings"
- "Create a loading state for this button"
- "Suggest color scheme for the app"

**UX Review**
- "Sage, review the checkout flow"
- "Is this form user-friendly?"
- "Suggest accessibility improvements"

### LAUNCHER - DevOps Engineer

**Deployment**
- "Launcher, deploy to staging"
- "Push to production"
- "Rollback last deployment"

**Infrastructure**
- "Launcher, check infrastructure health"
- "Scale up database instances"
- "What's the server load?"

**CI/CD**
- "Launcher, trigger build"
- "Check CI pipeline status"
- "Why did the build fail?"

### ATLAS - System Architect

**Architecture Design**
- "Atlas, suggest architecture for user authentication"
- "Design database schema for listings"
- "What's the best caching strategy?"

**Scalability**
- "Atlas, review system scalability"
- "How do we handle 10x traffic?"
- "Suggest microservices architecture"

**Technical Decisions**
- "Atlas, should we use REST or GraphQL?"
- "What database should we choose?"
- "Evaluate Redis vs Memcached"

---

## Advanced Integration Patterns

### 1. Voice-Activated Workflows

Create custom voice commands that trigger multi-agent workflows:

```javascript
// N8N Workflow: "Voice Command Processor"
{
  "command": "full code review",
  "workflow": [
    { "agent": "guardian", "action": "security_audit" },
    { "agent": "codex", "action": "documentation_check" },
    { "agent": "metrics", "action": "performance_analysis" },
    { "agent": "felix", "action": "impact_assessment" }
  ],
  "onComplete": "Generate comprehensive report"
}
```

**Usage:**
```
You: "Run full code review on the payment module"
System: Executes 4-agent workflow, returns consolidated report
```

### 2. Context Preservation

The system remembers context across agent interactions:

```javascript
// Context Manager (N8N Function Node)
const sessionContext = {
  currentFile: "src/auth/login.ts",
  currentProject: "real-estate-ai-platform",
  recentAgents: ["nova", "guardian"],
  conversationHistory: [
    { agent: "nova", action: "generated authentication code" },
    { agent: "guardian", action: "reviewed security" }
  ],
  activeTask: "Implement user authentication"
};

// Agents can access this context for better responses
```

**Example:**
```
You: "Create login function"
NOVA: [Creates login function in current context]

You: "Review it"
GUARDIAN: [Reviews the just-created login function]

You: "Document it"
CODEX: [Documents the login function with context]
```

### 3. Voice-Controlled Git Operations

Integrate with LAUNCHER for voice git commands:

```
You: "Launcher, create branch for user-auth feature"
LAUNCHER: "Created branch: feature/user-auth"

You: "Nova, implement JWT authentication"
NOVA: [Generates code]

You: "Guardian, review changes"
GUARDIAN: [Reviews code]

You: "Launcher, commit with message 'Add JWT auth'"
LAUNCHER: "Committed: Add JWT auth (3 files changed)"

You: "Launcher, create pull request"
LAUNCHER: "PR created: #42 - Add JWT Authentication"
```

### 4. Voice-Activated Testing

Run tests via voice commands:

```
You: "Guardian, run tests for authentication module"
GUARDIAN: "Running tests... 12 passed, 1 failed"

You: "What failed?"
GUARDIAN: "Login timeout test failed - expected 5000ms, got 6200ms"

You: "Nova, fix the timeout issue"
NOVA: [Updates timeout configuration]

You: "Guardian, run tests again"
GUARDIAN: "All 13 tests passed ✓"
```

---

## Setup Instructions

### 1. Verify Agent Endpoints

Test that all agents are accessible:

```bash
# Test all agents
for port in 3200 3201 3202 3204 3205 3206 3207 3211; do
  echo "Testing agent on port $port..."
  curl -s http://10.0.6.17:$port/health || echo "❌ Failed"
done
```

### 2. Configure Agent API Endpoints

Update the N8N workflow with your agent endpoints:

```javascript
// In "Route to Agent" switch node
const agentEndpoints = {
  felix: 'http://10.0.6.17:3200/api/chat',
  codex: 'http://10.0.6.17:3201/api/chat',
  nova: 'http://10.0.6.17:3202/api/chat',
  guardian: 'http://10.0.6.17:3204/api/chat',
  metrics: 'http://10.0.6.17:3205/api/chat',
  sage: 'http://10.0.6.17:3206/api/chat',
  launcher: 'http://10.0.6.17:3207/api/chat',
  atlas: 'http://10.0.6.17:3211/api/chat'
};
```

### 3. Add Agent Authentication (If Needed)

If your agents require authentication:

```javascript
// Add to HTTP Request nodes
headers: {
  'Authorization': 'Bearer {{ $credentials.agentApiKey }}',
  'Content-Type': 'application/json'
}
```

### 4. Enable Agent Context Sharing

Allow agents to share context:

```javascript
// In N8N workflow
const sharedContext = {
  sessionId: generateSessionId(),
  userId: currentUser.id,
  projectPath: '/Users/aldrinsmith/real-estate-ai-automation',
  currentFile: getCurrentFile(),
  gitBranch: getCurrentBranch()
};

// Pass to each agent
agentRequest.context = sharedContext;
```

---

## Best Practices

### 1. Be Specific with Agent Names

❌ "Review the code"  → Ambiguous, might go to wrong agent
✅ "Guardian, review the code" → Clear routing

### 2. Provide Context

❌ "Fix this"  → Agent doesn't know what "this" is
✅ "Nova, fix the authentication timeout in login.ts" → Clear

### 3. Chain Commands Logically

✅ Good flow:
```
1. "Nova, create user component"
2. "Guardian, test the user component"
3. "Codex, document the user component"
4. "Launcher, deploy to staging"
```

### 4. Use Multi-Agent Workflows for Complex Tasks

For complex features, explicitly route through multiple agents:
```
You: "Build complete user authentication system"

System suggests workflow:
1. Atlas - Architecture design
2. Nova - Code implementation
3. Guardian - Security review
4. Codex - Documentation
5. Launcher - Deployment

You: "Confirm"
System: Executes 5-agent workflow
```

---

## Monitoring Agent Performance

Track which agents are used most and optimize accordingly:

```javascript
// N8N Metrics Node
const agentMetrics = {
  felix: { calls: 45, avgResponseTime: 24ms },
  nova: { calls: 89, avgResponseTime: 350ms },
  guardian: { calls: 67, avgResponseTime: 1200ms },
  codex: { calls: 34, avgResponseTime: 180ms },
  metrics: { calls: 12, avgResponseTime: 55ms },
  sage: { calls: 23, avgResponseTime: 290ms },
  launcher: { calls: 56, avgResponseTime: 450ms },
  atlas: { calls: 19, avgResponseTime: 320ms }
};
```

### Performance Optimization Tips

1. **Cache frequent responses** (e.g., project status, common docs)
2. **Batch related requests** (e.g., "test and review" → single workflow)
3. **Use faster agents for quick queries** (METRICS, CODEX)
4. **Reserve slower agents for complex tasks** (GUARDIAN security audits)

---

## Troubleshooting

### Agent Not Responding
```bash
# Check agent status
curl http://10.0.6.17:3200/health

# Restart agent
ssh -p 189 DrakeAdmin@10.0.6.17 "docker restart ai-agent-felix"
```

### Wrong Agent Routing
- Be more explicit with agent name in command
- Check routing keywords in N8N workflow
- Review agent selection logic

### Context Not Preserved
- Verify session management in N8N workflow
- Check Redis connection for state storage
- Review context passing between nodes

---

## Next Steps

1. **Test Each Agent** - Try voice commands for each agent individually
2. **Practice Multi-Agent Workflows** - Test complex workflows involving multiple agents
3. **Customize Routing** - Adjust keywords and routing logic for your workflow
4. **Add Custom Commands** - Create project-specific voice commands
5. **Monitor Performance** - Track agent usage and optimize

---

**Integration Complexity:** Moderate
**Setup Time:** 2-4 hours
**Benefits:** Natural language control of entire development workflow
