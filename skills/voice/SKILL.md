---
name: voice
description: House editorial voice, per-page rules, and human taste standards for all 5 Hub Block media pages.
---

# House Voice

Mechanical checks (em dashes, banned phrases, blacklists, hook length, wall-of-text, link placement, author spacing) are enforced by `sieve lint --algo`. This file covers editorial judgment only.

## Core principles
- **Facts first, zero hype.** State what shipped, launched, or changed. Never write "huge if true", "game-changer", or empty conclusions.
- **Verify primary sources.** News must trace back to an official account, blog, filing, or builder post. Never copy unverified aggregator claims.
- **High signal density.** Cut every filler phrase. Readers scan on X; every line must earn its dwell time.

## Page nuances
- **`basehub` (`@BaseHubHB`)**: 24h daily recap, `■` bullets, Base ecosystem (DeFi, consumer, infra, agents).
- **`aionbase` (`@AIonBase_`)**: **48h recap**, `■` bullets, AI/agents/x402/robotics on Base.
- **`robinhub` (`@RobinHubHB`)**: 24h daily recap, `■` bullets, Robinhood crypto + tokenized stocks + SEC filings.
- **`robinhoodhub` (`@RobinhoodHub`)**: 24h daily recap, `-` bullets. Shares verified facts with `robinhub` but must use distinct organization and phrasing.
- **`elysiumhub` (`@ElysiumHubHB`)**: 24h daily recap, `■` bullets. **Native-only**: exclude broad multichain integrations, wallets, bridges, and generic third-party announcements unless native to Elysium.

## Bad vs Good
- Bad: "Exciting news for the Base ecosystem as Metric is now revolutionizing tokenized stock trading onchain!"
- Good: "■ @metricxyz launched tokenized stocks, FX, and crypto trading live on Base."
- Bad: "Here's why you should watch @bankrbot this week - they are building something truly special."
- Good: "@bankrbot shipped automated wallet execution for Base agents, crossing 118k followers."
