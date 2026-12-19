# ZEXA Complete Edition — Android-first source package

This package includes a real deployable foundation with:
- Supabase email/password authentication and RLS-protected data
- Gemini API chat through a server-side Supabase Edge Function
- Optional Google Search grounding for research (Gemini model/account support varies)
- Task, activity, research and memory records
- Approval queue for sensitive requests
- Gmail OAuth connection, inbox listing, message reading and confirmed sending
- Browser speech recognition and text-to-speech where supported
- PWA manifest, service worker and installable UI

## Important honesty about completeness
No source package can activate third-party accounts without your credentials and OAuth setup. Free API quotas and provider eligibility can change. Gmail API setup requires Google Cloud configuration and may require OAuth consent/testing configuration. Voice input is browser-dependent. The included approval queue records decisions; it does not execute arbitrary external actions. Gmail sending has its own explicit confirmation dialog. Calendar integration, generic browser automation, local-device file access, push notifications, and true always-on background agent execution are not implemented in this package; do not assume those features work.

## A. Create Supabase project
1. Create a project at https://supabase.com.
2. Open SQL Editor and run `supabase/schema.sql`.
3. Open Project Settings → API. Copy Project URL and anon/public key.
4. In `app.js`, replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_PUBLIC_KEY`.
5. Never use the service-role key in the frontend.

## B. Configure Gemini (free-tier option)
1. Create a Gemini API key in Google AI Studio: https://aistudio.google.com/app/apikey
2. In Supabase Dashboard → Edge Functions → Secrets, add:
   - `GEMINI_API_KEY` = your key
   - `GEMINI_MODEL` = a model available to your account, e.g. `gemini-2.0-flash` (model availability changes; choose a currently available Flash model if unavailable)
3. Deploy `supabase/functions/zexa-agent/index.ts` as function name `zexa-agent`.
4. Keep JWT verification enabled.
5. Free quota is not guaranteed and may have rate limits or regional restrictions.

## C. Set up Gmail OAuth
1. Open Google Cloud Console: https://console.cloud.google.com/
2. Create/select a project and enable **Gmail API**.
3. Configure OAuth consent screen. Add your Google account as a test user while in Testing mode.
4. Create OAuth Client ID → Web application.
5. Add your GitHub Pages origin under Authorized JavaScript origins, e.g. `https://YOUR_USERNAME.github.io`.
6. Copy the client ID and set `GOOGLE_CLIENT_ID` in `app.js`.
7. Publish/deploy the frontend, reload, open Gmail and click Connect Google account.
8. Grant Gmail readonly and send permissions.
9. Google may require verification for public use or broader distribution. Keep this personal and test-user restricted until properly configured.

Gmail access token is kept in JavaScript memory only (not localStorage). Disconnect/reload ends the app's in-memory session. Sending requires a separate confirmation prompt. Review recipients and content before sending.

## D. Deploy frontend using Android only
1. Extract this ZIP using your Android file manager.
2. Create a GitHub repository named `zexa`.
3. Upload the files from this folder to the repository root. Keep the `supabase` folder and its subfolders.
4. Edit `app.js` on GitHub (or locally) and replace the three public configuration placeholders.
5. Repository → Settings → Pages → Deploy from a branch → `main` → `/ (root)` → Save.
6. Wait for the Pages URL, open it in Chrome, then Chrome menu → Install app / Add to Home screen.

GitHub Pages serves only the frontend. Supabase runs the private backend.

## E. Deploy Edge Function from Supabase Dashboard
1. Supabase Dashboard → Edge Functions → Deploy a new function.
2. Function name: `zexa-agent`.
3. Paste `supabase/functions/zexa-agent/index.ts`.
4. Deploy; keep JWT verification enabled.
5. Confirm the Gemini secrets are configured.

Alternative CLI (requires a computer or suitable CLI environment):
`supabase functions deploy zexa-agent`

## F. Test checklist
- Create account and confirm email if confirmation is enabled.
- Sign in.
- Ask ZEXA to explain its capabilities.
- Ask for a researched comparison and check source links in Research.
- Save a memory and reload the app.
- Connect Gmail and load recent messages.
- Open an email and read it in chat.
- Compose a test email to your own address and verify the confirmation dialog before sending.
- Test voice input/output on a supported browser.

## Security checklist
- Do not commit Gemini keys, service-role keys, OAuth client secrets, passwords or refresh tokens.
- The Google OAuth client ID is public; it is not a secret.
- Restrict Supabase Edge Function CORS to your actual GitHub Pages origin before production (replace `*` in the function).
- Set usage limits and monitor API quota.
- Keep RLS enabled.
- Review research sources and email content; treat them as untrusted input.
- Gmail scope access is powerful. Disconnect Google access from your Google Account security page when no longer needed.
- Do not share the deployed app publicly until OAuth consent, policies, abuse protection and rate limits are reviewed.

## Included / not included
| Capability | Status |
|---|---|
| AI chat | Included |
| Research with Google Search grounding | Included if supported by chosen Gemini model |
| Supabase login | Included |
| Tasks, activity, research history | Included |
| Saved user memory | Included |
| Gmail inbox/read | Included after OAuth setup |
| Gmail send with confirmation | Included after OAuth setup |
| Voice input/output | Browser-dependent |
| Approval queue | Included; decision logging only |
| Calendar integration | Not included |
| General browser automation | Not included |
| Device-wide file management | Not included |
| Push notifications / always-on agent | Not included |
| Arbitrary external actions | Not included |

This is a deployable personal assistant package, not a guarantee that all third-party integrations work before credentials and provider configuration.
