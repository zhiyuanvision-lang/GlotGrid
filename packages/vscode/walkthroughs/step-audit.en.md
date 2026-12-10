### Step 1: Run the 6-Gate Release Audit & Hardcoded Scanner

Open any repo with locale files (JSON, YAML, VS Code `package.nls*.json`, DSH `locale/*.json`, Flutter `.arb`, Apple `.xcstrings`, or Android `strings.xml`) and ask your agent:

```text
Use GlotGrid to audit this workspace's localization files and scan UI source for hardcoded strings
```

GlotGrid computes a deterministic **0–100 release score** across all 6 gates:

- `MISSING_KEY` & `ORPHAN_KEY`
- `PLACEHOLDER_MISMATCH` (`{name}`, `{{count}}`, `%s`, `$1`, `<0>`)
- `LENGTH_BUDGET_OVERFLOW` (`<= 15`, `<= 30`, or `> 2.2x` expansion)
- `GLOSSARY_VIOLATION` & `STALE_TRANSLATION` (SHA-256 fingerprint)
