# Adversarial review — batch 226

Mechanical (not human) re-extraction and cross-check of
DefenseCorpPublicCapital100M against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### DefenseCorpPublicCapital100M.lean — 防衛特別法人税に関する省令 第五条 第二項 第一号

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 防衛特別法人税に関する省令 (law 507M60000040031), revision
  507M60000040031_20260414_508M60000040042.
- Source: data/raw/507M60000040031_20260414_508M60000040042.law.json.
- 独立再抽出: walked `law_full_text` to the MAIN Article `Num=5`,
  `Paragraph#2`, `Item#1`, `Subitem1#1`; scoped article 2272 chars; needle occurs
  once. Sibling article's definition needle matches its own scoped article but
  NOT art. 5; control numeral 十億 absent from the scoped article.
- 数値: 「一億」 = 100000000 (`matched_spellings({100000000}, scoped) ==
  {'100000000':['一億']}`, `source_literals_verified` True,
  `clause_correspondence` True). Article/item numbers in the fragment are
  references, not the statutory numeric rule.
- 計算: `exceeds100M capital = 100000000 < capital` (「超える」 strict).
  Kernel-decided: 99999999 false, 100000000 false, 100000001 true, 500000000 true.
- Caveat: capital-threshold patterns exist for other statutes; this is a distinct
  law/revision/cell pin, not a novelty claim.
- 独立仕様: specThreshold/specExceeds independent; agree* use `rw`/`rfl`.
- 判定 (H/T/D/C/U): H（設立時の資本金・出資金が一億円を超える法人）,
  T（100000000, 一億, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、
  sibling article negative、strict 境界、spec 独立性）, U（公益法人等の定義・
  法人税法2(6)参照、5(2)(2)(3)、5条の他の部分、税額算定、他法・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
