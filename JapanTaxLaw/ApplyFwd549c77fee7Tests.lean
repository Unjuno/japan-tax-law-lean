import JapanTaxLaw.ApplyFwd549c77fee7Spec

namespace JapanTaxLaw.ApplyFwd549c77fee7

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd549c77fee7
