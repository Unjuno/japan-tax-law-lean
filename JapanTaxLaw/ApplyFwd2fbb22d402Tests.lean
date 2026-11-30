import JapanTaxLaw.ApplyFwd2fbb22d402Spec

namespace JapanTaxLaw.ApplyFwd2fbb22d402

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd2fbb22d402
