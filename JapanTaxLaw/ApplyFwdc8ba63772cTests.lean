import JapanTaxLaw.ApplyFwdc8ba63772cSpec

namespace JapanTaxLaw.ApplyFwdc8ba63772c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc8ba63772c
