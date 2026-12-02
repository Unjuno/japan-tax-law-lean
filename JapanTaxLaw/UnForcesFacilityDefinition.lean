import JapanTaxLaw.TaxFinance

/-
# UnForcesFacilityDefinition — 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律 第二条第一項第六号 第二列第一句（国際連合の軍隊の構成員等の利用施設の定義）

Pinned source:
  Law id: 329AC0000000188
  Title: 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律
  Revision: 329AC0000000188_20260401_508AC0000000002 (CurrentEnforced, enforcement 2026-04-01)
  Raw snapshot: data/raw/329AC0000000188_20260401_508AC0000000002.law.json
  Article: 第二条 第一項 第六号
  Source path: LawBody[1]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/Item#6/ItemSentence/Column#2/Sentence#1
  Normative unit id: NORM|3f2a8da12d2428d8dec042c728a5413875a75031575be7ec79a612459ef44325

原文逐語（pinned, verbatim, CONDITION）:
  「派遣国の歳出外資金により国際連合の軍隊の使用する施設内に設置された諸機関のうち国際連合の軍隊が公認し、且つ、規制するもので、国際連合の軍隊の構成員及び軍属並びにこれらの者の家族（以下「国際連合の軍隊の構成員等」という。）の利用に供されるものをいう。」

Variable contract (computable slice):
  Four Bool flags, all required:
    org          = a 諸機関 located in a 国際連合の軍隊の使用する施設内 (set up by 派遣国の歳出外資金),
    recognized   = 国際連合の軍隊が公認し,
    regulated    = 且つ、規制するもので,
    forMembers   = 国際連合の軍隊の構成員及び軍属並びにこれらの者の家族の利用に供されるもの.
  `unForcesFacility org recognized regulated forMembers` = conjunction; output `true` iff all four hold.
  Unit: discrete Bool flags; domain: Bool × Bool × Bool × Bool; result Bool.

Scope: ONLY the boolean conjunction inside this definition is modelled.  Whether a concrete organization is a 諸機関, whether it is located in a UN-force facility funded by 派遣国の歳出外資金, what 公認/規制 legally require, who are 構成員/軍属/家族, the downstream 地方税法の臨時特例 effect, and cross-law application are NOT MODELLED here (separate units).  No statutory numeral occurs in this clause; nothing is matched by number.

No `sorry`, `admit`, `axiom`, `omega`, `simp`, or `Classical.choice`.
-/

namespace JapanTaxLaw.UnForcesFacilityDefinition

/-- 国際連合の軍隊の構成員等の利用施設として数えられるか（全条件の合取）。 -/
def unForcesFacility (org recognized regulated forMembers : Bool) : Bool :=
  org && recognized && regulated && forMembers

end JapanTaxLaw.UnForcesFacilityDefinition
