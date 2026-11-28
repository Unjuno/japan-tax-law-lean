import JapanTaxLaw.LocalTax72_2CapitalOver200MStrictSpec

/- Kernel-decided boundary checks for 「法人との間に完全支配関係がある全ての特定法人が有する株式及び出資の全部を当該全ての特定法人のうちいずれか一のものが有するものとみなした場合において当該いずれか一のものと当該法人との間に当該いずれか一のものによる完全支配関係があることとなるときの当該法人のうち払込資本の額（地方税法等の一部を改正する法律（令和六年法律第四号）の公布の日以後に、特定親法人（当該事業年度において当該法人と他の法人との間に当該他の法人による完全支配関係がある場合における当該他の法人をいう。以下（２）に」. -/
namespace JapanTaxLaw.LocalTax72_2CapitalOver200MStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 199_999_999 = false := by decide  -- threshold_below
example : inScopeBool 200_000_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 200_000_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 200_000_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 200_000_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 200_000_001 ↔ specInScope 200_000_001 := agree_scope 200_000_001
example (capital : Nat) : inScope capital ↔ specInScope capital := agree_scope capital

end JapanTaxLaw.LocalTax72_2CapitalOver200MStrict
