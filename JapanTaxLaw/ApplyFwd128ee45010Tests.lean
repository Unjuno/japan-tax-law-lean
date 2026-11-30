import JapanTaxLaw.ApplyFwd128ee45010Spec

namespace JapanTaxLaw.ApplyFwd128ee45010

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd128ee45010
