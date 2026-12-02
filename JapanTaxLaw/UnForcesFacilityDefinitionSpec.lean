import JapanTaxLaw.UnForcesFacilityDefinition

/-
# UnForcesFacilityDefinitionSpec — independent spec for 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律 第二条第一項第六号

Declared statutory scope:
  Law id: 329AC0000000188, revision 329AC0000000188_20260401_508AC0000000002
  Article: 第二条 第一項 第六号 第二列第一句 — only the boolean conjunction in the definition.

The implementation transcribes the conjunction as `a && b && c && d`.
This spec transcribes the SAME condition independently as a nested
`if … = true` chain returning `forMembers`, a structurally different form,
and no implementation definition is reused in any `spec*` def.  The universal
agreement theorem is proved by `cases` + `rfl` only; no axiom is introduced,
and neither `omega` nor `simp` is used.

Not modelled: whether a concrete organization satisfies any single flag, the
legal content of 諸機関 / 施設内 / 歳出外資金 / 公認 / 規制 / 構成員等, the
downstream 地方税法 effect, other articles, and human legal determination.
-/

namespace JapanTaxLaw.UnForcesFacilityDefinition

/-- Independent transcription: nested `if`-then-else instead of `&&` chain. -/
def specUnForcesFacility (org recognized regulated forMembers : Bool) : Bool :=
  if org = true then
    if recognized = true then
      if regulated = true then
        forMembers
      else
        false
    else
      false
  else
    false

/-- Universal, axiom-free kernel correspondence for every flag combination. -/
theorem agree_unForcesFacility
    (org recognized regulated forMembers : Bool) :
    unForcesFacility org recognized regulated forMembers =
      specUnForcesFacility org recognized regulated forMembers := by
  cases org <;> cases recognized <;> cases regulated <;> cases forMembers <;> rfl

end JapanTaxLaw.UnForcesFacilityDefinition
