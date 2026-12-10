### 第 1 步：运行 6 项国际化发布门禁与硬编码 UI 扫描

打开任意包含多语言文件的仓库（JSON、YAML、VS Code `package.nls*.json`、DSH `locale/*.json`、Flutter `.arb`、Apple `.xcstrings` 或 Android `strings.xml`），直接对智能体说：

```text
用 GlotGrid 巡检当前项目的国际化文件并扫描硬编码 UI 文案
```

GlotGrid 会给出确定性的 **0–100 分发布门禁评分**：

- `MISSING_KEY` 与 `ORPHAN_KEY`（缺漏与孤儿键）
- `PLACEHOLDER_MISMATCH`（`{name}`、`{{count}}`、`%s`、`$1`、`<0>` 占位符校验）
- `LENGTH_BUDGET_OVERFLOW`（商店字数硬预算与 `> 2.2x` 膨胀告警）
- `GLOSSARY_VIOLATION` 与 `STALE_TRANSLATION`（术语锁与原文 SHA-256 指纹过期）
