# Sellbird for DNA WEB

Cold outreach to local businesses that need a better Google rating, offering DNA WEB's
free reputation report (then Grow US$49 / Protect US$149/mo).

Sellbird runs on **your own computer** (it uses your signed-in Claude Code CLI and your
mailbox), so run this there, not in a cloud session.

## 1. Install (5 minutes)

```bash
git clone <this repo> && cd agency-ninja-agents/sellbird-dnaweb
./setup.sh            # installs Sellbird in ~/sellbird with this config
```

Needs Python 3.11+ and Claude Pro/Max with `claude login` done.

## 2. Fill in the TODOs in `~/sellbird/sellbird.local.yaml`

| Field | What to put |
|---|---|
| `persona.name`, `offer.meeting_owner` | The person who signs the emails |
| `persona.email` | A mailbox on a **separate sending domain** (e.g. `getdnaweb.com`), never `dnaweb.ai` itself, so cold email can't hurt your main domain |
| `icp.geography` + `geo_coordinates` | Already set to the 56 largest US cities (30 km around each centre). Remove any you don't want |
| `usage.quiet_hours.timezone` | Your timezone |
| `compliance.postal_address` | **Required by US law (CAN-SPAM)**: street address, PO box or virtual mailbox |

## 3. Keys in `~/sellbird/.env` (type them yourself; never paste into a chat)

| Key | Why | Cost |
|---|---|---|
| `GMAIL_CLIENT_ID` / `GMAIL_CLIENT_SECRET`, then `sellbird gmail auth` | Send and read replies (Google Workspace, ~$7/mo) | |
| `DATAFORSEO_LOGIN` / `DATAFORSEO_PASSWORD` | **Needed for ratings.** The free OpenStreetMap source has no star ratings or review counts | ~$0.37 per 1,000 businesses, $1 free credit |
| `REOON_API_KEY` | Verifies addresses; without a verifier nothing is ever sent | 600 free/mo |
| `HUNTER_API_KEY` (optional) | Finds the owner when the website doesn't name them | 25 free/mo |

Warm the new mailbox for 2-4 weeks before sending (`sellbird warmup` checks it).

## 4. Find businesses with weak Google ratings

```bash
cd ~/sellbird && source .venv/bin/activate
sellbird discover --provider dataforseo_listings --estimate      # shows cost first
sellbird discover --provider dataforseo_listings --max-spend 5.00    # a first slice
sellbird discover --provider dataforseo_listings --max-spend 40.00   # full sweep
sellbird dashboard
```

A full sweep of all 56 cities × 14 search phrases is 784 searches, estimated at
**about $38** on DataForSEO. `--max-spend` stops it at the amount you set, so start small.
DataForSEO needs a $50 minimum deposit to go live.

In the dashboard, **Set up → Signals → cohort builder**, build the target list:

- `REVIEW_RATING` between **1.0 and 4.2** → the core "fix my rating" list
- or `REVIEW_RATING` ≥ 4.3 **and** `REVIEW_COUNT` < 50 → "good but invisible" (Grow's QR sign is the fix)
- `UNCLAIMED_LISTING` = yes → bonus: Grow includes Google Business Profile setup

## 5. Check the offer, then run

Dashboard → **Your company → Your offer**: the first email offers *"a free one-page report
comparing your Google rating, reviews and website with your three nearest competitors,
with the first three fixes"*. Adjust the wording, click **Use this offer**.

```bash
sellbird run
```

Every email waits in **Outbound → Waiting for you** until you approve it. Approve a batch or
two by hand before considering autopilot. `sellbird sending pause` stops everything.

## Built-in guardrails (also in `skills/product_knowledge.md`)

The writer is told never to promise review removal (Google decides), never to offer
fake, paid or filtered reviews, to quote ratings as "when I looked", and never to imply
a Google partnership. `dnaweb.ai` is on the do-not-contact list; add existing clients there.
