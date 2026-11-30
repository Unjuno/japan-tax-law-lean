import JapanTaxLaw.ApplyFwde26c89c055Spec

namespace JapanTaxLaw.ApplyFwde26c89c055

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde26c89c055
