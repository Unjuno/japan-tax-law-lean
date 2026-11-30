import JapanTaxLaw.ApplyFwd23515103d6Spec

namespace JapanTaxLaw.ApplyFwd23515103d6

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd23515103d6
