import JapanTaxLaw.ApplyFwdc9225af5fcSpec

namespace JapanTaxLaw.ApplyFwdc9225af5fc

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc9225af5fc
