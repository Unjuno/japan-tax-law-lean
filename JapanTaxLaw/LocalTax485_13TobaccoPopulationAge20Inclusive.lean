import JapanTaxLaw.TaxFinance

/-
# LocalTax485_13TobaccoPopulationAge20Inclusive — pinned clause 「市町村（特別区を含む。以下この項において同じ。）は、当該市町村に納付された当該年度のたばこ税（特別区たばこ税を含む。以下この項において同じ。）の額に相当する額が、当該年度の前々年度の全国のたばこ税の額の合計額に当該市町村のたばこ消費基礎人口（公表された最近の国勢調査の結果による当該市町村の二十歳以上の人口及び当該市町村以外の市町村に居住する者であつて当該市町村において従業し、又は当該市町村へ通学する者のうち二十歳以上のものの人口の合計をいう。以下この条において同じ。）に二を乗」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 485_13, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|7ee20de2a78ef1a21df3e6f0639394ac77ec7a85f27926a26f18c1a79cb7566f.
原文逐語: 「市町村（特別区を含む。以下この項において同じ。）は、当該市町村に納付された当該年度のたばこ税（特別区たばこ税を含む。以下この項において同じ。）の額に相当する額が、当該年度の前々年度の全国のたばこ税の額の合計額に当該市町村のたばこ消費基礎人口（公表された最近の国勢調査の結果による当該市町村の二十歳以上の人口及び当該市町村以外の市町村に居住する者であつて当該市町村において従業し、又は当該市町村へ通学する者のうち二十歳以上のものの人口の合計をいう。以下この条において同じ。）に二を乗」
Scope: ONLY the 二十歳以上 (population aged 20 or over) INCLUSIVE age floor in 地方税法 art. 485_13(1) for the たばこ消費基礎人口 computation. The 前々年度 全国額, the 従業・通学 carve-out, the 特別区 inclusion and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax485_13TobaccoPopulationAge20Inclusive

open JapanTaxLaw.TaxFinance

/-- 「二十歳以上」 — statutory threshold literal 20; INCLUSIVE boundary. -/
def inScope (age : Nat) : Prop := 20 <= age

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (age : Nat) : Bool := decide (20 <= age)

end JapanTaxLaw.LocalTax485_13TobaccoPopulationAge20Inclusive
