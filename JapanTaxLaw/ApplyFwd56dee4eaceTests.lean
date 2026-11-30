import JapanTaxLaw.ApplyFwd56dee4eaceSpec

namespace JapanTaxLaw.ApplyFwd56dee4eace

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd56dee4eace
