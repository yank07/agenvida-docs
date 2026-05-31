Password set. The test user credentials are now:

Username: testuser
Email: test@test.com
Password: testpass123

# Agenvida — Product Overview
### *Agenda tu vida*

---

## What is Agenvida?

Agenvida is a personal habit tracker built around one core idea: **your life is organized around the relationships that matter most**. Instead of a generic to-do list or a habit tracker by categories, Agenvida helps users define monthly intentions (*propósitos*) connected to four key areas of life — and track daily follow-through with simple, friction-free check-ins.

The original application launched years ago as a hybrid mobile app (Ionic/AngularJS). This new version is a complete rebuild: a modern REST API backend and a native mobile app for iOS and Android.

---

## The Four Pillars (Vinculaciones)

Every propósito a user creates is linked to one of four default areas of life — what the app calls **vinculaciones**:

| Vinculación | What it means |
|---|---|
| **Con Dios** | Spiritual life, prayer, faith practices |
| **Con los Demás** | Relationships with family, friends, community |
| **Conmigo mismo** | Personal development, health, self-care |
| **Con la naturaleza** | Connection to the environment, physical world |

Users can also create **their own custom vinculaciones** if these four don't fully cover their life.

---

## Features Built (v1.0)

### Authentication
- **Register**: New users sign up with name, username, email, and password.
- **Login**: Secure JWT-based authentication with automatic token refresh.
- **Session persistence**: Stays logged in across app restarts.
- **Logout**: Invalidates the session on the server side.

### User Profile
- Each user has a profile with personal goal fields: *ideal personal*, *reafirmar*, *liberar*, *adquirir* — fields designed for deeper life reflection. Editable via API (UI screen pending).
- Country and language preferences.

### Propósitos (Monthly Goals)
- Users create **monthly intentions** linked to a vinculación.
- Each propósito belongs to a specific month (e.g., "May 2026").
- Navigate forward and backward between months.
- Create new propósitos via a bottom-sheet modal — choose the text and the vinculación.
- Delete propósitos you no longer need.

### Vinculaciones (Custom Categories)
- The 4 default vinculaciones are always available to every user.
- Users can add their own custom vinculaciones (e.g., "With my business", "Creative work").
- Custom vinculaciones can be deleted; defaults cannot.

### Marcación Diaria (Daily Check-in) — "Hoy" Tab
- Every day, users see their current month's propósitos.
- For each propósito, they mark their **compliance level**: 0% / 25% / 50% / 75% / 100%.
- Saving is instant — one tap, no submit button.
- The date refreshes automatically each day.
- Pull-to-refresh to reload.

### Vista Semana (Weekly View)
- Grid showing the current week (Monday–Sunday) across the top.
- Each propósito is a row; each day is a column.
- Cells are **color-coded** by compliance: red (0%), yellow (25–50%), light green (75%), green (100%), gray (not yet marked).
- Navigate to previous/next weeks.
- Color legend at the bottom.

### Vista Mes (Monthly Calendar)
- Full calendar grid for the selected month.
- Each day cell is colored by the **average compliance** across all propósitos that day.
- Today is highlighted with a blue border.
- Navigate between months.
- Shows a monthly average summary card at the top.

### Reportes (Analytics Dashboard)
- **Three KPIs** at the top: monthly average %, current streak (consecutive days ≥50%), days with recorded data.
- **Bar chart by vinculación**: shows which life area is getting the most attention.
- **Bar chart by propósito**: ranks every propósito by average compliance (best to worst).
- **Daily sparkline**: bar chart showing compliance trend across every day of the month.
- Navigate between months to review past performance.

### Content — Oraciones
- A library of prayers/reflections managed by admins.
- Available via API (UI screen pending).

---

## How a User's Day Works

```
Morning → Open app → "Hoy" tab → See today's propósitos
          → Tap compliance levels for each one (0–100%)
          → Done in under 60 seconds

Evening → Optional: review the day, adjust any marcaciones

Weekly  → "Semana" tab → Review the week at a glance
          → Notice which propósitos are lagging

Monthly → "Mes" tab → See the full month as a calendar
          → "Reportes" tab → Read the analytics, celebrate streaks
          → "Propósitos" tab → Add/remove propósitos for next month
```

---

## What's Working Right Now

| Area | Status |
|---|---|
| Backend API (Django + REST) | ✅ Running locally |
| Authentication (JWT) | ✅ Fully functional |
| Propósitos CRUD | ✅ Fully functional |
| Vinculaciones (default + custom) | ✅ Fully functional |
| Marcaciones (daily tracking) | ✅ Fully functional |
| Mobile app (React Native + Expo) | ✅ Running locally (web + native) |
| Hoy screen | ✅ Complete |
| Propósitos screen | ✅ Complete |
| Semana screen | ✅ Complete |
| Mes screen | ✅ Complete |
| Reportes screen | ✅ Complete |
| User Profile screen | ⚠️ API ready, UI missing |
| Oraciones screen | ⚠️ API ready, UI missing |
| Push notifications | ❌ Not started |
| Onboarding flow | ❌ Not started |
| Password reset | ⚠️ API ready (dj-rest-auth), UI missing |
| Social login (Facebook) | ⚠️ API configured, not tested |

