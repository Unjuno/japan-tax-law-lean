import JapanTaxLaw.ApplyFwd838da94447Spec

namespace JapanTaxLaw.ApplyFwd838da94447

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd838da94447
