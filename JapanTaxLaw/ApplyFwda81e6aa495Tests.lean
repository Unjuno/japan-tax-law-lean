import JapanTaxLaw.ApplyFwda81e6aa495Spec

namespace JapanTaxLaw.ApplyFwda81e6aa495

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda81e6aa495
