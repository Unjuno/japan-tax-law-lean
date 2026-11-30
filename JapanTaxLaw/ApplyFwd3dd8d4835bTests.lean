import JapanTaxLaw.ApplyFwd3dd8d4835bSpec

namespace JapanTaxLaw.ApplyFwd3dd8d4835b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3dd8d4835b
