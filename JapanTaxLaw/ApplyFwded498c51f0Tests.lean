import JapanTaxLaw.ApplyFwded498c51f0Spec

namespace JapanTaxLaw.ApplyFwded498c51f0

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwded498c51f0
