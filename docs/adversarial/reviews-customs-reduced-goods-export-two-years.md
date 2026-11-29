# Adversarial review — CustomsReducedGoodsExportWithinTwoYears (mechanical, NOT human)

Independent of the FORMALIZE / PROVE workstream. Claims re-derived from
committed pinned bytes; not a human legal review.

### CustomsReducedGoodsExportWithinTwoYears.lean — 関税定率法 art.18(3)（二年以内の輸出）

判定: 照合 (CONFIRMED)

- 独立再抽出 (一次資料): law id 143AC0000000054, revision
  `143AC0000000054_20260601_508AC0000000005`,
  `data/raw/143AC0000000054_20260601_508AC0000000005.law.json`.
  SHA-256 recomputed from raw bytes:
  `924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c`,
  matching both `data/INVENTORY.json` and the queue's `source_sha256`.
- Pinned needle 「第一項の規定により関税の軽減を受けた貨物がその輸入の許可の日から二年以内に輸出されないこととなつた場合においては、同項の規定により軽減を受けた関税を、直ちに徴収する。」 occurs exactly
  once in the pinned law (`LawBody[1]/MainProvision/MainProvision[31]/
  Article:18/Article#18/Paragraph#3/ParagraphSentence/Sentence#1`). The pin
  carries the exact `normative_id`
  `NORM|463d855217ba10ebb8176a3ee6b99caea8e9f218d1b4507acdecb27201dbd2b0`.
- Statutory numeral 「二」 (二年) is re-extracted independently from the 原文
  and used as the sole independent-spec literal `specLimit = 2`; 「以内」 is
  inclusive, so the boundary 2 is true and the 徴収 trigger fires only above it.
- Computation: impl `exportedWithinLimit years := years <= limitYears` and
  `collectionTriggered years := !exportedWithinLimit years`. Independent spec
  uses `if 2 < years then false else true` / `if 2 < years then true else false`,
  with NO implementation identifiers; the agreement helper is finite grid
  scaffolding, not a universal theorem.
- Proof hygiene: no `sorry`, `admit`, `axiom`, `omega`, `simp`, or
  `Classical.choice` in code (comments excluded). All concrete examples are
  closed Bool/Nat equalities decided by `by decide`.
- Boundary categories (kernel-decided): zero (0 input), small_input (1),
  threshold_below (1 = L−1), threshold_at (2 = L), threshold_above (3 = L+1),
  for both the window predicate and the 徴収 trigger.
- 監査 (H/T/D/C/U): H（輸入許可の日から二年以内に輸出されない場合に軽減関税を直ちに徴収）,
  T（原文 needle 一意、SHA-256 固定、段落・文の位置特定、二年の境界）,
  D（by decide のみ、禁止トークン 0、普遍的主張なし）,
  C（needle verbatim、原文数値「二」のみを spec に使用、独立定式化と有限一致グリッド）,
  U（軽減の要件・輸入許可の日・関税額・徴収手続・他条項は NOT MODELLED、人間レビュー未了）.
- H/T/D/C/U 判定: CONFIRMED — this clause's ≤2-year window only.

This mechanical review does NOT satisfy the human legal-review axis, which
remains `LEGAL_REVIEW_PENDING`.
