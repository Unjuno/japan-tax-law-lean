import JapanTaxLaw.ApplyFwdb869711c3cSpec

namespace JapanTaxLaw.ApplyFwdb869711c3c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb869711c3c
