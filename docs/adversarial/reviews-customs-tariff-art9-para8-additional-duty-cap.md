# Mechanical adversarial review — 関税定率法9条8項1号の追加関税上限

- Normative unit: `NORM|c3f5d22aad5ef36addde222444b779649034e7378ed223b90f1f1ce23e523e8a`
- Source: 関税定率法 art. 9(8)(一), revision `143AC0000000054_20260601_508AC0000000005`.
- Scope: the signed arithmetic ceiling on the additional duty in this exact item.

- **H**: The sentence allows an additional duty on specified imports, capped by taxable value minus the appropriate domestic wholesale price and minus the table-rate duty.
- **T**: The formalized predicate is `additionalDuty ≤ taxableValue − domesticWholesale − tableDuty`. The cap is signed; a negative residual is not silently replaced with zero.
- **D**: Shipment designation, dates, quantity/value trigger, comparator selection, wholesale-price estimate, adjustments for similar goods, and table-rate duty are caller-established inputs.
- **C**: The independent specification states the equivalent summed-price inequality. Tests cover a positive residual, exact cap, cap+1, zero residual, and negative residual.
- **U**: The abstraction does not decide statutory eligibility, impose duty, or resolve valuation. No independent human challenge or legal review has occurred; `LEGAL_REVIEW_PENDING`.

Automated review is not legal approval. No person or approval date is asserted.

### CustomsTariffArt9Para8AdditionalDutyCap.lean

**独立再抽出・一次資料**: `data/raw/143AC0000000054_20260601_508AC0000000005.law.json` から、ピンの原文210文字を再抽出した。指定された `LawBody[1]/MainProvision/MainProvision[19]/Article:9/Article#9/Paragraph#8/Item#1/ItemSentence/Sentence#1` に完全一致する文字列は1件で、SHA-256 は `924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c` と照合。

**H/T/D/C/U（技術的異議レビュー）**: H は追加関税を課税価格と卸売価格との差額から通常関税額を控除した残額以下に制限。T は自然数入力に対する `extra + ordinary + wholesale ≤ taxable` と符号付き残差の同値性。D は輸入指定、期間、数量・額の発動条件、価格評価と調整を外部入力とする。C は上限一致、1超過、残差ゼロ、負残差を含む境界例をカーネルで判定。U は適格性・評価判断を形式化しない点。

**判定**: 原文ピンと独立仕様の範囲は機械照合した。これは技術的な機械レビュー記録で、人による異議レビューまたは法的承認ではない。`LEGAL_REVIEW_PENDING`。
