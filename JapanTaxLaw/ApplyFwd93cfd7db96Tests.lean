import JapanTaxLaw.ApplyFwd93cfd7db96Spec

namespace JapanTaxLaw.ApplyFwd93cfd7db96

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd93cfd7db96
