### CustomsTariffEnforcementHeisei1.lean — 独立原文監査（Batch CT-ENF-1989）

- 一次資料（pinned・改変禁止）: `data/raw/143AC0000000054_20260601_508AC0000000005.law.json`
  law_id `143AC0000000054`, revision `143AC0000000054_20260601_508AC0000000005`。
- 独立再抽出: pinned JSON の `Sentence` ノードを再帰走査し、附則 `Article:1` の
  逐語「この法律は、平成元年四月一日から施行する。」を取得（raw 内出現回数 = 1）。
  漢字「元」「四」「一」を自前で 1, 4, 1 に変換し、平成 1 年 = 1988 + 1 = 1989 年と算出。
- 照合 / 判定: 実装 `enforcementKey = 19890401` と独立仕様の
  `specInForce 1989`（年・月・日の成分比較）は同じ境界を与える（D=PASS）。
  1988-12-31 → false / 1989-03-31 → false / 1989-04-01 → true /
  1989-04-02 → true / 1990-01-01 → true を kernel `decide` で確認。

### H / T / D / C / U（H/T/D/C/U 記録）

- **H（反証可能仮説）**: H1 施行日は 1989-04-01 であり、境界日を含む。
- **T（再現検査）**: T1 pinned 附則を直接 walk し needle の一意性を確認；
  T2 pin が scoped で PASS；T3 `clause_correspondence` が {4} を受容；
  T4 Lean の全 examples が kernel-decided。
- **D（合否）**: D1 PASS（1989年4月1日の対応）／D2 PASS（境界 5 点、矛盾 0）。
- **C（対立解釈）**: C1 「から施行する」を排他と読む解釈は境界を 4月2日に変えるため採用しない。
- **U（不確かさ）**: U1 他の附則・関税率表は NOT MODELLED。
  人間の法律専門家レビューは `LEGAL_REVIEW_PENDING`。

CONFIRMED 0 / BY-DESIGN 1 / UNRESOLVED 1。発見ゼロは欠陥不在の証明ではない。