# Independent adversarial review — UnForcesLocalTaxEnforcementDateReiwa1

Produced by a second, independent re-extraction path (fresh Python JSON walk and hash recomputation), because delegated adversarial subagents are unavailable (usage limit).

### UnForcesLocalTaxEnforcementDateReiwa1.lean — 国連軍地位協定地方税法特例法 附則第一条（令和元年十月一日施行）

独立再抽出により原文・施行版・ハッシュをヘッダーではなくスナップショットから再計算し、実装・仕様・証明を照合した。H/T/D/C/U の各軸で判定する。

- **H（反証可能仮説）**: 本規定は施行日を令和元年十月一日と定める。これが誤りなら、needle の位置・日付・法令のいずれかが一致しない。
- **T（再現検査）**: 生データ `329AC0000000188_20260401_508AC0000000002.law.json`（29,305 bytes）の SHA-256 を再計算し `0b656810…71361` を得た（ヘッダー一致）。独立 JSON walk で needle は substring 1 回・exact leaf 1 回（パス `law_full_text/children[1]/children[12]/children[1]/children[2]/children[1]/children[0]/children[0]`）。`children[12]` は SupplProvision。Title は正式名と一致、`CurrentEnforced`。本資料は既存の昭和35年施行日モデルとは別の規範単位である。
- **D（合否）**: PASS。`int_to_kanji(1)=一`、`int_to_kanji(10)=十` を確認し、`spec_literals = {10}` が原文で検証された（一は構造数字として除外）。日付三つ組 (1,10,1) を包括し、月・日の異なる場合を closed example で棄却する。
- **C（対立解釈）**: 異なる年月日を許容する読みは closed examples により棄却。実装名を仕様が再利用する循環はなく `independent_spec_ok = True`。仕様は後継者シフトによる別定式を用い、普遍定理を definitionally equal としてカーネル検証した。
- **U（不確かさ）**: 原文転写の忠実性のみ。西暦換算、他の附則条項、施行に関する一般規則は未モデル化のまま保留（`LEGAL_REVIEW_PENDING`）。

追加確認: `example` 宣言 7 件、境界カテゴリ 4 種、禁止トークン 0 件、`#print axioms` により定理が公理非依存。

**判決**: 具体的な欠陥は検出されなかった。法的正确性の主張ではない。人間の法的レビューは保留とする。
