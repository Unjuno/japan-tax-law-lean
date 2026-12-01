import JapanTaxLaw.TaxFinance

/-
# Reiwa5ElectionCondition — 能登半島地震災害臨時特例法 第三条第二項（令和五年分・選択記載要件）

Pinned source:
  Law id: 506AC0000000001
  Official title: 令和六年能登半島地震災害の被災者に係る所得税法及び災害被害者に対する租税の減免、徴収猶予等に関する法律の臨時特例に関する法律
  Law type: Act (法律)
  Revision: 506AC0000000001_20240221_000000000000000
  Raw snapshot: data/raw/506AC0000000001_20240221_000000000000000.law.json
  sha256: ca026cd79404da9c243454e1aaac46352123ee797afb673654386fd765fabe18
  Statutory article: 第三条 (attr.Num = "3"), 第二項
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:3/Article#3/
               Paragraph#2/ParagraphSentence/Sentence
  Normative unit id: NORM|17614fe65e0bd64b4e8b6eb8755b958aa45de6b4aa53b38d7a2a6005b807cc26

原文逐語（pinned, 一字一句改変なし, CONDITION, verbatim-unique in whole law）:
  「前項の規定は、令和五年分の確定申告書、修正申告書又は更正請求書に同項の規定の適用を受けようとする旨の記載がある場合に限り、適用する。」

Variable contract:
  `year : Nat` — the Japanese-era tax year of the return (令和5 = 5),
  unit: era year. `elected : Bool` — true exactly when the return
  (確定申告書 / 修正申告書 / 更正請求書) contains the statement that the
  taxpayer elects to apply 前項. The election requirement is uniform across
  the three enumerated return kinds, so one Bool suffices; the kinds are
  caller-established and NOT separately enumerated in this model.

Scope: ONLY the gate 「令和五年分 … 記載がある場合に限り、適用する」.
The substantive rule of 前項 and the other paragraphs are NOT MODELLED.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.Reiwa5ElectionCondition

/-- 令和五年 = 5 (era year, Nat). -/
def eligibleYear : Nat := 5

/-- 令和五年分か。 -/
def isEligibleYear (year : Nat) : Bool :=
  decide (year == eligibleYear)

/-- 前項の適用条件: 令和五年分 かつ 選択記載あり。 -/
def applies (year : Nat) (elected : Bool) : Bool :=
  isEligibleYear year && elected

theorem year5_with_election : applies 5 true = true := by decide
theorem year5_without_election : applies 5 false = false := by decide
theorem year4_excluded : applies 4 true = false := by decide
theorem year6_excluded : applies 6 true = false := by decide

end JapanTaxLaw.Reiwa5ElectionCondition
