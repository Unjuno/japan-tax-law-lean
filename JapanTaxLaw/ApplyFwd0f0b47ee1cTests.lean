import JapanTaxLaw.ApplyFwd0f0b47ee1cSpec

namespace JapanTaxLaw.ApplyFwd0f0b47ee1c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0f0b47ee1c
