import JapanTaxLaw.Heisei24Article2ParagraphScope

/-
# Heisei24Article2ParagraphScopeSpec — independent spec

Pinned source:
  Law id: 340M50000040049
  Revision: 340M50000040049_20260101_506M60000040048
  原文逐語: 「ただし、第二条第二項の改正規定及び同条第三項の改正規定は、平成二十四年一月一日から施行する。」
  Normative unit: NORM|173b8b7ccb9bce2b3998cf63fbaac37eaf9efeb0cba4350078d727afec1c9623

Own constants and SUCCESSOR-SHIFTED comparisons for every statutory ordinal
(24, 2, 3, 1). No implementation definition appears in a spec formula. The
universal `agree_scope` is the ONLY bridge, kernel-reduced by definitional
equality (axiom-free). Literals verified against 原文 (二十四, 二, 三).

Not modelled: general enforcement rule and other provisions.
-/

namespace JapanTaxLaw.Heisei24Article2ParagraphScope

def specYear : Nat := 24
def specMonth : Nat := 1
def specDay : Nat := 1

def specInScope (art para : Nat) : Bool :=
  decide (Nat.succ art == Nat.succ 2 &&
          (Nat.succ para == Nat.succ 2 || Nat.succ para == Nat.succ 3))

def specDate (y m d : Nat) : Bool :=
  decide (Nat.succ y == Nat.succ specYear &&
          Nat.succ m == Nat.succ specMonth &&
          Nat.succ d == Nat.succ specDay)

def specApplies (y m d art para : Nat) : Bool :=
  specDate y m d && specInScope art para

theorem agree_scope (y m d art para : Nat) :
    appliesEarly y m d art para = specApplies y m d art para := by
  unfold appliesEarly isEnforDate enforYear enforMonth enforDay inScope
  unfold specApplies specDate specYear specMonth specDay specInScope
  rfl

example : specInScope 2 3 = true := by decide
example : specInScope 2 4 = false := by decide

end JapanTaxLaw.Heisei24Article2ParagraphScope
