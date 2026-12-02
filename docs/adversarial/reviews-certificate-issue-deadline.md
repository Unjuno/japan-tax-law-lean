# Independent adversarial review — CertificateIssueDeadlineWithin15

Produced by a second, independent re-extraction path (fresh Python JSON walk and hash recomputation), because delegated adversarial subagents are unavailable (usage limit).

### CertificateIssueDeadlineWithin15.lean — 証明書発給省令 第二条第四項（受理日から十五日以内）

独立再抽出により原文・施行版・ハッシュをヘッダーではなくスナップショットから再計算し、実装・仕様・証明を照合した。H/T/D/C/U の各軸で判定する。

- **H（反証可能仮説）**: 本規定は証明書の交付を経済産業大臣の受理日から十五日以内と定める。これが誤りなら、needle の位置・日数・法令のいずれかが一致しない。
- **T（再現検査）**: 生データ `420M60000400040_20240301_506M60000400008.law.json` の SHA-256 を再計算し `a1d170cf…f3bdb` を得た（ヘッダー一致）。独立 JSON walk で needle は substring 1 回・exact leaf 1 回。Title は正式名と一致、`CurrentEnforced`。`int_to_kanji(15)=十五` を確認し、`spec_literals = {15}` が原文で検証された。
- **D（合否）**: PASS。変数契約（受理日・交付日は Nat の日数、単位は日、`d - a` は `a <= d` ガードで保護）を明示。境界は 14 / 15 / 16 日および受理日前 (`withinDeadline 5 4 = false`) をカーネル決定で確認。`boundary_evidence_categories` は 6 種（zero, small_input, threshold_below, threshold_at, threshold_above, saturation）を検出。
- **C（対立解釈）**: 16 日目や受理日前の交付を許容する読みは closed examples により棄却。実装名を仕様が再利用する循環はなく `independent_spec_ok = True`。仕様は後継者シフトによる別定式を用い、普遍定理を定義的に等しいとしてカーネル検証した（`#print axioms` は公理非依存を表示）。
- **U（不確かさ）**: 原文転写の忠実性のみ。暦の扱い、第一項の特定、経済産業大臣の他の権限は未モデル化のまま保留（`LEGAL_REVIEW_PENDING`）。

追加確認: `example` 宣言 11 件、禁止トークン（sorry / admit / axiom / Classical.choice）0 件。

**判決**: 具体的な欠陥は検出されなかった。法的正确性の主張ではない。人間の法的レビューは保留とする。
