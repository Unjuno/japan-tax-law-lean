import JapanTaxLaw.ApplyFwdf637ab17f9Spec

namespace JapanTaxLaw.ApplyFwdf637ab17f9

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf637ab17f9
