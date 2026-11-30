import JapanTaxLaw.ApplyFwd31132d1e18Spec

namespace JapanTaxLaw.ApplyFwd31132d1e18

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd31132d1e18
