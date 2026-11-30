import JapanTaxLaw.ApplyFwd5dd7350facSpec

namespace JapanTaxLaw.ApplyFwd5dd7350fac

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5dd7350fac
