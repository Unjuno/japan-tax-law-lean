import JapanTaxLaw.ApplyFwd7db354926fSpec

namespace JapanTaxLaw.ApplyFwd7db354926f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7db354926f
