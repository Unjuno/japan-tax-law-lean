import JapanTaxLaw.LocalTax72_43OfficesAtLeast3InclusiveSpec

/- Kernel-decided boundary checks for 「前項の規定は、三以上の支店、工場その他の事務所又は事業所（以下この項において「事業所等」という。）を有する法人で、その事業所等の二分の一以上に当たる事業所等につき、当該事業所等の所長、主任その他の当該事業所等に係る事業の主宰者又は当該主宰者の親族その他の当該主宰者と政令で定める特殊の関係のある個人（以下この項において「所長等」という。）が前に当該事業所等において個人として事業を営んでいた事実があり、かつ、当該所長等の有するその法人の株式の数又は出資の金額の合計額がその法人の発」. -/
namespace JapanTaxLaw.LocalTax72_43OfficesAtLeast3Inclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 2 = false := by decide  -- threshold_below
example : inScopeBool 3 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 4 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 3 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 2 := by unfold inScope; decide  -- outside (Prop)
example : inScope 3 ↔ specInScope 3 := agree_scope 3
example (offices : Nat) : inScope offices ↔ specInScope offices := agree_scope offices

end JapanTaxLaw.LocalTax72_43OfficesAtLeast3Inclusive
