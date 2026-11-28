import JapanTaxLaw.TaxFinance

/-
# LocalTax72_43OfficesAtLeast3Inclusive — pinned clause 「前項の規定は、三以上の支店、工場その他の事務所又は事業所（以下この項において「事業所等」という。）を有する法人で、その事業所等の二分の一以上に当たる事業所等につき、当該事業所等の所長、主任その他の当該事業所等に係る事業の主宰者又は当該主宰者の親族その他の当該主宰者と政令で定める特殊の関係のある個人（以下この項において「所長等」という。）が前に当該事業所等において個人として事業を営んでいた事実があり、かつ、当該所長等の有するその法人の株式の数又は出資の金額の合計額がその法人の発」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_43, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|409d6723ecea594f04c9c59a3fb59a3a31343ba7c4c2446515ef458b7f6d5e49.
原文逐語: 「前項の規定は、三以上の支店、工場その他の事務所又は事業所（以下この項において「事業所等」という。）を有する法人で、その事業所等の二分の一以上に当たる事業所等につき、当該事業所等の所長、主任その他の当該事業所等に係る事業の主宰者又は当該主宰者の親族その他の当該主宰者と政令で定める特殊の関係のある個人（以下この項において「所長等」という。）が前に当該事業所等において個人として事業を営んでいた事実があり、かつ、当該所長等の有するその法人の株式の数又は出資の金額の合計額がその法人の発」
Scope: ONLY the 三以上 (three or more branch offices/factories/other offices) INCLUSIVE office-count floor in 地方税法 art. 72_43(2). The 二分の一以上 and 三分の二以上 shareholding ratios, the 所長等 past-business and 容認 conditions, the 事業税負担不当減少 result element and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_43OfficesAtLeast3Inclusive

open JapanTaxLaw.TaxFinance

/-- 「三以上」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (offices : Nat) : Prop := 3 <= offices

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (offices : Nat) : Bool := decide (3 <= offices)

end JapanTaxLaw.LocalTax72_43OfficesAtLeast3Inclusive
