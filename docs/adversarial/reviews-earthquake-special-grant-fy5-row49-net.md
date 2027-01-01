# Mechanical review — EarthquakeSpecialGrantFY5Row49NetAmount

Unit `NORM|2290b2cbd01b84f844fb49373c3d12f99f54a714e9332e2cb132f733d7861429`, law `505M60000008043`, revision `505M60000008043_20240426_506M60000008046`, art.2(1), table item 49/cell 1.

- **H**: exact cell sentence and raw hash are pinned and audited.
- **T**: calculated aggregate and prior included amount are caller-established natural numbers.
- **D**: the residual is aggregate minus prior included amount with natural subtraction flooring negative results to zero.
- **C**: survey values, row membership, and the source amounts are not computed here.
- **U**: this is a bounded arithmetic reading only; legal review remains **LEGAL_REVIEW_PENDING**.

### EarthquakeSpecialGrantFY5Row49NetAmount.lean

独立再抽出・一次資料照合: `data/raw/505M60000008043_20240426_506M60000008046.law.json`,
`LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/Item#49/Subitem1#1/Subitem1Sentence/Column#2/Sentence#1`。
照合したセルの原文は、ピン留めした232字と一致する:

> 東日本大震災について、総務大臣が調査した次の表の上欄に掲げる項目ごとの数値に、それぞれ下欄に掲げる額を乗じて得た額の合算額から平成二十三年度分の特別交付税及び震災復興特別交付税並びに平成二十四年度分、平成二十五年度分、平成二十六年度分、平成二十七年度分、平成二十八年度分、平成二十九年度分、平成三十年度分、令和元年度分、令和二年度分、令和三年度分及び令和四年度分の震災復興特別交付税の額の算定の基礎に算入された額を控除した額（当該額が負数となるときは、零とする。）

H/T/D/C/U adversarial review:

- **H**: 対象は法令全体ではなく、第2条第1項・表49の第2欄に記載された算定額セルである。
- **T**: 仕様・実装の入力は、表上欄の調査値と対応額の積の合計、および過年度に算定基礎へ算入済みの額である。
- **D**: セルの文言「当該額が負数となるときは、零とする。」を `Nat` の飽和減算で表現する。正の残額・負になる差額・一致の三ケースをkernelで確認した。
- **C**: 上欄の調査値、下欄の単価、対象行の適用可否、過年度算入額の事実認定はこのモデルで決めず、呼出側で確定した入力として扱う。
- **U**: この単位の算術モデルは差額とゼロ下限に限る。条文適用や入力の法的評価は人手レビュー待ちで、`LEGAL_REVIEW_PENDING` を維持する。
