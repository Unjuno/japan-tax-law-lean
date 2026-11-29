import JapanTaxLaw.TaxFinance

/-!
# DecimalPlaceRounding — 小数点以下端数の丸め

Pinned provisions state: 「小数点以下三位未満の端数があるときは、これを
四捨五入する／切り捨てる」. The input `v` is the caller-computed value expressed
in units of the rounding scale (e.g. scale = 1000 for 小数点以下三位).
The scale and the underlying computation are caller-established and NOT MODELLED.
Not legal advice.
-/

namespace JapanTaxLaw.DecimalPlaceRounding

def roundDown (v scale : Nat) : Nat := (v / scale) * scale
def roundHalfUp (v scale : Nat) : Nat := ((v + scale / 2) / scale) * scale
def ceilDiv (v scale : Nat) : Nat := v / scale + (if v % scale = 0 then 0 else 1)
def roundUp (v scale : Nat) : Nat := ceilDiv v scale * scale

example : roundDown 1234 1000 = 1000 := by decide
example : roundHalfUp 1500 1000 = 2000 := by decide
example : roundHalfUp 1499 1000 = 1000 := by decide
example : roundUp 1201 1000 = 2000 := by decide
example : roundUp 2000 1000 = 2000 := by decide

end JapanTaxLaw.DecimalPlaceRounding
