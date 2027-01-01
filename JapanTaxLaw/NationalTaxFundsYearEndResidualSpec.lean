import JapanTaxLaw.TaxFinance

/-!
Independent signed-arithmetic specification of the pinned Article 139(2) clause.
Law `329M50000040039`, revision `329M50000040039_20260924_508M60000040059`.
Raw SHA-256 `b781497137bc1b026f06a18fc973d3cc6e48e315dc432d99dd84f1f1b08058df`.
Exact source sentence: 「前項に規定する国税資金勘定及び還付資金勘定の毎年度における受入金額の総額から支払金額の総額を控除した残余の額は、これを払い出し、翌年度の各勘定の受入れとして整理するものとする。」
-/
namespace JapanTaxLaw.NationalTaxFundsYearEndResidualSpec

def specSourceText : String := "前項に規定する国税資金勘定及び還付資金勘定の毎年度における受入金額の総額から支払金額の総額を控除した残余の額は、これを払い出し、翌年度の各勘定の受入れとして整理するものとする。"

def specResidual (receipts payments : Nat) : Int :=
  Int.ofNat receipts - Int.ofNat payments

def specDisposition (fiscalYear receipts payments : Nat) : Nat × Int × Int :=
  (fiscalYear + 1, specResidual receipts payments, specResidual receipts payments)

theorem residual_balance (receipts payments : Nat) :
    Int.ofNat receipts = Int.ofNat payments + specResidual receipts payments := by
  unfold specResidual
  omega

end JapanTaxLaw.NationalTaxFundsYearEndResidualSpec
