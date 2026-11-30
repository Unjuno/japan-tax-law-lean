import JapanTaxLaw.ApplyFwd90c1663eb3Spec

namespace JapanTaxLaw.ApplyFwd90c1663eb3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd90c1663eb3
