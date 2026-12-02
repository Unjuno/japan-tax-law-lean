import JapanTaxLaw.TaxFinance

/-
# Heisei24Article2ParagraphScope — 国税質問検査章規則 附則第一条ただし書（第二条二・三項の早期施行）

Pinned source:
  Law id: 340M50000040049
  Official title: 国税質問検査章規則
  Law type: Ministry of Finance Ordinance (省令)
  Revision: 340M50000040049_20260101_506M60000040048
  Raw snapshot: data/raw/340M50000040049_20260101_506M60000040048.law.json
  sha256: 85479255cb9ae4aa32c25da49c3e8a16e5e1778184202f06eb484278418b7224
  Statutory article: 附則 第一条 (Sentence 2)
  Normative unit id: NORM|173b8b7ccb9bce2b3998cf63fbaac37eaf9efeb0cba4350078d727afec1c9623

原文逐語（pinned, 一字一句改変なし, EXCEPTION, verbatim-unique in whole law）:
  「ただし、第二条第二項の改正規定及び同条第三項の改正規定は、平成二十四年一月一日から施行する。」

Variable contract:
  `y m d : Nat` — Japanese-era date components (平成24 = 24, 一 = 1, 一 = 1).
  `art`, `para : Nat` — article and paragraph ordinals of a candidate
  amended provision. The early enforcement applies exactly on (24,1,1)
  to (art=2, para=2) and (art=2, para=3).

Scope: ONLY this early-enforcement exception. The general enforcement rule
for the remaining provisions and other articles are NOT MODELLED.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.Heisei24Article2ParagraphScope

def enforYear : Nat := 24
def enforMonth : Nat := 1
def enforDay : Nat := 1

def inScope (art para : Nat) : Bool :=
  decide (art == 2 && (para == 2 || para == 3))

def isEnforDate (y m d : Nat) : Bool :=
  decide (y == enforYear && m == enforMonth && d == enforDay)

def appliesEarly (y m d art para : Nat) : Bool :=
  isEnforDate y m d && inScope art para

theorem para2_in : inScope 2 2 = true := by decide
theorem para3_in : inScope 2 3 = true := by decide
theorem para1_out : inScope 2 1 = false := by decide
theorem para4_out : inScope 2 4 = false := by decide
theorem art3_out : inScope 3 2 = false := by decide

end JapanTaxLaw.Heisei24Article2ParagraphScope
