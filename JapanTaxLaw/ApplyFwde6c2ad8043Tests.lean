import JapanTaxLaw.ApplyFwde6c2ad8043Spec

namespace JapanTaxLaw.ApplyFwde6c2ad8043

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde6c2ad8043
