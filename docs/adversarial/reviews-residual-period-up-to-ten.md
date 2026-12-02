### ResidualPeriodUpToTen.lean — 相続税法 art.23（残存期間が十年以下のもの、inclusive ≤10年）

独立レビュー（独立再抽出／一次資料）。impl ヘッダを信頼せず、pinned raw JSON・INVENTORY・
ジェネレータ補助関数・Lean 源文件から再導出した。**H/T/D/C/U**。人間の法的判断を代行しない
（LEGAL_REVIEW_PENDING）。

- 一次資料（pinned・改変禁止）: `data/raw/325AC0000000073_20260401_506AC0000000008.law.json`
  law_id `325AC0000000073`, revision `325AC0000000073_20260401_506AC0000000008`
  （相続税法, current enforced）。raw バイトから独立再計算した SHA-256:
  `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`。
- 独立再抽出: pinned JSON の `Article` ノードを再帰 walk し、`Article:23` の
  `ListSentence/Column#1/Sentence#1` から逐語「残存期間が十年以下のもの」を取得。
  raw 全文（正規化後 154766 文字）内での needle 出現回数 = **1**（一意）、
  附則の同名条ではなく `Article:23` scoped（444 文字）内に存在。
  原文字「十」を自前で 10 に変換し、「以下」を inclusive（≤）と読んだ。

#### CHECK 1 — 一次資料・needle 出所

- **H（反証可能仮説）**: needle は主則 `Article:23` に一意に存在し、附則の同名条ではない。
- **T（再現検査）**: whole-law count 1 / scoped count 1 / src path `Article:23/.../Sentence#1`。
- **D（合否）**: **PASS**。一次資料と逐語一致、確度 高。
- **C（対立解釈）**: 同文は他条・附則に重複しない（全文 1 回で確認）。
- **U（不確かさ）**: 2026-11-15 固定スナップショットのみ。

#### CHECK 2 — 数値・境界・禁止トークン・独立 spec

- **H（反証可能仮説）**: 原文の「十」= 10 であり、「以下」は境界 10 を含む。
  impl/spec/tests に `sorry` / `admit` / `axiom` / `Classical.choice` が無く、
  独立 spec が impl 定義を再利用していない。
- **T（再現検査）**: `spec_literals = [10]` / `independent_spec_ok = True` /
  `boundary_evidence_categories = [zero, small_input, threshold_below, threshold_at, threshold_above]`（5 類）/
  `clause_correspondence({10}, clause, [], scoped) = (True, 'spec numerals / rate ratio in clause')` /
  Lean `lake build JapanTaxLaw.ResidualPeriodUpToTenTests` 成功。
- **D（合否）**: **PASS**。9 → true / 10 → true / 11 → false を kernel `decide` で確認。
  off-by-one なし。独立 spec は `if 10 < years then false else true` と補完形で記述し、
  impl の `<=` 述語を再利用していない。
- **C（対立解釈）**: 「以下」を「超える」（exclusive）と読むと境界 10 が反転するが、
  原文逐語の「以下」を採用した。
- **U（不確かさ）**: 有限グリッドは普遍証明ではない。CI attestation は未取得（ローカルビルドのみ）。

#### CHECK 3 — スコープ留保

- **H（反証可能仮説）**: 本ユニットは ≤10 年の比較のみをモデル化する。
- **T（再現検査）**: impl/spec/tests の def は `limitYears` / `withinLimit` /
  `specLimit` / `specWithin` / `agreeResidualPeriodUpToTen` のみ。
- **D（合否）**: **PASS**。割合（百分の五）、時価、他の残存期間帯、地上権・永小作権の別、
  評価手続は NOT MODELLED。
- **C（対立解釈）**: 同じ art.23 の割合表全体は既存 `InheritanceAssetValuation` が担当し、
  10超15以下帯は既存 `ResidualPeriod10To15` が担当する。本ユニットは「十年以下」のみの
  有界スライスで、これらを上書きしない。
- **U（不確かさ）**: 法的な評価割合の適用判断は人間のレビュー事項。

### 判定: 照合 — H/T/D/C/U 記録

H/T/D/C/U の各軸は上記 CHECK 1–3 に明示記録した。**判定: 照合**（D1–D3 すべて PASS、
転記・符号化・off-by-one のブロッキング欠陥なし）。確度: 転写は 高、法的意味は 中。
発見ゼロは欠陥不在の証明ではない。**本ユニットは法的正確性を主張せず、人間の法律専門家レビューは
未完了（LEGAL_REVIEW_PENDING）である。**
