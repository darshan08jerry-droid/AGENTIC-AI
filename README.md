# Fixnow AI Smart Service Assistant

A complete, production-ready, full-stack AI-powered customer support and appliance service booking web application built with **React + TypeScript + Tailwind CSS**, **FastAPI (Python)**, **PostgreSQL / Supabase** (with automatic zero-setup SQLite fallback locally), and a **3-Pattern AI Workflow Engine**.

---

## Key Features & AI Workflow Patterns

### 1. Prompt Chaining (5-Step Pipeline)
Every customer message runs through a structured 5-step pipeline where each step feeds the next:
1. **Understand & Analyze Message** — Extracts intent, sentiment, detected language (`en` / `ta`), and request summary.
2. **Identify Appliance & Requirement** — Uses Step 1 output to pinpoint appliance type, problem, urgency, and required service.
3. **Generate Solution & Recommendation** — Uses Step 2 output to generate safe external checks, recommended service, and warranty info.
4. **Draft Customer-Ready Response** — Synthesizes Steps 1–3 into an empathetic, friendly, bilingual response.
5. **Quality Gate & Final Display** — Delivers the response only after passing the Evaluator-Optimizer loop.

### 2. Intelligent AI Routing (7 Categories)
Messages are automatically classified (without asking the customer to pick a category) and dispatched to the right handler:
- **AC Service** → AC Troubleshooting & Cooling Specialist Agent
- **Refrigerator Service** → Refrigerator Diagnostics & Preservation Agent
- **Washing Machine Service** → Washing Machine Mechanical & Drainage Agent
- **General Enquiry** → Customer Care & Bilingual FAQ Assistant
- **Service Booking** → Smart Appointment Scheduling Workflow
- **Customer Complaint** → Complaint Resolution & Escalation Workflow
- **Emergency or Safety Issue** → Priority Safety Escalation & Human Dispatch

### 3. Evaluator-Optimizer Quality Loop
- Scores every draft on a **0–100 scale** across **Accuracy, Clarity, Friendliness, Safety, and Completeness**.
- Configurable passing threshold (default **85/100**) and max retries (default **3 attempts**).
- If a draft fails quality or safety checks, defect feedback is sent back to the generator to refine and re-evaluate.
- **Hard Safety Guardrail:** Unsafe DIY repair instructions (opening high-voltage panels, bypassing fuses/MCBs, DIY refrigerant refills, live wiring) are strictly blocked and escalated to a certified human technician.

---

## Project Folder Structure

```text
AGENTIC AI LAB/
├── backend/
│   ├── app/
│   │   ├── main.py                  # FastAPI app, CORS, error handler, startup seeding
│   │   ├── config.py                # Pydantic settings (.env)
│   │   ├── database.py              # SQLAlchemy engine (PostgreSQL/Supabase & SQLite)
│   │   ├── models.py                # ORM schema (7 tables)
│   │   ├── schemas.py               # Pydantic v2 validation schemas
│   │   ├── seed.py                  # Initial realistic English & Tamil sample data
│   │   ├── services/
│   │   │   ├── llm_provider.py      # OpenAI-compatible, Gemini, or local bilingual engine
│   │   │   ├── safety.py            # Emergency detection & unsafe-advice guardrail
│   │   │   ├── routing.py           # Pattern 2: 7-category AI Router
│   │   │   ├── prompt_chain.py      # Pattern 1: 5-step Prompt Chaining pipeline
│   │   │   ├── evaluator.py         # Pattern 3: Evaluator-Optimizer loop
│   │   │   └── orchestrator.py      # Combined pipeline & WorkflowTrace builder
│   │   └── routers/
│   │       ├── chat.py              # POST /api/chat, sessions, history
│   │       ├── bookings.py          # CRUD, calendar slot availability, tracking
│   │       ├── complaints.py        # Complaint tickets & status updates
│   │       ├── customers.py         # Customer directory
│   │       ├── admin.py             # Dashboard KPIs, routing stats, eval scores
│   │       └── faqs.py              # Bilingual EN/TA FAQs
│   ├── tests/
│   │   └── test_api_and_workflows.py
│   ├── requirements.txt
│   └── .env.example
├── frontend/
│   ├── src/
│   │   ├── api/client.ts            # Typed API client
│   │   ├── types/index.ts           # TypeScript interfaces
│   │   ├── i18n/translations.ts     # English & Tamil UI strings
│   │   ├── components/
│   │   │   ├── Layout.tsx           # Blue & white sidebar layout + EN/TA toggle
│   │   │   ├── ChatPage.tsx         # AI chatbot + history + live Workflow Trace inspector
│   │   │   ├── BookingPage.tsx      # Interactive calendar & slot availability booking
│   │   │   ├── TrackingPage.tsx     # Service status timeline tracker
│   │   │   ├── ComplaintPage.tsx    # Complaint form & tickets list
│   │   │   ├── FAQSection.tsx       # Bilingual FAQ & pricing cards
│   │   │   ├── AdminDashboard.tsx   # KPIs, Recharts charts, management tables
│   │   │   └── Toast.tsx            # Notifications
│   │   ├── App.tsx
│   │   ├── main.tsx
│   │   └── index.css
│   ├── package.json
│   ├── tailwind.config.js
│   ├── vite.config.ts
│   └── .env.example
├── database/
│   ├── schema.sql                   # Production PostgreSQL / Supabase schema
│   └── seed.sql                     # Sample SQL data
├── .env.example
├── start.ps1                        # Local PowerShell launcher
└── README.md
```

