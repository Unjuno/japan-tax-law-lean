import JapanTaxLaw.ApplyFwd3579c2e6edSpec

namespace JapanTaxLaw.ApplyFwd3579c2e6ed

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3579c2e6ed
