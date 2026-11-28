import JapanTaxLaw.LocalTax72_43OfficesAtLeast3Inclusive

/-
# LocalTax72_43OfficesAtLeast3InclusiveSpec — independent spec for 地方税法 Num 72_43/2

Needle 「前項の規定は、三以上の支店、工場その他の事務所又は事業所（以下この項において「事業所等」という。）を有する法人で、その事業所等の二分の一以上に当たる事業所等につき、当該事業所等の所長、主任その他の当該事業所等に係る事業の主宰者又は当該主宰者の親族その他の当該主宰者と政令で定める特殊の関係のある個人（以下この項において「所長等」という。）が前に当該事業所等において個人として事業を営んでいた事実があり、かつ、当該所長等の有するその法人の株式の数又は出資の金額の合計額がその法人の発」.
The implementation uses `3 <= offices`; this independent spec states the
statutory INCLUSIVE boundary as `3 <= offices`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax72_43OfficesAtLeast3Inclusive

open JapanTaxLaw.TaxFinance

def specInScope (offices : Nat) : Prop := 3 <= offices

theorem agree_scope (offices : Nat) : inScope offices ↔ specInScope offices := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_43OfficesAtLeast3Inclusive
