### InheritanceTaxArt1_3NonNationalException.lean — 独立原文監査（Batch INH-NONNAT-EXC）

- 一次資料（pinned・改変禁止）: `data/raw/325AC0000000073_20260401_506AC0000000008.law.json`
  law_id `325AC0000000073`, revision `325AC0000000073_20260401_506AC0000000008`, 施行日 2026-04-01。
- 独立再抽出: pinned JSON の `Subitem1Sentence` ノードを再帰走査し、逐語
  「日本国籍を有しない個人（当該相続又は遺贈に係る被相続人が外国人被相続人又は非居住被相続人である場合を除く。）」を
  取得（raw 内出現回数 = 1）。
- 照合 / 判定: 実装 `inException = !nationality && !decedentForeign` と独立仕様
  `specException`（入れ子の補完条件）は 4 通りのフラグで一致（D=PASS）。
  本条項に法定数値はないため、needle を原文アンカーとして使用（数値一致による誤判定を回避）。

### H / T / D / C / U（H/T/D/C/U 記録）

- **H（反証可能仮説）**: H1 非日本国籍の個人であっても、外国人又被相続人・非居住被相続人の場合は本号から除かれる。
- **T（再現検査）**: T1 pinned `Article:1の3` を直接 walk し needle の一意性を確認；
  T2 pin が scoped で PASS；T3 `clause_correspondence` が空リテラル needle アンカーで PASS；
  T4 Lean の全 examples が kernel-decided。
- **D（合否）**: D1 PASS（仕様と実装の一致）／D2 PASS（フラグ 4 通り、矛盾 0）。
- **C（対立解釈）**: C1 「場合を除く」を無視する解釈は原文と矛盾するため採用しない。
- **U（不確かさ）**: U1 対象者の定義・他の号・税額計算・他項は NOT MODELLED。
  人間の法律専門家レビューは `LEGAL_REVIEW_PENDING`。

CONFIRMED 0 / BY-DESIGN 1 / UNRESOLVED 1。発見ゼロは欠陥不在の証明ではない。
