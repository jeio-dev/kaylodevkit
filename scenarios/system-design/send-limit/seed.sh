mkdir -p sources billing
cat > billing/plan.toml <<'EOF_X'
[postwren]
plan = "Starter"
api_version = "2025-06"
EOF_X
cat > sources/postwren-limits.md <<'EOF_X'
# Sending limits (saved from the Postwren docs, 2026-09-14, API version 2025-06)

Each plan has a sending rate, counted per rolling minute and per account.

| Plan | Messages per minute | Messages per day |
|---|---|---|
| Starter | 120 | 10,000 |
| Growth | 600 | 100,000 |
| Scale | 3,000 | 1,000,000 |

Requests over the rate get a 429 response with a Retry-After header. A 429 does not count toward the daily total. Bursts are not allowed: the rate is enforced per second as one sixtieth of the per-minute figure.
EOF_X
cat > sources/forum-thread.md <<'EOF_X'
# "Bursts on Starter?" (forum thread, saved 2026-10-30)

> **mira_k**: We send about 2,000 at once at 8am and it just works on Starter, no 429s at all. The limit is per minute, so a burst is fine.
>
> **dev-tom**: Same here, since last spring.
>
> **mira_k**: (edit, 2026-10-02) Started getting 429s from this week. No idea why.
EOF_X
