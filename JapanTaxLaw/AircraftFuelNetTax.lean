import JapanTaxLaw.TaxFinance

/-!
# AircraftFuelNetTax — 航空機燃料税法 art.14(1)(4)（前号税額を控除した納付すべき税額）モデル

Sources (pinned):
  Law id: 347AC0000000007
  Revision: 347AC0000000007_20250601_504AC0000000068
  Raw snapshot: data/raw/347AC0000000007_20250601_504AC0000000068.law.json
  SHA-256 (raw bytes): de83a01b558cca9d07af779b71416c9d15d5e62ecabfefcb00eb9e1cd18dbbde
  Raw file size: 54627 bytes; verbatim needle occurs exactly once in the law.
  Norm unit: NORM|31853737b54418463cfebedef7cb3e1b726b7dcc8b6a90af037e37aa1372c385
  Source path: LawBody[2]/MainProvision/MainProvision[3]/Article:14/Article#14/Paragraph#1/Item#4/ItemSentence/Sentence#1

原文逐語（当該号）:
  「第二号に掲げる航空機燃料税額から前号に掲げる航空機燃料税額を控除した金額に相当する航空機燃料税額（以下「納付すべき税額」という。）」

Variable contract (unit: 円, Nat):
  second    := 第二号に掲げる航空機燃料税額
  preceding := 前号に掲げる航空機燃料税額
  控除した金額 := saturating subtraction `second - preceding`; when the
                 minuend does not exceed the subtrahend the result is zero.
  納付すべき税額 := the resulting amount (the clause's defined term).

Scope: ONLY the explicit subtraction defining 納付すべき税額 is modelled.
The amounts listed in 第一号〜第三号, their computation, and any other
articles are NOT MODELLED. Human legal review remains LEGAL_REVIEW_PENDING.
No `sorry`, `admit`, `axiom`, `omega`, `Classical.choice`.
-/
namespace JapanTaxLaw.AircraftFuelNetTax

/-- 納付すべき税額 = 第二号税額 − 前号税額（零を下回れば零）。
    Lean の Nat 減算は zero-saturating なので追加の下限処理は不要。 -/
def netTaxAmount (second preceding : Nat) : Nat :=
  second - preceding

end JapanTaxLaw.AircraftFuelNetTax
