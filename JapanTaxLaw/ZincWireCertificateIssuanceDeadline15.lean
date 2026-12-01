import Std
import JapanTaxLaw.TaxFinance

/-
# ZincWireCertificateIssuanceDeadline15 — 溶融亜鉛めっき鉄線証明書発給省令 第二条 第四項
（申請を受理した日から十五日以内に証明書の交付をする）

Pinned sources:
  Law id: 504M60000400091 (溶融亜鉛めっき鉄線に対して課する不当廉売関税に
    関する政令第一条第一項第一号に規定する電気めっきによる工程を経て製造
    した亜鉛めっき鉄線である旨の証明書の発給に関する省令)
  Revision: 504M60000400091_20221208_000000000000000
  Raw snapshot: data/raw/504M60000400091_20221208_000000000000000.law.json
  Article 2, Paragraph 4, ParagraphSentence, Sentence 1.
  Normative unit: NORM|a8f81445fe007b22db053af0992d1dfcc0e98f782cc7e9337547b824c6810abd

Verbatim 原文 needle (scoped main Article 2, 404 chars):
  「第一項の規定による証明書の交付は、同項の申請を経済産業大臣が受理した日から十五日以内にするものとする。」

Variable contract (day indices; caller establishes the calendar convention):
  acceptDay = 経済産業大臣が申請を受理した日
  issueDay  = 証明書を交付した日
  dayLimit  = 十五 = 15
  within15 acceptDay issueDay =
      acceptDay <= issueDay && issueDay - acceptDay <= dayLimit

The explicit acceptDay guard prevents Nat subtraction saturation from wrongly
accepting issuance before acceptance.

Out of scope: application formalities (art. 1), the acceptance act itself,
paragraphs 2–3 refusal/notification, the electrolysis-process finding, other
articles and legal effects. Caveat: the same clause text is pinned for two
other 省令 (one formalized earlier as CertificateIssueWithinFifteenDays...);
this is a distinct law/revision/cell pin, not a novelty claim.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.ZincWireCertificateIssuanceDeadline15

/-- 原文の「十五」= 15（日）。 -/
def dayLimit : Nat := 15

/-- 受理日から十五日以内（受理前は不許、上限 inclusive）。 -/
def within15 (acceptDay issueDay : Nat) : Bool :=
  acceptDay <= issueDay && issueDay - acceptDay <= dayLimit

theorem limit_is_15 : dayLimit = 15 := rfl

theorem same_day : within15 0 0 = true := by decide
theorem at_limit : within15 0 15 = true := by decide
theorem past_limit : within15 0 16 = false := by decide
theorem shifted_ok : within15 10 25 = true := by decide
theorem shifted_past : within15 10 26 = false := by decide
theorem before_acceptance : within15 10 9 = false := by decide

end JapanTaxLaw.ZincWireCertificateIssuanceDeadline15
