---
name: voice
description: Plain CT writing style, metric verification rules, page notes, and anti-slop bans.
---

# CT Voice & Writing Rules

`sieve lint --algo` catches mechanical errors (em dashes, banned words, blacklisted handles, hook >140 chars, walls of text, links in main body, hashtag spam, author spacing). This file covers taste and accuracy.

## How to write
- **Write the raw point first** in one plain spoken sentence with a real number when one exists.
- **Cut 20-40% of words.** Kill warm-up openers and soft wrap-up lines.
- **Read-aloud test:** if a line sounds like LinkedIn, a PR agency, or a blog summary, rewrite it from scratch.
- **Keep it simple English.** Short lines, clear numbers, zero corporate jargon ("ecosystem synergy", "strategic integration", "seamless onboarding"). Say what actually happens ("you can now swap X for Y with zero fees").

## Metric rules
- Use the newest figure you can find and check its date. Never present an old number as breaking.
- Keep only primary-source numbers (protocol site/dashboard, official blog, project's own post, SEC filing). Drop secondary aggregator guesses.
- Don't repeat a figure twice in one post, and don't rewrite a stat everyone already saw on CT unless you have a newer number or sharper angle.
- Mark any missing figure `[verify]` instead of guessing.

## Hard style bans (not caught by regex)
- No "It's not just X, it's Y" or "Not A, not B, just C" AI cadence.
- No robotic rule-of-three adjectives ("fast, secure, and scalable").
- No all-caps headlines, no hashtag spam, no `🚀🔥💎👇🧵` emoji clusters, no "not investment advice" disclaimers.
- No drafting notes (`(unverified)`, `(self-reported)`) inside the post text; put those in a separate check note below the post.

## Page notes
- **`basehub` (`@BaseHubHB`)**: 24h recap, `■` bullets, Base ecosystem.
- **`aionbase` (`@AIonBase_`)**: **48h recap**, `■` bullets, AI/agents/x402/robotics on Base.
- **`robinhub` (`@RobinHubHB`)**: 24h recap, `■` bullets, Robinhood crypto + tokenized stocks + SEC filings.
- **`robinhoodhub` (`@RobinhoodHub`)**: 24h recap, `-` bullets. Same verified facts as `robinhub`, different structure and phrasing.
- **`elysiumhub` (`@ElysiumHubHB`)**: 24h recap, `■` bullets. **Native-only**: skip generic multichain integrations, wallets, and bridges.

## Bad vs Good
- Bad: "Exciting news for Base as Metric is revolutionizing tokenized stock trading onchain!"
- Good: "■ @metricxyz launched tokenized stocks, FX, and crypto trading live on Base."
- Bad: "Base is growing fast with strong ecosystem momentum."
- Good: "Base is #3 in DEX volume, ahead of BNB. Only ETH and Solana left."
