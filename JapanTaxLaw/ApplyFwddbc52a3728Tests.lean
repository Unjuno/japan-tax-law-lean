import JapanTaxLaw.ApplyFwddbc52a3728Spec

namespace JapanTaxLaw.ApplyFwddbc52a3728

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwddbc52a3728
