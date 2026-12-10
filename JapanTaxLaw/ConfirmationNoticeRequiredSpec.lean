import JapanTaxLaw.ConfirmationNoticeRequired

/-
# ConfirmationNoticeRequiredSpec — independent spec

Pinned source: law 427CO0000000156, rev 427CO0000000156_20250401_507CO0000000006, verbatim 「第三項の申請書の提出を受けた税務署長は、改正法附則第五十二条第六項の確認をしたときは、当該確認の内容を記載した書類により、その旨を当該申請書を提出した者に通知しなければならない。」, norm NORM|cbfbf22991d9a8fb5e0ff5c19b476c1335f9323a154fdef83537685d0c0945a8.
Own re-formulated `if` chain; universal `agree_notice` ONLY bridge, axiom-free.
No statutory numeral in spec. Not modelled: notice contents, confirmation.
-/

namespace JapanTaxLaw.ConfirmationNoticeRequired

def specNoticeRequired (received confirmed : Bool) : Bool :=
  if received then confirmed else false

theorem agree_notice (r c : Bool) : noticeRequired r c = specNoticeRequired r c := by
  unfold noticeRequired specNoticeRequired
  cases r <;> cases c <;> rfl

example : specNoticeRequired true true = true := by decide

end JapanTaxLaw.ConfirmationNoticeRequired
