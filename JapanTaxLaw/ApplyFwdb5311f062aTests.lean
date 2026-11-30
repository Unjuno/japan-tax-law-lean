import JapanTaxLaw.ApplyFwdb5311f062aSpec

namespace JapanTaxLaw.ApplyFwdb5311f062a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb5311f062a
