import JapanTaxLaw.ApplyFwdac0ffa733cSpec

namespace JapanTaxLaw.ApplyFwdac0ffa733c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdac0ffa733c
