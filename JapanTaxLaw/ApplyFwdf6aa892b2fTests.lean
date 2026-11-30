import JapanTaxLaw.ApplyFwdf6aa892b2fSpec

namespace JapanTaxLaw.ApplyFwdf6aa892b2f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf6aa892b2f
