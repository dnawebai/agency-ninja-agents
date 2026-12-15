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

## 3. The $0 setup

Everything below has a free tier with no card. The only thing you already pay for is
your Claude Pro/Max plan.

| Job | Free option | Free allowance | Key in `~/sellbird/.env` |
|---|---|---|---|
| Find businesses **with Google ratings** | DataForSEO Google Maps | $1 sign-up credit ≈ 500 searches × up to 100 businesses | `DATAFORSEO_LOGIN`, `DATAFORSEO_PASSWORD` |
| Backup, also with ratings | Scavio Google Maps | 50 credits ≈ 1,000 businesses | `SCAVIO_API_KEY` |
| Unlimited, but **no ratings** | OpenStreetMap | unlimited, no key | (none) |
| Verify email addresses | Reoon | 600 checks/month | `REOON_API_KEY` |
| Find the owner when the site doesn't say | Hunter | 25 searches/month | `HUNTER_API_KEY` |
| Send and read replies | A free Gmail account + a free Google Cloud OAuth client, then `sellbird gmail auth` | ~20-30 emails/day is safe | `GMAIL_CLIENT_ID`, `GMAIL_CLIENT_SECRET` |
| Warm up the mailbox | Sellbird's built-in ramp: set `channels.email.warmup.start_date` to the day you create the mailbox | free | (none) |
| Cold-email law check (optional) | Precleared | 10 checks/day without a key | (none) |

Type keys into `.env` yourself; never paste them into a chat.

Free trade-offs: a free `@gmail.com` address lands in spam more often than a mailbox on its
own domain, and Google may lock it if you push volume, so keep `max_daily_sends` around 20-30.
Reoon's 600 checks a month is the real ceiling: about 600 people a month.

## 4. Find businesses with weak Google ratings, for free

```bash
cd ~/sellbird && source .venv/bin/activate
sellbird discover --provider dataforseo_maps --estimate               # all 56 cities ≈ $1.57
sellbird discover --provider dataforseo_maps --max-spend 1.00          # spends only the free $1
```

`--max-spend 1.00` stops at the free credit: about 500 of the 784 searches, which is still
tens of thousands of businesses with their star rating and review count. That's far more than
600 verified emails a month can reach. For the cities it didn't reach, run them later with
`--city "Seattle, WA;Denver, CO"`.

If DataForSEO won't run live searches on the trial credit, use the other two:

```bash
sellbird discover --provider scavio_maps --max-spend 0.50              # ~1,000 businesses, rated
sellbird discover --provider osm                                       # unlimited, no ratings
```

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
