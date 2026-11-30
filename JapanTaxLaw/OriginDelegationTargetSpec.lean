import JapanTaxLaw.OriginDelegationTarget

/-
# OriginDelegationTargetSpec — independent spec for 第一条第三項（原産地の委任先）

Pinned source:
  Law id: 429CO0000000324
  Revision: 429CO0000000324_20180331_430CO0000000121
  原文逐語: 「この政令における原産地については、関税法施行令（昭和二十九年政令第百五十号）第四条の二第四項に定めるところによる。」
  Normative unit: NORM|99720d5a635a331809eab5f61fdd9ded7e34eaec176c9a498a331cd11c709173

This module carries its OWN statutory constants and SUCCESSOR-SHIFTED
comparisons for every transcribed ordinal (29, 150, 4, 2, 4). No
implementation definition appears inside the spec formula. The universal
`agree_delegation_target` theorem is the ONLY bridge, kernel-reduced by
definitional equality (axiom-free).

All spec literals verified against 原文 kanji: 二十九 (29), 百五十 (150),
四 (4), 二 (2). 年 / 号 / 条 / 項 are units, not statutory numerals.

Not modelled: substantive rules of the referenced ordinance.
-/

namespace JapanTaxLaw.OriginDelegationTarget

def specYear : Nat := 29
def specOrder : Nat := 150
def specArticle : Nat := 4
def specSubArticle : Nat := 2
def specParagraph : Nat := 4

def specIsTarget (year order art sub para : Nat) : Bool :=
  decide (Nat.succ year == Nat.succ specYear &&
          Nat.succ order == Nat.succ specOrder &&
          Nat.succ art == Nat.succ specArticle &&
          Nat.succ sub == Nat.succ specSubArticle &&
          Nat.succ para == Nat.succ specParagraph)

theorem agree_delegation_target (year order art sub para : Nat) :
    isDelegationTarget year order art sub para = specIsTarget year order art sub para := by
  unfold isDelegationTarget targetYear targetOrder targetArticle targetSubArticle targetParagraph
  unfold specIsTarget specYear specOrder specArticle specSubArticle specParagraph
  rfl

example : specIsTarget 29 150 4 2 4 = true := by decide
example : specIsTarget 29 150 4 2 3 = false := by decide

end JapanTaxLaw.OriginDelegationTarget
