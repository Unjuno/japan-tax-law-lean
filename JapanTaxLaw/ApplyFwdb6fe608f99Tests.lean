import JapanTaxLaw.ApplyFwdb6fe608f99Spec

namespace JapanTaxLaw.ApplyFwdb6fe608f99

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb6fe608f99
