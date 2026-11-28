# Adversarial review — AircraftFuelNetTax (mechanical, NOT human)

Independent of the FORMALIZE / PROVE workstream. Claims re-derived from
committed pinned bytes; not a human legal review.

### AircraftFuelNetTax.lean — 航空機燃料税法 art.14(1)(4)

判定: 照合 (BY-DESIGN / CONFIRMED)

- 独立再抽出 (一次資料): law id 347AC0000000007, revision
  `347AC0000000007_20250601_504AC0000000068`,
  `data/raw/347AC0000000007_20250601_504AC0000000068.law.json`.
  SHA-256 recomputed from raw bytes:
  `de83a01b558cca9d07af779b71416c9d15d5e62ecabfefcb00eb9e1cd18dbbde`
  (54627 bytes), matching the queue's `source_sha256`.
- Pinned needle 「第二号に掲げる航空機燃料税額から前号に掲げる航空機燃料税額を控除した金額に相当する航空機燃料税額（以下「納付すべき税額」という。）」 occurs exactly
  once in the pinned law (`LawBody[2]/MainProvision/MainProvision[3]/Article:14/
  Article#14/Paragraph#1/Item#4/ItemSentence/Sentence#1`). Pin carries the exact
  `normative_id`.
- No statutory numeral in this clause (第二号/前号 are item labels, kanji).
  Independent spec uses only structural 0/succ patterns; `spec_literals` is
  empty, so clause correspondence is vacuous-by-design, not fabricated.
- Computation: impl `netTaxAmount second preceding := second - preceding`
  (Lean Nat subtraction is zero-saturating, matching the clause's 控除).
  Independent spec is a two-argument structural recursion with NO
  implementation identifiers; a universally quantified agreement theorem
  `agreeNetTaxAmount` is proved by induction + cases + rfl only.
- Proof hygiene: no `sorry`, `admit`, `axiom`, `omega`, `simp`, or
  `Classical.choice`. All concrete examples are closed Nat equalities decided
  by `by decide` / `by rfl`.
- Boundary categories (kernel-decided): zero (0 input), small_input (2..13),
  saturation (underflow 3−7→0; identity 7−0→7; equality 9−9→0).
  Kernel-decided equality of impl and spec is additionally verified by the
  universal theorem, not only by finite examples.
- 監査 (H/T/D/C/U): H（第二号税額から前号税額を控除した金額＝納付すべき税額の算定）,
  T（原文 needle 一意、SHA-256 固定、号・段落・項目の位置特定、.zero-saturation 境界）,
  D（by decide / by rfl と構造再帰・帰納法のみ、禁止トークン 0）,
  C（needle verbatim、spec 独立、普遍一致定理、数値は spec に混入させていない）,
  U（第一号〜第三号の金額算定・税率・他の条文は NOT MODELLED、人間レビュー未了）.
- H/T/D/C/U 判定: BY-DESIGN / CONFIRMED — this clause's subtraction only.

This mechanical review does NOT satisfy the human legal-review axis, which
remains `LEGAL_REVIEW_PENDING`.
