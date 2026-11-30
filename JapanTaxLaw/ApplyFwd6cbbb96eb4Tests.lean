import JapanTaxLaw.ApplyFwd6cbbb96eb4Spec

namespace JapanTaxLaw.ApplyFwd6cbbb96eb4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd6cbbb96eb4
