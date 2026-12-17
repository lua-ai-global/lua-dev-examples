![Lua Platform](https://mintcdn.com/luaglobal/NNnbZwzU4fGTYSKM/images/hero.png?w=1100&fit=max&auto=format&n=NNnbZwzU4fGTYSKM&q=85&s=531844b3f145203b48cffa965ae78504)

# Lua Platform Demo Examples

> Production-ready AI agent examples showcasing the Lua Platform capabilities

This repository contains complete, production-ready demo applications built with Lua CLI. Each demo showcases different platform features and real-world use cases.

---

## 🎯 What's Inside

### 1. 🛍️ [E-commerce Shopping Assistant](./lua-shopping-assistant)
**Agent:** Mira  
**Use Case:** Complete online shopping experience

**Features:**
- Product search and catalog browsing
- Shopping cart management
- Checkout and order processing
- Order tracking

**APIs Used:** Lua Platform APIs (Products, Baskets, Orders)

**Perfect for:** E-commerce stores, online retailers, product catalogs

[View Demo →](./lua-shopping-assistant)

---

### 2. 🎧 [Customer Support Agent](./lua-customer-support)
**Agent:** Alex  
**Use Case:** Automated customer support with ticketing

**Features:**
- Knowledge base search (vector similarity)
- Zendesk ticket creation and management
- Ticket status tracking
- **Webhooks** for real-time ticket updates
- **Scheduled jobs** for daily follow-ups

**APIs Used:** Zendesk API + Lua Data API (vector search)

**Perfect for:** Support teams, helpdesks, customer service automation

[View Demo →](./lua-customer-support)

---

### 3. 🏦 [Financial Services Onboarding](./lua-financial-services)
**Agent:** Financial Onboarding Specialist  
**Use Case:** KYC-compliant account opening

**Features:**
- Multi-step onboarding journey
- Identity verification (Stripe Identity)
- Document upload and verification
- Risk assessment and suitability scoring
- **Webhooks** for verification events
- **PreProcessors** for validation
- **PostProcessors** for compliance disclaimers

**APIs Used:** Stripe Identity API + Lua Data API

**Perfect for:** Banks, fintech, financial services, regulated industries

[View Demo →](./lua-financial-services)

---

### 4. 📲 [WhatsApp Flow — OTP](./lua-whatsapp-flow-otp)
**Agent:** Verification Bot
**Use Case:** Send an interactive WhatsApp Flow for secure OTP / verification-code entry

**Features:**
- Sends a `::: flow` block that WhatsApp renders as a CTA button + multi-screen form
- Demonstrates the "tool returns `rawInsights`, agent outputs verbatim" pattern
- Handles the `User completed a WhatsApp Flow. Submitted data: …` follow-up

**APIs Used:** WhatsApp Flows (Meta) — Flow must be published in WhatsApp Manager

**Perfect for:** OTP entry, account verification, anything that benefits from hidden-input form UI

[View Demo →](./lua-whatsapp-flow-otp)

---

### 5. 🏨 [Hotel Booking Agent](./lua-hotel-agent)
**Agent:** Hotel Concierge  
**Use Case:** Hotel reservations and guest services

**Features:**
- Room availability checking
- Reservation creation and management
- Booking modifications and cancellations
- Room service requests
- Confirmation code system

**APIs Used:** Lua Data API

**Perfect for:** Hotels, vacation rentals, hospitality services

[View Demo →](./lua-hotel-agent)

---

### 6. 🔗 [Linear OAuth — an agent that handles OAuth itself](./lua-linear-oauth)
**Agent:** Linear OAuth example
**Use Case:** Link an end user's own Linear account during a conversation

**Features:**
- The agent sends an authorize link and exchanges the code the user pastes back
- Uses the hosted code page at `https://heylua.ai/oauth/code` as the callback URL
- Per-user tokens in a `Data` collection, never returned to the model
- **Scheduled job** that refreshes tokens before they expire
- Asks the user to link again when a token can no longer be refreshed

**APIs Used:** Linear OAuth 2.0 + GraphQL API, Lua Data API

**Perfect for:** Any service where each end user brings their own account (Linear, GitHub, and others)

[View Demo →](./lua-linear-oauth) · [Guide](https://docs.heylua.ai/build/handle-oauth)

---

### 7. 🖥️ [Ops dashboard — an agent with a web app](./lua-apps-ops-dashboard)
**Agent:** Ops dashboard example
**Use Case:** A ticket board the team opens in Lua Workspace or the admin console

**Features:**
- A **web app** on the agent with `defineWebApp`: a Vite + React page and typed routes
- Routes run in the Lua sandbox as the signed-in person, validated with Zod
- Lists, opens and closes tickets in a `Data` collection, recording who did it
- The page calls the routes with `lua.api()` and follows the shell's theme
- Runs locally with `lua apps dev`; goes live with the agent version that pins it

**APIs Used:** Lua Apps (`defineWebApp`, `@lua-ai-global/app-client`), Lua Data API

**Perfect for:** Internal tools and dashboards next to an agent

[View Demo →](./lua-apps-ops-dashboard) · [Guide](https://docs.heylua.ai/build/apps/quickstart)

---

### 8. 🧭 [Decisions triage — typed answers instead of prompts](./lua-decisions-triage)
**Agent:** Sam
**Use Case:** Route every customer message of a small shop to the right team

**Features:**
- `Decisions.ask` in a tool: a refund **odds** question, a team **choice** and a frustration **score**, each answer typed and checked before use
- A **named decision** (`LuaDecision`) run from a webhook, with versions you can publish and roll back from the terminal or the dashboard
- A **pre-processor** that hands clear refund requests to a person before the agent replies
- `DecisionError` handling by code, so a timeout or an outage degrades to "a person will reply"

**APIs Used:** Lua Decisions (`Decisions`, `LuaDecision`), Lua Data API

**Perfect for:** Triage, routing, moderation and any yes-or-no, pick-one or how-much question in code

[View Demo →](./lua-decisions-triage) · [Guide](https://docs.heylua.ai/reference/sdk/decisions)

---

### 9. 📒 [Shared Data — two agents, one price book](./lua-shared-data)
**Agents:** Pricing Desk (writer) and Sales Assistant (reader)
**Use Case:** One agent maintains reference data that other agents of the same organization read

**Features:**
- `Data.shared(name)`: the `Data` methods on a collection shared across agents of one organization
- An org admin names which agents may read and which may write, through the admin API
- Exact lookups with a declared index and vector search over the shared entries
- Error handling by code: `shared_data_forbidden`, `shared_data_test_session_write_refused`, `shared_data_unavailable_offline`

**APIs Used:** Lua Data API (`Data.shared`), organization admin API

**Perfect for:** Price books, catalogs, policies and any reference data several agents need

[View Demo →](./lua-shared-data) · [Guide](https://docs.heylua.ai/reference/sdk/data)

---

### 10. 🌐 [Browser Agent — pages, approvals, files and saved logins](./lua-browser-agent)
**Agent:** Web helper
**Use Case:** Read and work web pages in a real browser, on public demo sites that need no accounts

**Features:**
- Three named browsers (`LuaBrowser`) with their own rules: read-only, holds anything that submits, and files on
- Every way in: `Browser.read` for one page, the step-by-step commands for known clicks, `Browser.execute` for a task in plain words
- Every `stopReason` handled, including `confirmation_required` approved from the user's next message with `Browser.confirm`
- `download`, `pdf` and `upload`, with the malware scan that holds a new file back
- A **saved login**: `Secrets.request({ kind: 'browser-login' })` and `Browser.execute({ credentials })`, so the agent never sees a password
- A **scheduled job** that reads a page with the cloud browser every morning

**APIs Used:** Lua Browser (`Browser`, `LuaBrowser`), Lua Secrets (browser logins), Lua Data API

**Perfect for:** Supplier portals, price and stock checks, dashboards behind a sign-in, anything with no API

[View Demo →](./lua-browser-agent) · [Guide](https://docs.heylua.ai/build/use-the-browser)

---

## 🚀 Quick Start

### Prerequisites

```bash
# Install Lua CLI globally
npm install -g lua-cli

# Or use npx
npx lua-cli --version
```

### Try a Demo

```bash
# 1. Navigate to any demo
cd lua-shopping-assistant

# 2. Install dependencies
npm install

# 3. Test tools interactively
lua test

# 4. Start development mode (chat interface)
lua dev

# 5. Push to server
lua push

# 6. Deploy to production
lua deploy
```

---

## 🆕 What's New in v3.0.0

All demos have been updated to use the **latest Lua CLI v3.0.0 patterns**:

### 1. **Unified Agent Configuration**
```typescript
export const agent = new LuaAgent({
  name: "agent-name",
  persona: `Detailed personality and behavior guidelines...`,
  skills: [mySkill],
  webhooks: [myWebhook],        // NEW in v3.0.0
  jobs: [myScheduledJob],        // NEW in v3.0.0
  preProcessors: [validator],    // NEW in v3.0.0
  postProcessors: [formatter]    // NEW in v3.0.0
});
```

### 2. **Webhooks** (Customer Support, Financial Services)
React to external events in real-time:
```typescript
const webhook = new LuaWebhook({
  name: 'zendesk-webhook',
  execute: async (event) => {
    // Handle external events
    await User.send([{ type: 'text', text: 'Event received!' }]);
  }
});
```

### 3. **Scheduled Jobs** (Customer Support)
Automate recurring tasks:
```typescript
const job = new LuaJob({
  name: 'daily-followup',
  schedule: { type: 'cron', expression: '0 10 * * *' },
  execute: async (job) => {
    // Run daily at 10 AM
  }
});
```

### 4. **PreProcessors & PostProcessors** (Financial Services)
Process messages before/after AI handling:
```typescript
const preProcessor = new PreProcessor({
  execute: async (message, user) => {
    // Validate before processing
    return { block: false };
  }
});

const postProcessor = new PostProcessor({
  execute: async (user, message, response, channel) => {
    // Add disclaimers, format output
    return { modifiedResponse: response + "\n\nDisclaimer..." };
  }
});
```

---

## 📚 Feature Comparison

| Feature | Shopping | Support | Financial | Hotel |
|---------|----------|---------|-----------|-------|
| **Platform APIs** | ✅ Products, Baskets, Orders | ✅ Data (vector) | ✅ Data | ✅ Data |
| **External APIs** | ❌ | ✅ Zendesk | ✅ Stripe Identity | ❌ |
| **Webhooks** | ❌ | ✅ Ticket updates | ✅ Verification | ❌ |
| **Scheduled Jobs** | ❌ | ✅ Daily follow-ups | ❌ | ❌ |
| **PreProcessors** | ❌ | ❌ | ✅ Validation | ❌ |
| **PostProcessors** | ❌ | ❌ | ✅ Disclaimers | ❌ |
| **Vector Search** | ❌ | ✅ Knowledge base | ❌ | ❌ |
| **Multi-Step Flow** | ✅ Cart → Checkout | ❌ | ✅ 7-step onboarding | ✅ Book → Confirm |
| **Complexity** | Basic | Intermediate | Advanced | Basic |

---

## 🛠️ Technology Stack

All demos use:
- **TypeScript** - Full type safety
- **Zod** - Schema validation
- **Lua CLI 3.6.6** - Latest version
- **Node.js** - Runtime environment

Additional integrations:
- **Zendesk API** (Customer Support)
- **Stripe Identity API** (Financial Services)
- **OpenAI** (Embeddings for vector search)
- **Pinecone** (Vector database)

---

## 📖 Learning Path

### Beginner: Start Here
1. **Hotel Booking Agent** - Simplest demo, basic CRUD operations
2. **Shopping Assistant** - Platform APIs, multi-tool workflows

### Intermediate: Level Up
3. **Customer Support** - External APIs, webhooks, scheduled jobs, vector search

### Advanced: Deep Dive
4. **Financial Services** - Complex multi-step flows, compliance, pre/post processors

---

## 🎨 Customization Guide

Each demo is designed to be easily customized:

### Use As-Is
Deploy directly for quick prototyping

### Modify for Your Domain
- Change tool descriptions
- Update data schemas
- Adjust persona and behavior
- Add/remove tools

### Mix and Match
Combine tools from different demos:
```typescript
import { SearchProductsTool } from '../lua-shopping-assistant/tools/EcommerceTool';
import { SearchKnowledgeBaseTool } from '../lua-customer-support/tools/SupportTools';

const hybridSkill = new LuaSkill({
  tools: [
    new SearchProductsTool(),
    new SearchKnowledgeBaseTool()
  ]
});
```

---

## 📁 Repository Structure

```
lua-dev-examples/
├── lua-shopping-assistant/       # E-commerce demo
│   ├── src/
│   │   ├── index.ts             # Agent configuration
│   │   └── tools/
│   │       └── EcommerceTool.ts # 7 shopping tools
│   ├── lua.skill.yaml
│   ├── package.json
│   └── README.md
│
├── lua-customer-support/         # Support automation demo
│   ├── src/
│   │   ├── index.ts             # Agent with webhooks & jobs
│   │   └── tools/
│   │       └── SupportTools.ts  # 4 support tools
│   ├── lua.skill.yaml
│   └── README.md
│
├── lua-financial-services/       # KYC onboarding demo
│   ├── src/
│   │   ├── index.ts             # Agent with pre/post processors
│   │   └── tools/
│   │       └── FinancialOnboardingTools.ts  # 7 onboarding tools
│   ├── lua.skill.yaml
│   └── README.md
│
├── lua-hotel-agent/              # Hotel booking demo
│   ├── src/
│   │   ├── index.ts             # Simple agent configuration
│   │   └── tools/
│   │       └── HotelTool.ts     # 5 hotel tools
│   ├── lua.skill.yaml
│   └── README.md
│
├── lua-linear-oauth/             # OAuth handled by the agent
│   ├── src/
│   │   ├── index.ts             # Agent with the skill and the keep-alive job
│   │   ├── lib/linear-oauth.ts  # Link, exchange, refresh, storage
│   │   ├── skills/              # 4 tools: connect, finish, list teams, disconnect
│   │   └── jobs/                # Token keep-alive job
│   └── README.md
│
├── lua-apps-ops-dashboard/       # Agent with a web app
│   ├── src/
│   │   ├── index.ts             # Agent with webApps
│   │   └── apps/ops-dashboard/
│   │       ├── app.ts           # defineWebApp: 3 typed routes over Data
│   │       └── web/             # Vite + React page
│   └── README.md
│
└── README.md                      # This file
```

---

## 🧪 Testing

Each demo includes comprehensive testing:

### Interactive Tool Testing
```bash
cd lua-shopping-assistant
lua test
```
Test each tool individually with interactive prompts.

### Chat Interface Testing
```bash
lua dev
```
Opens browser-based chat interface at `http://localhost:3000`

### Production Testing
```bash
lua push    # Deploy to staging
# Test in production environment
lua deploy  # Promote to production
```

---

## 🔐 Environment Variables

Some demos require API keys. Create a `.env` file:

### Customer Support
```bash
ZENDESK_API_KEY=your_zendesk_key
ZENDESK_SUBDOMAIN=your_company
ZENDESK_EMAIL=support@yourcompany.com
```

### Financial Services
```bash
STRIPE_SECRET_KEY=sk_test_...
STRIPE_WEBHOOK_SECRET=whsec_...
BANKING_API_KEY=your_banking_api_key
```

**Security Note:** Never commit `.env` files to version control. All demos include `.env` in `.gitignore`.

---

## 📊 Use Case Matrix

| Industry | Recommended Demo | Why |
|----------|-----------------|-----|
| **E-commerce** | Shopping Assistant | Product catalog, cart, checkout flow |
| **SaaS** | Customer Support | Knowledge base, ticketing, automation |
| **Banking** | Financial Services | KYC compliance, identity verification |
| **Hospitality** | Hotel Agent | Reservations, bookings, guest services |
| **Healthcare** | Financial Services | Patient onboarding, compliance |
| **Insurance** | Financial Services | Policy application, risk assessment |
| **Real Estate** | Hotel Agent | Property viewing, bookings |
| **Education** | Customer Support | Student support, FAQ automation |

---

## 🎯 Key Concepts Demonstrated

### 1. Platform APIs
- **Products API** - Catalog management
- **Baskets API** - Shopping cart operations
- **Orders API** - Order processing
- **Data API** - Custom data with vector search
- **User API** - User management

### 2. External Integrations
- **REST APIs** - Zendesk, Stripe Identity
- **Webhooks** - Real-time event handling
- **Authentication** - API key management
- **Error Handling** - Graceful degradation

### 3. Advanced Patterns
- **Multi-step workflows** - Guided journeys
- **State management** - Application tracking
- **Vector search** - Semantic similarity
- **Scheduled automation** - Cron jobs
- **Message processing** - Pre/post processors

### 4. Best Practices
- **Type safety** - Full TypeScript
- **Schema validation** - Zod schemas
- **Error handling** - Try/catch patterns
- **Security** - Environment variables
- **Documentation** - Comprehensive READMEs

---

## 💡 Tips & Best Practices

### 1. Start Simple
Begin with Hotel or Shopping demos, then progress to more complex ones.

### 2. Test Thoroughly
Use `lua test` and `lua dev` extensively before deploying.

### 3. Customize Gradually
Make small changes, test frequently, iterate.

### 4. Read the Code
All tools are well-commented and production-ready. Learn by reading!

### 5. Use Vector Search
For any searchable content (FAQs, docs, products), use `Data.search()`.

### 6. Handle Errors Gracefully
All demos show proper error handling patterns.

---

## 🚀 Deployment

### Development
```bash
lua dev          # Local development with hot reload
```

### Staging
```bash
lua push         # Deploy to staging environment
```

### Production
```bash
lua deploy       # Promote to production
```

### Monitoring
Check your Lua Platform dashboard for:
- Agent analytics
- Tool usage statistics
- Error logs
- User conversations

---

## 📚 Additional Resources

### Documentation
- [Lua Platform Docs](https://docs.heylua.ai)
- [API Reference](https://docs.heylua.ai/api)
- [CLI Guide](https://docs.heylua.ai/cli)

### Support
- GitHub Issues: Report bugs or request features
- Email: support@lua.ai
- Community: [Discord Server](https://discord.gg/lua)

### Video Tutorials
- Getting Started with Lua Platform
- Building Your First Agent
- Advanced Patterns & Best Practices

---

## 🤝 Contributing

Found a bug? Have an improvement? Contributions are welcome!

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

---

## 📄 License

All demos are provided as examples for learning and customization. Modify freely for your use case.

---

## 🎉 Get Started Now!

Choose a demo that matches your use case:

```bash
# E-commerce
cd lua-shopping-assistant && lua dev

# Customer Support
cd lua-customer-support && lua dev

# Financial Services
cd lua-financial-services && lua dev

# Hotel Booking
cd lua-hotel-agent && lua dev
```

**Build something amazing with Lua Platform! 🚀**

---

<p align="center">
  <strong>Questions?</strong> Check the individual demo READMEs or visit <a href="https://docs.heylua.ai">docs.heylua.ai</a>
</p>

