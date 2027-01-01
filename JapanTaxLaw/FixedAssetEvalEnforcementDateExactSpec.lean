/-!
# Independent spec — FixedAssetEvalEnforcementDateExact

Pinned normative unit: NORM|326eed3a35ff272430758de7582b4c110b786b747f128ecd3a425dfaef5a67d9.
Law 328M50000002091, revision 328M50000002091_20240425_506M60000008045.
Raw SHA-256: 01477ef593202dc3de1eca0b9470bfb914fc9091da6e95bb0b41a3da9fe3cde5.
-/

namespace JapanTaxLaw.FixedAssetEvalEnforcementDateExactSpec

def specDate : Nat × Nat × Nat := (1982, 4, 1)

/-- Independent tuple-component ordering, separate from the implementation's date key. -/
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1982) ||
  (d.1 == 1982 && decide (d.2.1 > 4)) ||
  (d.1 == 1982 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specDate = (1982, 4, 1) := by decide
example : specInForce (1982, 3, 31) = false := by decide
example : specInForce (1982, 4, 1) = true := by decide
example : specInForce (1982, 4, 2) = true := by decide
example : specInForce (2000, 1, 1) = true := by decide

end JapanTaxLaw.FixedAssetEvalEnforcementDateExactSpec
