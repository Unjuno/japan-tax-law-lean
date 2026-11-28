import JapanTaxLaw.TaxFinance

/-
# LocalTax72_2CapitalOver200MStrict — pinned clause 「法人との間に完全支配関係がある全ての特定法人が有する株式及び出資の全部を当該全ての特定法人のうちいずれか一のものが有するものとみなした場合において当該いずれか一のものと当該法人との間に当該いずれか一のものによる完全支配関係があることとなるときの当該法人のうち払込資本の額（地方税法等の一部を改正する法律（令和六年法律第四号）の公布の日以後に、特定親法人（当該事業年度において当該法人と他の法人との間に当該他の法人による完全支配関係がある場合における当該他の法人をいう。以下（２）に」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|0b354c0daa5fe97a6958c9343e65b0435beafa92cdd1531f4a8a686b84d1ce8d.
原文逐語: 「法人との間に完全支配関係がある全ての特定法人が有する株式及び出資の全部を当該全ての特定法人のうちいずれか一のものが有するものとみなした場合において当該いずれか一のものと当該法人との間に当該いずれか一のものによる完全支配関係があることとなるときの当該法人のうち払込資本の額（地方税法等の一部を改正する法律（令和六年法律第四号）の公布の日以後に、特定親法人（当該事業年度において当該法人と他の法人との間に当該他の法人による完全支配関係がある場合における当該他の法人をいう。以下（２）に」
Scope: ONLY the 二億円を超える (adjusted paid-in capital > 200000000) STRICT floor for the 完全支配関係/配当・払戻し exception in 地方税法 art. 72_2(1) item (2). The みなし共有 stock condition, the 剰余金の配当又は出資の払戻し adjustment, the （１）に掲げる法人 carve-out and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_2CapitalOver200MStrict

open JapanTaxLaw.TaxFinance

/-- 「二億円を超える」 — statutory threshold literal 200_000_000; STRICT boundary. -/
def inScope (capital : Nat) : Prop := 200_000_000 < capital

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (capital : Nat) : Bool := decide (200_000_000 < capital)

end JapanTaxLaw.LocalTax72_2CapitalOver200MStrict
