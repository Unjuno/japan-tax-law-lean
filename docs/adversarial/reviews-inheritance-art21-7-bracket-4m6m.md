# Adversarial review — InheritanceTaxArt21_7Bracket4M6M (mechanical, NOT human)

Independent of the FORMALIZE / PROVE workstream. Claims re-derived from
committed pinned bytes; not a human legal review.

### InheritanceTaxArt21_7Bracket4M6M.lean — 相続税法 art.21の7 表

判定: 照合 (BY-DESIGN / CONFIRMED)

- 独立再抽出 (一次資料): law id 325AC0000000073, revision
  `325AC0000000073_20260401_506AC0000000008`,
  `data/raw/325AC0000000073_20260401_506AC0000000008.law.json`.
  SHA-256 recomputed: `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`.
- Pinned needle located in scoped Article 21の7 table cell, exact `normative_id`.
- Statutory literals: 四百万=4,000,000 (exclusive lower), 六百万=6,000,000 (inclusive upper),
  both in THIS cell; `spec_literals={4000000,6000000}`, clause correspondence True.
- Computation: impl `amount > 4000000 && amount <= 6000000`; independent spec uses negated
  comparisons, no implementation identifiers.
- Boundary categories (kernel-decided): zero (0), small_input (1), saturation (0),
  threshold_below (4000000/5999999), threshold_at (4000001/6000000), threshold_above (6000001).
  Finite grid, not a universal theorem.
- 監査 (H/T/D/C/U): H（四百万円超六百万円以下の帯域）,
  T（4000000/6000000、境界4000000/4000001・5999999/6000000/6000001、SHA-256固定、セルパス特定）,
  D（by decide のみ、sorry/admit/独自公理なし）,
  C（needle verbatim in scoped art.21の7 cell、数値当該セルに存在、spec independence）,
  U（速算税率・控除額・他帯域・表全体は NOT MODELLED、人間レビュー未了）.
- H/T/D/C/U 判定: BY-DESIGN / CONFIRMED — bounded computable slice only.

This mechanical review does NOT satisfy the human legal-review axis, which
remains `LEGAL_REVIEW_PENDING`.
