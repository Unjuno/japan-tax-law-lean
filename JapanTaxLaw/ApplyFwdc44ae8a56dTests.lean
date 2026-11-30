import JapanTaxLaw.ApplyFwdc44ae8a56dSpec

namespace JapanTaxLaw.ApplyFwdc44ae8a56d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc44ae8a56d
