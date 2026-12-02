# Adversarial review — batch 228

Mechanical (not human) re-extraction and cross-check of
PetrochemicalApprovalDeemedFilingOneMonth against the pinned source. Reproducible
from committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### PetrochemicalApprovalDeemedFilingOneMonth.lean — 所得税法改正法附則119の2経過措置政令 第十五条 第一項

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 所得税法等の一部を改正する法律附則第百十九条の二の規定による
  経過措置を定める政令 (law 420CO0000000164), revision
  420CO0000000164_20090401_421CO0000000107.
- Source: data/raw/420CO0000000164_20090401_421CO0000000107.law.json.
- 独立再抽出: walked `law_full_text` to Article `Num=15`, `Paragraph#1`,
  `Sentence#2`; scoped article 491 chars; needle occurs once, 一月以内 occurs
  once. Sibling art. 1 unit needle absent from the scoped art. 15 (negative).
- 数値: 「一」 = 1 (`int_to_kanji(1)=='一'`, `kanji_variants(1)==['一']`,
  `matched_spellings({1}, needle)=={'1':['一']}`). All other numerals in the
  clause are article/citation references, verified token-by-token.
- 計算: `filedInWindow b f d = b < f && f <= b + d` (「同日の翌日から起算して」
  strict lower, 「一月以内」 inclusive upper); `deemed = filedInWindow && confirmed`.
  Kernel-decided: (10,10) false, (10,11) true, (10,40) true, (10,41) false;
  deemed requires confirmation and in-window filing. The day conversion of 一月
  is caller-established and out of scope. The compound "file → confirm → deem"
  structure is distinct from the bare one-month window already pinned.
- 独立仕様: specMonth/specWindow/specDeemed independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（同日翌日から一月以内の申請＋確認で承認製造とみなす）,
  T（1, 一, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、sibling
  negative、strict/inclusive 境界、みなし conjunction、spec 独立性）, U（90条の5
  承認基準、施行令49(2)記載事項、同日の算定、他項、通常の承認手続・法的効果は
  非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
