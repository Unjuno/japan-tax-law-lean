# Adversarial review — UNForcesFacilityDefinition (mechanical, NOT human)

Independent of the FORMALIZE / PROVE workstream. Claims re-derived from
committed pinned bytes; not a human legal review.

### UNForcesFacilityDefinition.lean — 法律 329AC0000000188 art.2(1)6

判定: 照合 (BY-DESIGN / CONFIRMED)

- 独立再抽出 (一次資料): law id 329AC0000000188, revision
  `329AC0000000188_20260401_508AC0000000002`,
  `data/raw/329AC0000000188_20260401_508AC0000000002.law.json`.
  SHA-256 recomputed: `0b656810c359c5f15abac674f5dce950efb361000335fcc70ae8926b9ef71361`
  (29305 bytes), matching the queue's `source_sha256`.
- Pinned needle (全文) located exactly once in the pinned law; the scoped path
  is `LawBody[1]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/Item#6/ItemSentence/Column#2/Sentence#1`.
- No statutory-looking numeral appears in this clause; the spec uses only
  structural 0/1 literals, so clause correspondence is vacuous-by-design.
- Computation: five conjuncts (派遣国歳出外資金による設置, 国連軍使用施設内,
  国連軍の公認, 国連軍の規制, 構成員・軍属・家族の利用供用). impl uses `&&`;
  independent spec uses nested `if` with its own auxiliary `allFive`; count
  helpers sum in opposite orders. Two universally quantified agreement theorems
  are proved by exhaustive 32-way `cases` + `rfl` only.
- Proof hygiene: no `sorry`, `admit`, `axiom`, `omega`, `simp`, or
  `Classical.choice`. All concrete examples are kernel-decided by `by decide`.
- Boundary categories (kernel-decided): zero (mask 0), small_input (mask 1),
  saturation (mask 0 → count 0; mask 1 → count 1; mask 31 → count 5).
  Exhaustive agreement is additionally verified by the universal theorems.
- 監査 (H/T/D/C/U): H（五要件をすべて満たすものが定義に該当する）,
  T（needle 一意、SHA-256固定、5-bit マスク境界、SHA 照合）,
  D（by decide / cases+rfl のみ、禁止トークン 0）,
  C（needle verbatim、spec 独立、数値は構造的 0/1 のみ）,
  U（「国際連合の軍隊」の定義・範囲は NOT MODELLED、人間レビュー未了）.
- H/T/D/C/U 判定: BY-DESIGN / CONFIRMED — this clause's five-conjunct definition only.

This mechanical review does NOT satisfy the human legal-review axis, which
remains `LEGAL_REVIEW_PENDING`.
