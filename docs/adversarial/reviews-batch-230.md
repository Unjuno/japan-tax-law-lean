# Adversarial review — batch 230

Mechanical (not human) re-extraction and cross-check of RateTruncateTenPercent
against the pinned source. Reproducible from committed bytes; NOT a human legal
review. No approval field recorded; legal review stays LEGAL_REVIEW_PENDING.

### RateTruncateTenPercent.lean — 阪神・淡路大震災被災者等国税臨時特例法施行令 第二十三条 第二項

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 阪神・淡路大震災の被災者等に係る国税関係法律の臨時特例に関する
  法律施行令 (law 407CO0000000029), revision 407CO0000000029_20110101_422CO0000000058.
- Source: data/raw/407CO0000000029_20110101_422CO0000000058.law.json.
- 独立再抽出: walked `law_full_text` to Article `Num=23`, `Paragraph#2`;
  scoped article 621 chars; needle occurs once. Sibling articles 22/24 negative;
  art. 25 is a parallel (positive-control) rule with a distinct scope. Within
  art. 23, paragraphs 1 and 3 are negative.
- 数値: 「百」 = 100 (percentage base), 「十」 = 10 (truncation band);
  `matched_spellings({10,100}, scoped) == {'10':['十'],'100':['百']}`;
  `clause_correspondence({10,100}, …)` True. Note: with `{10}` alone the helper
  returned False — the clause spells 百分の十, so both literals are required for
  the project's own correspondence check; recorded rather than hidden.
- 計算: `truncateTen p = (p / 10) * 10` (10-percentage-point downward
  discretisation). Kernel-decided: 9→0, 10→10, 19→10, 20→20, 99→90, 100→100.
- Distinct pattern: ratio discretisation to 10-point steps, not a yen/month
  truncation or a classification band.
- 独立仕様: specBase/specBand/specTruncate independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（割合の百分の十未満の端数を切り捨てる）, T（100, 10, 百, 十,
  bytes pinned）, D（rfl / decide）, C（scoped needle 一意、sibling negative、
  9/10/19/20/99/100 境界、spec 独立性）, U（面積から割合を求める1項、免税額・
  平成7〜9年、25条、円未満・四捨五入・月端数、他法・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
