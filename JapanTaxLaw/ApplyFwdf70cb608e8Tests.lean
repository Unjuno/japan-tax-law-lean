import JapanTaxLaw.ApplyFwdf70cb608e8Spec

namespace JapanTaxLaw.ApplyFwdf70cb608e8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf70cb608e8
