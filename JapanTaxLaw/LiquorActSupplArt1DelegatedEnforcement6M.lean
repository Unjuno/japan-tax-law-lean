import JapanTaxLaw.TaxFinance

/-!
# LiquorActSupplArt1DelegatedEnforcement6M

Pinned unit: `NORM|057c601cfdf33257bae52e2d98073671a7f6162d8e56c64fe34a1626029fc7c9`.
Source: 酒税の保全及び酒類業組合等に関する法律, revision
`328AC0000000007_20250601_504AC0000000068`, supplementary Article 1(1).
Raw SHA-256: `0ef7ec85253d46a1c0fb505342fbf16e0b5a10b18fa0911766211b4ad1695699`.

The sentence delegates the commencement day to Cabinet Order and caps the
elapsed month count from promulgation at six. The actual appointed date and
calendar-month calculation are caller-established; this module tests the
delegation flag and the supplied month count only.
-/

namespace JapanTaxLaw.LiquorActSupplArt1DelegatedEnforcement6M

/-- 六月: inclusive upper bound on the caller-supplied elapsed month count. -/
def windowMonths : Nat := 6

/-- A Cabinet-Order-appointed commencement day is permitted within six months. -/
def commencementPermitted (appointedByCabinetOrder : Bool) (elapsedMonths : Nat) : Bool :=
  appointedByCabinetOrder && decide (elapsedMonths <= windowMonths)

theorem windowMonths_value : windowMonths = 6 := rfl

end JapanTaxLaw.LiquorActSupplArt1DelegatedEnforcement6M
