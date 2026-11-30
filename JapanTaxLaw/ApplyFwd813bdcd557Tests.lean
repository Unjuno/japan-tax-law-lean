import JapanTaxLaw.ApplyFwd813bdcd557Spec

namespace JapanTaxLaw.ApplyFwd813bdcd557

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd813bdcd557
