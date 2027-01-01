# Mechanical adversarial review — NickelImportDocumentSubmission

Exact unit `NORM|0dd88ecea6b4e19dd85dd8b605964940759b99003e3f1d6947889914d13d9987`, law `508CO0000000224`, revision `508CO0000000224_20261031_508CO0000000340`, Article 3(2).

- **H**: pinned exact sentence and source hash are checked by the dedicated source audit.
- **T**: the source alternatives are represented by one caller-established `coveredGoods` input; import intent is represented separately. Producer evidence and other rate-application documents are separate inputs.
- **D**: the duty trigger is import intent AND covered goods; the recorded document bundle requires both document categories.
- **C**: the model does not decide origin, export, bonded processing, document sufficiency, or antidumping-rate eligibility.
- **U**: this mechanical review does not establish legal interpretation or fulfillment of the duty. **LEGAL_REVIEW_PENDING**.

### NickelImportDocumentSubmission.lean

独立再抽出・一次資料照合: `data/raw/508CO0000000224_20261031_508CO0000000340.law.json`,
`LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#2/ParagraphSentence/Sentence#1`。
照合した第3条第2項本文は、ピン留めした293字と一致する:

> 特定国等を原産地とするニッケル系ステンレス冷延鋼帯及び冷延鋼板若しくは特定国等から本邦に輸出されたニッケル系ステンレス冷延鋼帯及び冷延鋼板又は保税工場若しくは総合保税地域において行われた特定国等を原産地とするニッケル系ステンレス冷延鋼帯及び冷延鋼板若しくは特定国等から本邦に輸出されたニッケル系ステンレス冷延鋼帯及び冷延鋼板を原料の一部とする製造による製品である外国貨物を輸入しようとする者は、当該ニッケル系ステンレス冷延鋼帯及び冷延鋼板の生産者の作成した当該ニッケル系ステンレス冷延鋼帯及び冷延鋼板の生産を証する書類その他税率の適用のために必要な書類を税関長に提出しなければならない。

H/T/D/C/U adversarial review:

- **H**: この範囲は対象貨物を輸入しようとする者に対する書類提出義務を定める。条文単位は法令全体に拡張しない。
- **T**: `intendsToImport` と、三つの原産・輸出・保税加工経路をまとめた呼出側確定の `coveredGoods` を義務判定に使う。
- **D**: 提出対象には生産者作成の生産証明書類と、税率適用に必要なその他書類の両カテゴリがある。テストは各カテゴリの欠落を別々に落とす。
- **C**: 原産地・輸出経路・保税加工事実、税関への提出実行、必要書類の具体的充足性、税率適用の結論はモデルで判定しない。
- **U**: 必要書類の具体的範囲や個別貨物への適用は人手レビューが必要で、`LEGAL_REVIEW_PENDING` を維持する。
