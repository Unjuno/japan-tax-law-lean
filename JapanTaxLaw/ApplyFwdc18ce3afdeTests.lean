import JapanTaxLaw.ApplyFwdc18ce3afdeSpec

namespace JapanTaxLaw.ApplyFwdc18ce3afde

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc18ce3afde
