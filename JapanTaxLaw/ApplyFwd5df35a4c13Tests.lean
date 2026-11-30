import JapanTaxLaw.ApplyFwd5df35a4c13Spec

namespace JapanTaxLaw.ApplyFwd5df35a4c13

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5df35a4c13
