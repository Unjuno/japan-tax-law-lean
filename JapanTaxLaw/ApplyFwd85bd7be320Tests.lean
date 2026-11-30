import JapanTaxLaw.ApplyFwd85bd7be320Spec

namespace JapanTaxLaw.ApplyFwd85bd7be320

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd85bd7be320
