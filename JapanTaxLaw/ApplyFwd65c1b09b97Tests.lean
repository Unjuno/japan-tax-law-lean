import JapanTaxLaw.ApplyFwd65c1b09b97Spec

namespace JapanTaxLaw.ApplyFwd65c1b09b97

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd65c1b09b97
