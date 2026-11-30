import JapanTaxLaw.ApplyFwd9e08a27270Spec

namespace JapanTaxLaw.ApplyFwd9e08a27270

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd9e08a27270
