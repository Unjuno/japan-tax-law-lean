import JapanTaxLaw.ApplyFwd4d9c49f586Spec

namespace JapanTaxLaw.ApplyFwd4d9c49f586

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4d9c49f586
