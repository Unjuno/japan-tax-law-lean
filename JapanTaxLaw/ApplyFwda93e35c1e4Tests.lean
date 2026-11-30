import JapanTaxLaw.ApplyFwda93e35c1e4Spec

namespace JapanTaxLaw.ApplyFwda93e35c1e4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda93e35c1e4
