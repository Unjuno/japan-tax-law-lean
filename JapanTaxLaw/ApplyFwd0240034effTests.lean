import JapanTaxLaw.ApplyFwd0240034effSpec

namespace JapanTaxLaw.ApplyFwd0240034eff

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0240034eff
