import JapanTaxLaw.ApplyFwdf383087f42Spec

namespace JapanTaxLaw.ApplyFwdf383087f42

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf383087f42
