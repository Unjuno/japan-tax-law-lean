import JapanTaxLaw.ApplyFwde8a9709293Spec

namespace JapanTaxLaw.ApplyFwde8a9709293

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde8a9709293
