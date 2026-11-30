import JapanTaxLaw.TaxFinance

/-
# UnForcesLocalTaxEnforcementDateReiwa1 — 国連軍地位協定地方税法特例法 附則第一条（令和元年十月一日施行）

Pinned source:
  Law id: 329AC0000000188
  Official title: 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律
  Law type: Act (法律)
  Revision: 329AC0000000188_20260401_508AC0000000002
  Raw snapshot: data/raw/329AC0000000188_20260401_508AC0000000002.law.json
  sha256: 0b656810c359c5f15abac674f5dce950efb361000335fcc70ae8926b9ef71361
  Statutory article: 附則 第一条 (Supplementary Provision art. 1)
  Source path: LawBody[12]/SupplProvision/SupplProvision[1]/Article:1/Article#1/
               Paragraph#1/ParagraphSentence/Sentence#1
  Normative unit id: NORM|4303a6182f29bd933ffe0e2e380d797092080be2e5ae9b041074114820723301

原文逐語（pinned, 一字一句改変なし, REFERENCE, verbatim-unique in whole law）:
  「この法律は、令和元年十月一日から施行する。」

Variable contract:
  `eraYear`, `month`, `day : Nat` are the Japanese-era year, calendar month and
  calendar day of the enforcement date (令和元 = 1, 十 = 10, 一 = 1).
  `isEnforcementDate y m d : Bool` holds exactly at (1, 10, 1).

Scope: ONLY the fixed enforcement date stated in this supplementary provision
is modelled. Gregorian conversion and other supplementary articles are NOT
MODELLED (caller-established).

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.UnForcesLocalTaxEnforcementDateReiwa1

def enforcementEraYear : Nat := 1
def enforcementMonth : Nat := 10
def enforcementDay : Nat := 1

def isEnforcementDate (y m d : Nat) : Bool :=
  decide (y == enforcementEraYear && m == enforcementMonth && d == enforcementDay)

theorem at_date_true : isEnforcementDate 1 10 1 = true := by
  unfold isEnforcementDate enforcementEraYear enforcementMonth enforcementDay
  decide

theorem wrong_month_false : isEnforcementDate 1 9 1 = false := by
  unfold isEnforcementDate enforcementEraYear enforcementMonth enforcementDay
  decide

theorem wrong_day_false : isEnforcementDate 1 10 2 = false := by
  unfold isEnforcementDate enforcementEraYear enforcementMonth enforcementDay
  decide

end JapanTaxLaw.UnForcesLocalTaxEnforcementDateReiwa1
