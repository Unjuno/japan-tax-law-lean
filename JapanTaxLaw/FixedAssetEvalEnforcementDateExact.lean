import JapanTaxLaw.TaxFinance

/-!
# FixedAssetEvalEnforcementDateExact — fixed asset allocation rule commencement date

Sources (pinned):
  Law id: 328M50000002091
  Revision: 328M50000002091_20240425_506M60000008045
  Raw SHA-256: 01477ef593202dc3de1eca0b9470bfb914fc9091da6e95bb0b41a3da9fe3cde5
  Normative unit: NORM|326eed3a35ff272430758de7582b4c110b786b747f128ecd3a425dfaef5a67d9
  Source path: LawBody[18]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1
  Exact text: 「この省令は、昭和五十七年四月一日から施行する。」

The model converts Shōwa 57 to 1982 and compares the date key with 19820401.
Valid calendar dates are caller-established; later amendment and transitional effects are outside this slice.
-/

namespace JapanTaxLaw.FixedAssetEvalEnforcementDateExact

/-- Showa year conversion, with Showa 1 = 1926. -/
def showaToSeireki (showaYear : Nat) : Nat := 1925 + showaYear

/-- Commencement date stated in the pinned sentence: Showa 57-04-01. -/
def enforcementDate : Nat × Nat × Nat := (showaToSeireki 57, 4, 1)

/-- Encode a date as YYYYMMDD. Calendar validity is caller-established. -/
def dateKey (date : Nat × Nat × Nat) : Nat :=
  date.1 * 10000 + date.2.1 * 100 + date.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- Whether a valid caller-supplied date falls on or after commencement. -/
def inForce (date : Nat × Nat × Nat) : Bool := dateKey date >= enforcementKey

example : showaToSeireki 57 = 1982 := by decide
example : enforcementDate = (1982, 4, 1) := by decide
example : enforcementKey = 19820401 := by decide
example : inForce (1982, 4, 1) = true := by decide
example : inForce (1982, 3, 31) = false := by decide
example : inForce (2000, 1, 1) = true := by decide

end JapanTaxLaw.FixedAssetEvalEnforcementDateExact
