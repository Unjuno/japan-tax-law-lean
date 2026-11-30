import JapanTaxLaw.ApplyFwd0d1d0b170aSpec

namespace JapanTaxLaw.ApplyFwd0d1d0b170a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0d1d0b170a
