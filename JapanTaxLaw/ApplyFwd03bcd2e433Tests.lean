import JapanTaxLaw.ApplyFwd03bcd2e433Spec

namespace JapanTaxLaw.ApplyFwd03bcd2e433

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd03bcd2e433