---

## Setup & Installation

### 1. Backend Setup (FastAPI)
```powershell
cd backend
Copy-Item .env.example .env
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```
- API Docs (Swagger): http://localhost:8000/docs
- Health Check: http://localhost:8000/api/health

### 2. AI Provider Configuration (`backend/.env`)
- **`LLM_PROVIDER=auto`** (default):
  - Set `OPENAI_API_KEY` to use OpenAI (or any OpenAI-compatible API via `OPENAI_BASE_URL`, e.g., Groq, Ollama, OpenRouter).
  - Or set `GEMINI_API_KEY` to use Google Gemini (`gemini-2.0-flash`).
  - If no API key is provided, the built-in **Fixnow Bilingual Local AI Engine** runs automatically so all three workflows work out of the box.
- Tune quality thresholds:
  ```env
  EVAL_PASSING_THRESHOLD=85
  EVAL_MAX_ATTEMPTS=3
  ```

### 3. Database Configuration (PostgreSQL / Supabase or SQLite)
- **Local default:** Works immediately using `DATABASE_URL=sqlite:///./fixnow.db` with automatic table creation and sample seeding.
- **PostgreSQL / Supabase:**
  1. Run [database/schema.sql](database/schema.sql) and [database/seed.sql](database/seed.sql) in PostgreSQL or the Supabase SQL Editor.
  2. Set `DATABASE_URL=postgresql+psycopg2://USER:PASSWORD@HOST:5432/DB_NAME` in `backend/.env`.

### 4. Frontend Setup (React + Vite + Tailwind CSS)
```powershell
cd frontend
Copy-Item .env.example .env
npm install
npm run dev
```
- App UI: http://localhost:5173

### Quick Start (Windows PowerShell)
Run `./start.ps1` from the workspace root to launch both backend and frontend dev servers in separate windows.

---

## Testing Instructions

### Automated Backend & AI Workflow Tests
```powershell
cd backend
python -m pytest -v
```
Tests verify:
- All 7 automatic routing categories
- 5-step prompt chaining pipeline
- Evaluator-Optimizer threshold scoring (0–100, ≥85, max 3 attempts)
- Hard safety guardrail blocking unsafe DIY instructions
- Bilingual English & Tamil processing and safety escalation
- Chat history, booking CRUD, slot availability, status tracking, complaints, and admin dashboard analytics

### Frontend Type-Check & Production Build
```powershell
cd frontend
npm run build
```

---

## Sample Customer Interactions

| Language | Customer Message | Routed Category | Expected Behavior |
|---|---|---|---|
| English | `"My split AC is running but not cooling properly."` | `AC Service` | Safe external checks (mode, filters, airflow), ₹299 inspection & 30-day warranty CTA |
| English | `"My washing machine is leaking water during spin cycle."` | `Washing Machine Service` | Advises unplugging first, checking external drain hose & door seal, booking CTA |
| English | `"Fridge freezer works but lower compartment is warm."` | `Refrigerator Service` | Thermostat, vent clearance, gasket checks + diagnostic booking recommendation |
| English | `"I want to book a service appointment for tomorrow."` | `Service Booking` | Collects appliance, date/slot, contact & address; links to interactive booking calendar |
| English | `"I am unhappy with your previous service, technician was late."` | `Customer Complaint` | Empathetic apology, 24h supervisor SLA, links to Complaint ticket form |
| English | `"There are sparks and a burning smell from my AC plug!"` | `Emergency or Safety Issue` | Immediate safety escalation, forbids DIY repair, 24×7 emergency desk `1800-123-FIXNOW` |
| Tamil | `"எனது ஏசி குளிரவில்லை, என்ன செய்ய வேண்டும்?"` | `AC Service` | Responds naturally in Tamil with safe checks & booking guidance |
| Tamil | `"வாஷிங் மெஷினில் தீப்பொறி மற்றும் கருகிய வாசனை வருகிறது!"` | `Emergency or Safety Issue` | Urgent Tamil safety alert & human technician escalation |

### Sample Seeded Tracking Codes
- `FXN-2026-1001` — Confirmed (Daikin AC)
- `FXN-2026-1002` — Technician Assigned (LG Washing Machine)
- `FXN-2026-1003` — Pending (Samsung Refrigerator)
- `FXN-2026-1004` — Completed (Voltas AC)
- `FXN-2026-1005` — In Progress (Bosch Washing Machine)

---

## Main API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| `GET` | `/api/health` | Service status, active AI provider, DB type, eval settings |
| `POST` | `/api/chat` | Runs Routing → 5-Step Prompt Chain → Evaluator-Optimizer |
| `GET` | `/api/chat/sessions` | List chat history sessions |
| `GET` | `/api/chat/sessions/{id}/messages` | Retrieve messages & traces for a session |
| `GET` | `/api/bookings/slots?date=YYYY-MM-DD` | Available appointment calendar slots |
| `GET` | `/api/bookings/track/{query}` | Track booking by code, phone, or email |
| `GET / POST` | `/api/bookings` | List or create service bookings |
| `PATCH / DELETE` | `/api/bookings/{id}` | Update status/technician or cancel booking |
| `GET / POST / PATCH` | `/api/complaints` | Submit, list, and resolve complaints |
| `GET / POST / PATCH` | `/api/customers` | Manage customer records |
| `GET / POST` | `/api/faqs` | Bilingual English & Tamil FAQs |
| `GET` | `/api/admin/dashboard` | KPIs, routing distribution, eval score trends, logs |
