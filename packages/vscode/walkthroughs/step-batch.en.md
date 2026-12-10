### Step 2: Sync Missing & Stale Keys in `<1,500`-Token Glossary Batches

Ask your agent to prepare a batch or click **Prepare & Copy `<glotgrid_batch>`** in GlotGrid Studio:

- Packs missing/stale keys into compact `<glotgrid_batch>` chunks under 1,500 tokens;
- Locks required placeholder tokens, char budgets, and glossary terms;
- `glotgrid_apply_translations` **refuses writeback** if any placeholder or glossary rule is broken unless explicitly forced.
