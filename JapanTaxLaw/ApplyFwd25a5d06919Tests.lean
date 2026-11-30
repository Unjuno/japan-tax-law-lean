import JapanTaxLaw.ApplyFwd25a5d06919Spec

namespace JapanTaxLaw.ApplyFwd25a5d06919

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd25a5d06919
