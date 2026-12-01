### CustomsTariffArt9DietReport.lean — 独立原文監査（Batch CT-REPORT-9）

- 一次資料（pinned・改変禁止）: `data/raw/143AC0000000054_20260601_508AC0000000005.law.json`
  law_id `143AC0000000054`, revision `143AC0000000054_20260601_508AC0000000005`, 施行日 2026-06-01。
- 独立再抽出: pinned JSON の `Sentence` ノードを再帰走査し、`Article:9` 第14項の
  逐語「第一項、第三項又は第四項の規定による措置をとつたときは、内閣は、遅滞なく、その内容を国会に報告しなければならない。」を
  取得（raw 内出現回数 = 1）。漢字「一」「三」「四」を自前で 1, 3, 4 に変換。
- 照合 / 判定: 実装 `triggeringParagraphs = [1,3,4]` と独立仕様の
  明示的選言は一致（D=PASS）。項 0/2/5 → false、項 1/3/4 → true を kernel `decide` で確認。

### H / T / D / C / U（H/T/D/C/U 記録）

- **H（反証可能仮説）**: H1 国会報告義務は第一項・第三項・第四項の措置に限り発動する。
- **T（再現検査）**: T1 pinned `Article:9` を直接 walk し needle の一意性を確認；
  T2 pin が scoped で PASS；T3 `clause_correspondence` が {3,4} を受容；
  T4 Lean の全 examples が kernel-decided。
- **D（合否）**: D1 PASS（1/3/4 の対応）／D2 PASS（項 0/1/2/3/4/5、矛盾 0）。
- **C（対立解釈）**: C1 「遅滞なく」に勝手な日数を割り当てる解釈は原文にないため採用しない。
- **U（不確かさ）**: U1 措置の内容・報告手続・他項は NOT MODELLED。
  人間の法律専門家レビューは `LEGAL_REVIEW_PENDING`。

CONFIRMED 0 / BY-DESIGN 2 / UNRESOLVED 1。発見ゼロは欠陥不在の証明ではない。
