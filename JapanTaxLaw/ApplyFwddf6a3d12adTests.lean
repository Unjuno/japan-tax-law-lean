import JapanTaxLaw.ApplyFwddf6a3d12adSpec

namespace JapanTaxLaw.ApplyFwddf6a3d12ad

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwddf6a3d12ad
