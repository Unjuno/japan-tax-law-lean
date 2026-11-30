import JapanTaxLaw.ApplyFwdc942341b6cSpec

namespace JapanTaxLaw.ApplyFwdc942341b6c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc942341b6c
