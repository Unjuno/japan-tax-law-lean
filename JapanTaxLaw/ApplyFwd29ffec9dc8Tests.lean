import JapanTaxLaw.ApplyFwd29ffec9dc8Spec

namespace JapanTaxLaw.ApplyFwd29ffec9dc8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd29ffec9dc8
