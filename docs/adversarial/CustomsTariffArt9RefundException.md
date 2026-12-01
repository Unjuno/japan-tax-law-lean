### CustomsTariffArt9RefundException.lean — 独立原文監査（Batch CT-REFUND-EXC）

- 一次資料（pinned・改変禁止）: `data/raw/143AC0000000054_20260601_508AC0000000005.law.json`
  law_id `143AC0000000054`, revision `143AC0000000054_20260601_508AC0000000005`, 施行日 2026-06-01。
- 独立再抽出: pinned JSON の `Sentence` ノードを再帰走査し、`Article:9` 第9項の
  逐語「政府は、第六項の調査が終了したときは、第一項の規定による措置をとる場合を除き、前項の規定により課された関税を速やかに還付しなければならない。」を
  取得（raw 内出現回数 = 1）。漢字「六」「一」を自前で 6, 1 に変換。
- 照合 / 判定: 実装 `refundRequired = investigationEnded && !measureTaken` と
  独立仕様 `specRefund`（入れ子の補完条件）は一致（D=PASS）。
  調査未終了 → false / 調査終了・措置なし → true / 調査終了・措置あり → false を
  kernel `decide` で確認。項番号 5/6/7 の境界も確認。

### H / T / D / C / U（H/T/D/C/U 記録）

- **H（反証可能仮説）**: H1 第六項の調査終了時に還付義務が生じ、第一項の措置があれば例外となる。
- **T（再現検査）**: T1 pinned `Article:9` を直接 walk し needle の一意性を確認；
  T2 pin が scoped で PASS；T3 `clause_correspondence` が {6} を受容；
  T4 Lean の全 examples が kernel-decided。
- **D（合否）**: D1 PASS（第六項/第一項の対応）／D2 PASS（項境界 3 点・フラグ 4 通り、矛盾 0）。
- **C（対立解釈）**: C1 「場合を除き」を無視して常に還付とする解釈は原文と矛盾するため採用しない。
- **U（不確かさ）**: U1 調査手続・措置の内容・還付額・他項は NOT MODELLED。
  人間の法律専門家レビューは `LEGAL_REVIEW_PENDING`。

CONFIRMED 0 / BY-DESIGN 1 / UNRESOLVED 1。発見ゼロは欠陥不在の証明ではない。
