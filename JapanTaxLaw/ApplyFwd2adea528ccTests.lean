import JapanTaxLaw.ApplyFwd2adea528ccSpec

namespace JapanTaxLaw.ApplyFwd2adea528cc

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd2adea528cc
