import Std
import JapanTaxLaw.TaxFinance

/-
# QuotaApplicationCopyCountTwo — 酒類用粗留アルコール等の関税割当制度に関する省令 第一条 第一項
（関税割当申請書の提出部数は二通とする）

Pinned sources:
  Law id: 347M50000040023 (酒類用粗留アルコール等の関税割当制度に関する省令)
  Revision: 347M50000040023_20010106_412M50000040069
  Raw snapshot: data/raw/347M50000040023_20010106_412M50000040069.law.json
  Article 1, Paragraph 1, ParagraphSentence, Sentence.
  Normative unit: NORM|0347fc3ed61288c059b0a3908632ae47264ceb908340ba68b4c5ec7c8f82ff30

Verbatim 原文 needle (scoped main Article 1, 96 chars):
  「関税割当制度に関する政令（昭和三十六年政令第百五十三号。以下「令」という。）第二条第一項の関税割当申請書の様式は、別記様式第一によるものとし、その提出部数は二通とする。」

Variable contract:
  copiesRequired = 二 = 2 (the number of copies of the application to submit)
  other article/year/form numbers (三十六年, 百五十三号, 第二条第一項, 様式第一)
  are references, NOT the statutory numeric rule.

Out of scope: the prescribed form (別記様式第一), the referenced cabinet order
and its art. 2 §1, filing deadlines/fees/rates/exemptions, other laws and legal
effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.QuotaApplicationCopyCountTwo

/-- 原文の「二」= 2（提出部数）。 -/
def copiesRequired : Nat := 2

theorem copies_is_two : copiesRequired = 2 := rfl
theorem one_copy_insufficient : 1 != copiesRequired := by decide
theorem two_copies_ok : 2 = copiesRequired := by decide
theorem three_copies_not_statutory : 3 != copiesRequired := by decide

end JapanTaxLaw.QuotaApplicationCopyCountTwo
