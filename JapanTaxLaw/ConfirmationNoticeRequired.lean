import JapanTaxLaw.TaxFinance

/-
# ConfirmationNoticeRequired — たばこ税法改正経過措置政令 第一条第三項（確認→通知義務）

Pinned source:
  Law id: 427CO0000000156
  Official title: たばこ税法の一部改正に伴う経過措置に関する政令
  Revision: 427CO0000000156_20250401_507CO0000000006
  sha256: 559e34c9935b430ff0f028315988950f81f8d4497e574bc811bc4c890d720c4d
  Statutory article: 第一条 (attr.Num = "1"), 第三項
  Normative unit id: NORM|cbfbf22991d9a8fb5e0ff5c19b476c1335f9323a154fdef83537685d0c0945a8

原文逐語（pinned, 一字一句改変なし, CONDITION, verbatim-unique in whole law）:
  「第三項の申請書の提出を受けた税務署長は、改正法附則第五十二条第六項の確認をしたときは、当該確認の内容を記載した書類により、その旨を当該申請書を提出した者に通知しなければならない。」

Variable contract:
  `received`, `confirmed : Bool`. `received` = 第三項の申請書の提出を受けた;
  `confirmed` = 改正法附則第五十二条第六項の確認をした.
  `noticeRequired received confirmed` holds iff both, in which case the
  authority （税務署長）must notify the applicant with a document containing
  the confirmation content. 

Scope: ONLY this conditional duty trigger. The content/form of the notice and
the confirmation itself are NOT MODELLED.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.ConfirmationNoticeRequired

def noticeRequired (received confirmed : Bool) : Bool := received && confirmed

theorem both_required_true : noticeRequired true true = true := by decide
theorem not_received : noticeRequired false true = false := by decide
theorem not_confirmed : noticeRequired true false = false := by decide
theorem neither : noticeRequired false false = false := by decide

end JapanTaxLaw.ConfirmationNoticeRequired
