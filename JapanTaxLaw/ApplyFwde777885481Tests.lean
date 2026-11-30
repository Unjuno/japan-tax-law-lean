import JapanTaxLaw.ApplyFwde777885481Spec

namespace JapanTaxLaw.ApplyFwde777885481

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde777885481
