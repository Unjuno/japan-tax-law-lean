import JapanTaxLaw.ApplyFwde7d8c78b2eSpec

namespace JapanTaxLaw.ApplyFwde7d8c78b2e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde7d8c78b2e
