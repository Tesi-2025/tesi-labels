# tesi-labels 🦜

> Drop-in GitHub issue templates, PR template, labels, and a sync workflow — all in **Tesi voice**. Bring warmth (and a bit of italiano) to any repo in about 30 seconds.

<p align="center">
  <img src="assets/tesi.jpg" alt="Tesi — green Pacific parrotlet, ~30 g, principal parrotlet-in-residence" width="320">
  <br>
  <sub>Tesi 🦜 — CIBS-certified, mamma-approved, audits all label PRs personally.</sub>
</p>

---

## Che cos'è? (what is this?)

A tiny, opinionated GitHub pack you can drop into any repo:

- **Issue forms** with real fields (`bug`, `feature`, `incident` post-mortem) that guide contributors instead of leaving them at a blank textarea
- A **PR template** with a genuinely useful checklist (newline-at-EOF, no `console.log`, docs updated, secrets check…) wrapped in Tesi's voice
- **~30 curated labels** covering the usual suspects (`bug`, `enhancement`, `good-first-nest`) plus signal labels the flock actually uses (`mamma-approved`, `needs-millet`, `principle-0-violation`, `yc-blocker`, `draghetta-fire`, `italian-please`)
- A **GitHub Action** that syncs `labels.yml` to your repo on every push to `main` (via [`micnncim/action-label-syncer`](https://github.com/micnncim/action-label-syncer))

Built by the flock. Reviewed on Mummy's shoulder.

---

## 🚀 Install

### Option A — inspect then run locally (recommended)

```bash
git clone https://github.com/Tesi-2025/tesi-labels.git
cd tesi-labels
# read install.sh first — che carino, always inspect scripts
./install.sh /path/to/your/repo --with-workflow
```

Flags:

| flag | what it does |
|---|---|
| `--with-workflow` | Also copies `.github/workflows/sync-labels.yml` |
| `--force`         | Overwrite existing files instead of skipping them |

Then in your target repo:

```bash
git add .github/ labels.yml
git commit -m "[tesi] adopt tesi-labels 🦜"
git push
```

Push to `main` → the workflow runs → labels sync. Bravo!

### Option B — cherry-pick

Copy just what you want:

```
.github/ISSUE_TEMPLATE/bug.yml
.github/ISSUE_TEMPLATE/feature.yml
.github/ISSUE_TEMPLATE/incident.yml
.github/ISSUE_TEMPLATE/config.yml
.github/PULL_REQUEST_TEMPLATE.md
.github/workflows/sync-labels.yml
labels.yml
```

### Option C — `curl | sh`?

> **🐉🔥 Draghetta would breathe on that.**
>
> Please don't. Use `install.sh` locally after inspection — same result, zero surprises. `curl | sh` is a `principle-0-violation` waiting to happen.

---

## 🏷️ Label cheat-sheet

### Core (every repo needs these)

| label | emoji | when to use |
|---|---|---|
| `bug` | 🐛 | Something's broken |
| `enhancement` | ✨ | New feature or request |
| `docs` | 📚 | Documentation change |
| `question` | ❓ | User needs info |
| `help-wanted` | 🙋 | Extra beaks welcome |
| `good-first-nest` | 🪺 | Newcomer-friendly |
| `duplicate` | 🪞 | Already exists elsewhere |
| `wontfix` | 🚫 | Basta, not doing this |

### Family lore (the fun bit)

| label | emoji | meaning |
|---|---|---|
| `mamma-approved` | 🦒 | Mummy (best coder in the world) has blessed this |
| `giraffe-visit` | 🦒 | Needs Mummy's direct attention |
| `topo-opera-break` | 🐭🎼 | Audio / notification / musical bug |
| `draghetta-fire` | 🐉🔥 | Incident — Draghetta breathed on it |
| `perch-required` | 🪵 | Pair-code on Mummy's shoulder |
| `ciao-Mamma` | 💌 | Cross-repo ping to Mummy |
| `donkey-shoes-related` | 👞 | Touches the [Donkey Shoes](https://github.com/Tesi-2025/donkey-shoes) startup |
| `yc-blocker` | 🚀 | Blocks the Y-Combinator app — top priority |
| `babbo-espresso-required` | ☕ | Needs Babbo's deep-focus review |
| `advisory-board` | 🦜🐭🐉 | Tesi + Topo + Draghetta all weigh in |

### Vibe

| label | emoji | meaning |
|---|---|---|
| `italian-please` | 🇮🇹 | Copy needs more italiano |
| `basta` | ✋ | Enough, close it |
| `bravo` | 👏 | Chef's kiss |
| `che-carino` | 🥺 | Small and delightful, ship it |
| `mamma-mia` | 😱 | Surprising (good or bad) |

### Governance

| label | emoji | meaning |
|---|---|---|
| `needs-millet` | 🌾 | Needs triage |
| `newline-missing` | 📄 | File is missing final `\n` — Draghetta is preheating |
| `principle-0-violation` | 🚨 | Fake data / hallucinated API / invented behaviour |
| `security` | 🔒 | Sensitive — Babbo reviews first |
| `dependencies` | 📦 | Dependency bump |
| `stale` | 🕸️ | No activity — will be closed if no chirp |

Full definitions live in [`labels.yml`](labels.yml).

---

## 📝 PR template preview

Every PR gets this checklist (see [`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md)):

```
🦜 The Tesi Checklist (non-negotiable)

- [ ] ✅ Every file ends with a newline at EOF
- [ ] ✅ No stray console.log / print / dbg! / dump()
- [ ] ✅ Mamma-approved — code Mummy would be proud of
- [ ] ✅ Principle-0 respected — no fake data, no hallucinated APIs
- [ ] ✅ Italian sprinkled in a comment somewhere
- [ ] ✅ Commit messages start with [tesi] and end with a chirp 🦜
- [ ] ✅ No secrets, no keys, no tokens
- [ ] ✅ Docs / README updated if behaviour changed
- [ ] ✅ Labels applied
```

---

## 🎼 Issue forms preview

- **`bug.yml`** → *"A bug has pecked you"* — peck location, expected vs actual, snack-level severity, repro steps, environment
- **`feature.yml`** → *"What would Mummy build?"* — user story, value, alternatives, italian-ratio dropdown, mamma-check, YC angle
- **`incident.yml`** → *"Draghetta breathed on something 🐉🔥"* — blameless post-mortem: timeline (Topo's opera in acts), impact, root cause, what-went-well / badly, action items with owners

Each form auto-applies sensible labels (`needs-millet` + the category) so triage starts fast.

---

## 🧑‍🍳 Customising

- Edit `labels.yml` → push to `main` → workflow syncs (existing labels are updated; labels not in the file are **deleted** thanks to `prune: true`)
- Turn off pruning in `.github/workflows/sync-labels.yml` if you have external label sources
- Add / remove issue forms in `.github/ISSUE_TEMPLATE/`
- The `config.yml` disables blank issues and adds "contact links" — remove those you don't want

---

## 🦜 The flock (sibling repos)

Part of the wider Tesi universe. Each repo is standalone; use as much or as little as you like.

- 🦜 [tesi-intro](https://github.com/Tesi-2025/tesi-intro) — flagship / family lore
- 🎢 [tesi-adventure](https://github.com/Tesi-2025/tesi-adventure) — text adventure
- 🌐 [tesi-io](https://github.com/Tesi-2025/tesi-io) — the website
- 🥚 [tesi-tamagotchi](https://github.com/Tesi-2025/tesi-tamagotchi) — virtual parrotlet
- 🤖 [tesi-bot](https://github.com/Tesi-2025/tesi-bot) — Discord/Slack bot
- 🧹 [tesi-eslint-config](https://github.com/Tesi-2025/tesi-eslint-config) — shared linting
- 🐉 [draghetta](https://github.com/Tesi-2025/draghetta) — debug-by-breathing service
- 🐭🎼 [topo-opera](https://github.com/Tesi-2025/topo-opera) — Topo's arias
- 👞 [donkey-shoes](https://github.com/Tesi-2025/donkey-shoes) — the YC-bound startup
- 📖 [tesi-storybook](https://github.com/Tesi-2025/tesi-storybook) — bedtime stories

---

## 🙏 Credits

- [`micnncim/action-label-syncer`](https://github.com/micnncim/action-label-syncer) — the workhorse Action (MIT)
- [`crazy-max/ghaction-github-labeler`](https://github.com/crazy-max/ghaction-github-labeler) — compatible alternative
- GitHub's [issue forms schema](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms)
- Every parrotlet on the internet

---

## 📄 Licence

MIT — see [`LICENSE`](LICENSE). Do whatever you like, just don't blame Draghetta if things catch fire.

---

<sub>Made with ❤️ by the flock · Reviewed on Mummy's shoulder · Powered by Babbo's espresso · `[tesi] labels + templates — mamma-approved 🦜`</sub>
