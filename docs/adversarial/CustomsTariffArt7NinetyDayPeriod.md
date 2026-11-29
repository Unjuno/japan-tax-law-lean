### CustomsTariffArt7NinetyDayPeriod.lean — 独立原文監査（Batch CT-PERIOD-90）

- 一次資料（pinned・改変禁止）: `data/raw/143AC0000000054_20260601_508AC0000000005.law.json`
  law_id `143AC0000000054`, revision `143AC0000000054_20260601_508AC0000000005`, 施行日 2026-06-01。
- 独立再抽出: pinned JSON の `Sentence` ノードを再帰走査し、`Article:7` 第3項第二号の
  逐語「暫定措置がとられた日の九十日前の日と当該約束の違反があつた日とのいずれか遅い日以後第一項の規定による指定がされた日の前日までの期間」を
  取得（raw 内出現回数 = 1）。漢字「九十」を自前で 90 日に変換。
- 照合 / 判定: 実装 `startDay = max (p−90) v` と独立仕様 `specStart`（明示比較で
  遅い日を選択）は一致（D=PASS）。p=100,v=50 で開始 10、日 9 → false / 10 → true /
  99 → true / 100 → false。p=89,90,91 の saturating offset も kernel `decide` で確認。

### H / T / D / C / U（H/T/D/C/U 記録）

- **H（反証可能仮説）**: H1 期間は遅い方の開始日（p−90 または違反日）から指定日の前日までである。
- **T（再現検査）**: T1 pinned `Article:7` を直接 walk し needle の一意性を確認；
  T2 pin が scoped で PASS；T3 `clause_correspondence` が {90} を受容し {89},{91} を拒否；
  T4 Lean 格子の全 examples が kernel-decided。
- **D（合否）**: D1 PASS（九十 = 90 一致）／D2 PASS（境界 4 点と offset 3 点、矛盾 0）。
- **C（対立解釈）**: C1 「いずれか遅い日」を早い日と読む解釈、指定日を期間に含む解釈は
  原文と矛盾するため採用しない。
- **U（不確かさ）**: U1 暫定措置の実質・違反認定・他項は NOT MODELLED。
  人間の法律専門家レビューは `LEGAL_REVIEW_PENDING`。

CONFIRMED 0 / BY-DESIGN 2 / UNRESOLVED 1。発見ゼロは欠陥不在の証明ではない。
