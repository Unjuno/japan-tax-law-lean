import JapanTaxLaw.ApplyFwd33267b8764Spec

namespace JapanTaxLaw.ApplyFwd33267b8764

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd33267b8764