---

## Folder Structure

```
Agenvida/
├── agenvida-api/        → Backend: Django REST API (Python)
├── agenvida-mobile/     → Frontend: React Native + Expo (TypeScript)
├── Brand Guideline/     → Brand assets and design guidelines
├── Logos/               → Logo files and brand manual
└── Legacy/
    ├── agenvida/        → Original Django backend (2015, retired)
    └── MobileAgenvida/  → Original Ionic/AngularJS app (2015, retired)
```

---

## Tech Stack (for reference)

**Backend (agenvida-api)**
- Python 3.14 / Django 5.1
- Django REST Framework + SimpleJWT
- dj-rest-auth + django-allauth (auth + social login)
- SQLite (dev) → PostgreSQL (production)
- TinyMCE (rich text for content)

**Mobile (agenvida-mobile)**
- React Native 0.85 / Expo 56
- Expo Router (file-based navigation)
- TypeScript
- Axios (API calls)
- expo-secure-store (token storage on native) / localStorage (web)

---

## Next Steps to Launch

### Phase 1 — Complete the Core (2–3 weeks)

1. **User Profile screen** — Let users edit their *ideal personal*, *reafirmar*, *liberar*, *adquirir* fields. These are central to the product philosophy and currently not accessible in the mobile UI.

2. **Password reset flow** — The API supports it (email-based), but there's no UI. Critical for production: users will forget their passwords.

3. **Oraciones screen** — The content library exists in the backend. Build a simple list + detail screen in the mobile app. This is a key differentiator vs. generic habit trackers.

4. **Onboarding** — A 3–4 screen intro for new users explaining the 4 vinculaciones and how the app works. First-time users currently see an empty screen with no context.

### Phase 2 — Production Infrastructure (1–2 weeks)

5. **Database** — Migrate from SQLite to PostgreSQL. Required for production.

6. **Deploy the API** — Host the Django backend on Railway, Render, or Heroku. Set up environment variables, domain, SSL.

7. **Environment config** — Point the mobile app at the production API URL. Right now it points to localhost.

8. **Data migration** — Import users and data from the legacy app using the `migration_tools` module already in the project.

### Phase 3 — App Store Submission (1–2 weeks)

9. **App icons and splash screen** — Replace the placeholder assets with the real Agenvida logo and brand colors.

10. **Build for iOS** — Run `eas build --platform ios`, configure Apple Developer account, submit to TestFlight first.

11. **Build for Android** — Run `eas build --platform android`, test on Google Play internal track.

12. **App Store metadata** — Screenshots, description, keywords, privacy policy URL.

### Phase 4 — Growth Features (post-launch)

13. **Push notifications** — Daily reminder at a user-defined time: "Don't forget to mark your propósitos today." This is the #1 retention driver for habit trackers.

14. **Weekly summary notification** — A Sunday evening push: "You completed X% of your propósitos this week. Your best area: Con Dios."

15. **Propósito templates** — Suggested propósitos per vinculación to help new users get started faster. ("Pray for 10 minutes", "Call a friend", "Exercise 3x this week")

16. **Share / export** — Let users export their monthly report as an image or PDF to share with an accountability partner, coach, or spiritual director.

17. **Contrato Pedagógico** — The legacy app had this feature: a formal personal commitment users write at the start of the month. Worth bringing back.

18. **Reporte mensual por email** — Auto-send a monthly summary email at the end of each month. The legacy app had this and users valued it.

---

## Key Decisions Still Open

| Decision | Options | Recommendation |
|---|---|---|
| Monetization | Free / Freemium / Subscription | Start free, add Premium (advanced reports, templates) at $2.99/mo |
| Backend hosting | Railway / Render / AWS / Heroku | Railway or Render for simplicity |
| Analytics | None / Mixpanel / PostHog | PostHog (open source, free tier) |
| Support | Email only / In-app chat | Email for v1, add in-app later |
| Languages | Spanish only / Multilingual | Spanish-first, English as v2 |

---

## What Makes Agenvida Different

Most habit trackers (Streaks, Habitify, Daylio) are **task-oriented**: you track whether you did a thing or not. Agenvida is **intention-oriented**: the question is not "did you meditate?" but "how fully did you live your commitment to yourself today?"

The four vinculaciones give life a **relational structure** that resonates with users who have a spiritual or holistic worldview. The compliance slider (0–100%) is more honest than a binary checkbox — life is rarely all-or-nothing.

The original app had active users for years with zero marketing, zero budget, running on legacy technology. The demand is proven. This rebuild gives it the foundation to grow.

---

*Document last updated: May 30, 2026*
*Author: Product Team*
