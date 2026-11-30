import JapanTaxLaw.ApplyFwdf73cb121b3Spec

namespace JapanTaxLaw.ApplyFwdf73cb121b3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf73cb121b3
