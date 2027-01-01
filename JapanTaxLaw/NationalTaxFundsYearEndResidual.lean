import JapanTaxLaw.TaxFinance

/-!
# NationalTaxFundsYearEndResidual — 国税収納金整理資金事務取扱規則139条2項

Pinned normative unit `NORM|209041f44c26ba298c4465c5469e187c8b9ea97e74db72fa147f6f8c76eb4a82`.
Law `329M50000040039`, revision `329M50000040039_20260924_508M60000040059`, Article 139(2).
Source path: `LawBody[3]/MainProvision/MainProvision[5]/Article:139/Article#139/Paragraph#2/ParagraphSentence/Sentence#1`.
The model keeps the annual net residual signed, so it does not silently clamp a
deficit to zero. The clause is represented per account; whether the statutory
wording aggregates the two account balances is recorded as a legal review
question in the unit documentation.
-/

namespace JapanTaxLaw.NationalTaxFundsYearEndResidual

def sourceText : String := "前項に規定する国税資金勘定及び還付資金勘定の毎年度における受入金額の総額から支払金額の総額を控除した残余の額は、これを払い出し、翌年度の各勘定の受入れとして整理するものとする。"

inductive Account
  | nationalTaxFund
  | refundFund
  deriving DecidableEq, Repr

structure AnnualAccountTotals where
  account : Account
  fiscalYear : Nat
  receipts : Nat
  payments : Nat
  deriving DecidableEq, Repr

/-- Annual net amount of receipts minus payments, without an implicit floor. -/
def residualAmount (totals : AnnualAccountTotals) : Int :=
  Int.ofNat totals.receipts - Int.ofNat totals.payments

/-- The clause's two accounting effects for one account's annual totals:
withdraw the residual and book the same amount as next year's receipts. -/
def disposition (totals : AnnualAccountTotals) : Nat × Int × Int :=
  (totals.fiscalYear + 1, residualAmount totals, residualAmount totals)

theorem receipt_payment_balance (receipts payments : Nat) :
    Int.ofNat receipts = Int.ofNat payments + (Int.ofNat receipts - Int.ofNat payments) := by
  omega

theorem disposition_uses_next_year (totals : AnnualAccountTotals) :
    (disposition totals).1 = totals.fiscalYear + 1 := rfl

theorem disposition_withdrawal_equals_receipt (totals : AnnualAccountTotals) :
    (disposition totals).2.1 = (disposition totals).2.2 := rfl

end JapanTaxLaw.NationalTaxFundsYearEndResidual
