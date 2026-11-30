import JapanTaxLaw.ApplyFwde21f6c79f1Spec

namespace JapanTaxLaw.ApplyFwde21f6c79f1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde21f6c79f1
