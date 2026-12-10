import JapanTaxLaw.ConfirmationNoticeRequiredSpec

namespace JapanTaxLaw.ConfirmationNoticeRequired
example : noticeRequired true true = true := by decide
example : noticeRequired true false = false := by decide
example : noticeRequired false true = false := by decide
example : noticeRequired false false = false := by decide
example : (if noticeRequired false false then 1 else 0) = 0 := by decide
example (r c : Bool) : noticeRequired r c = specNoticeRequired r c := agree_notice r c
end JapanTaxLaw.ConfirmationNoticeRequired
