import JapanTaxLaw.ApplyFwdf8f7f7e4f8Spec

namespace JapanTaxLaw.ApplyFwdf8f7f7e4f8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf8f7f7e4f8
