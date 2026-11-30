import JapanTaxLaw.ApplyFwdf547a8af3eSpec

namespace JapanTaxLaw.ApplyFwdf547a8af3e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf547a8af3e
