### LocalTaxArt20_3CompensationWithinThirtyDays.lean — 地方税法 art.20の3(3)（補償は請求日から三十日以内、inclusive ≤30日）

独立レビュー（独立再抽出／一次資料）。impl ヘッダを信頼せず、pinned raw JSON・INVENTORY・
ジェネレータ補助関数・Lean 源文件から再導出した。**H/T/D/C/U**。人間の法的判断を代行しない
（LEGAL_REVIEW_PENDING）。

- 一次資料（pinned・改変禁止）: `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`
  law_id `325AC0000000226`, revision `325AC0000000226_20261101_508AC0000000002`
  （地方税法, current enforced）。raw バイトから独立再計算した SHA-256:
  `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`
  （INVENTORY の大文字表記と大小文字無視で一致）。
- 独立再抽出: pinned JSON の `Article` ノードを再帰 walk し、`Article:20_3` の
  `Paragraph#3/ParagraphSentence/Sentence#1` から逐語
  「前項の補償は、市町村の請求があつた日から、遅くとも、三十日以内にしなければならない。」
  を取得。raw 全文（正規化後）内での needle 出現回数 = **1**（一意）、
  `Article:20_3` scoped（384 文字）内に存在。原文字「三十」を自前で 30 に変換し、
  「以内」を inclusive（≤）と読んだ。

#### CHECK 1 — 一次資料・needle 出所

- **H（反証可能仮説）**: needle は主則 `Article:20_3` に一意に存在し、附則の同名条ではない。
- **T（再現検査）**: whole-law count 1 / scoped count 1 / src path
  `Article:20_3/Paragraph#3/ParagraphSentence/Sentence#1`。
- **D（合否）**: **PASS**。一次資料と逐語一致、確度 高。
- **C（対立解釈）**: 同文は他条・附則に重複しない（全文 1 回で確認）。
- **U（不確かさ）**: 2026-11-01 施行スナップショットのみ。

#### CHECK 2 — 数値・境界・禁止トークン・独立 spec

- **H（反証可能仮説）**: 原文の「三十」= 30 であり、「以内」は境界 30 を含む。
  impl/spec/tests に実際の `sorry` / `admit` / `axiom` / `Classical.choice` が無く、
  独立 spec が impl 定義を再利用していない。
- **T（再現検査）**: `spec_literals = [30]` / `independent_spec_ok = True` /
  `boundary_evidence_categories = [zero, small_input, threshold_below, threshold_at, threshold_above]`（5 類）/
  `clause_correspondence({30}, clause, [], scoped) = (True, 'spec numerals / rate ratio in clause')` /
  Lean `lake build JapanTaxLaw.LocalTaxArt20_3CompensationWithinThirtyDaysTests` 成功。
- **D（合否）**: **PASS**。29 → true / 30 → true / 31 → false を kernel `decide` で確認。
  off-by-one なし。独立 spec は `if 30 < elapsed then false else true` と補完形で記述し、
  impl の `<=` 述語を再利用していない。
- **C（対立解釈）**: 「以内」を「未満」（exclusive）と読むと境界 30 が反転するが、
  原文逐語の「以内」を採用した。
- **U（不確かさ）**: 有限グリッドは普遍証明ではない。CI attestation は未取得（ローカルビルドのみ）。

#### CHECK 3 — スコープ留保

- **H（反証可能仮説）**: 本ユニットは ≤30 日の比較のみをモデル化する。
- **T（再現検査）**: impl/spec/tests の def は `deadlineDays` / `withinDeadline` /
  `specElapsedDayLimit` / `specDeadlineSatisfied` /
  `agreeLocalTaxArt20_3CompensationWithinThirtyDays` のみ。
- **D（合否）**: **PASS**。前項の補償の存在・内容、請求日の認定、市町村の同一性、
  支払手続、art.20の3 の他の規定は NOT MODELLED。
- **C（対立解釈）**: 同じ art.20の3 の全体や他条の期限をモデル化したものではなく、
  「三十日以内」のみの有界スライスで、既存モジュールを上書きしない。
- **U（不確かさ）**: 日数計算の起算日・祝日扱い等の法的判断は人間のレビュー事項。

### 判定: 照合 — H/T/D/C/U 記録

H/T/D/C/U の各軸は上記 CHECK 1–3 に明示記録した。**判定: 照合**（D1–D3 すべて PASS、
転記・符号化・off-by-one のブロッキング欠陥なし）。確度: 転写は 高、法的意味は 中。
発見ゼロは欠陥不在の証明ではない。**本ユニットは法的正確性を主張せず、人間の法律専門家レビューは
未完了（LEGAL_REVIEW_PENDING）である。**
