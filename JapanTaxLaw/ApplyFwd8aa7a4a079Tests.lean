import JapanTaxLaw.ApplyFwd8aa7a4a079Spec

namespace JapanTaxLaw.ApplyFwd8aa7a4a079

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8aa7a4a079
