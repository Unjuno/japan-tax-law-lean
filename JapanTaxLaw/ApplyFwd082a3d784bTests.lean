import JapanTaxLaw.ApplyFwd082a3d784bSpec

namespace JapanTaxLaw.ApplyFwd082a3d784b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd082a3d784b
