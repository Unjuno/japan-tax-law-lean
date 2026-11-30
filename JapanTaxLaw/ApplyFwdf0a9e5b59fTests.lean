import JapanTaxLaw.ApplyFwdf0a9e5b59fSpec

namespace JapanTaxLaw.ApplyFwdf0a9e5b59f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf0a9e5b59f
