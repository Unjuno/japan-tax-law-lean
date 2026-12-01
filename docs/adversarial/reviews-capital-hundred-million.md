# Independent adversarial review — CapitalHundredMillionThreshold

Produced by a second, independent re-extraction path (fresh Python JSON walk and hash recomputation), because delegated adversarial subagents are unavailable (usage limit).

### CapitalHundredMillionThreshold.lean — 防衛特別法人税省令 第五条（資本金一億円超）

独立再抽出により原文・施行版・ハッシュをヘッダーではなくスナップショットから再計算し、実装・仕様・証明を照合した。H/T/D/C/U の各軸で判定する。

- **H（反証可能仮説）**: 本規定は設立時の資本金等が一億円を超える非公益法人等を対象とする。これが誤りなら、needle の位置・金額・除外要件のいずれかが一致しない。
- **T（再現検査）**: 生データ `507M60000040031_20260414_508M60000040042.law.json` の SHA-256 を再計算し `a212171b4…f05f82` を得た（ヘッダー一致）。独立 JSON walk で needle は substring 1 回・exact leaf 1 回。`spec_literals = {100000000}` を確認し、`int_to_kanji(100000000) = 一億` が原文に存在する。
- **D（合否）**: PASS。「超える」は厳格であり、99,999,999 / 100,000,000 / 100,000,001 の境界と公益法人等フラグをカーネル決定で確認。`boundary_evidence_categories` は 4 種を検出。
- **C（対立解釈）**: 一億円ちょうどを含む読み、公益法人等を含む読みは closed examples により棄却。実装名を仕様が再利用する循環はなく `independent_spec_ok = True`。仕様は後継者シフトによる別定式を用い、普遍定理を定義的に等しいとしてカーネル検証した（`#print axioms` は公理非依存を表示）。
- **U（不確かさ）**: 原文転写の忠実性のみ。公益法人等の定義と実質的な特別税計算は未モデル化のまま保留（`LEGAL_REVIEW_PENDING`）。

追加確認: `example` 宣言 8 件、禁止トークン（sorry / admit / axiom / Classical.choice）0 件。

**判決**: 具体的な欠陥は検出されなかった。法的正确性の主張ではない。人間の法的レビューは保留とする。
