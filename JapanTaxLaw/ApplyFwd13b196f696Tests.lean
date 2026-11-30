import JapanTaxLaw.ApplyFwd13b196f696Spec

namespace JapanTaxLaw.ApplyFwd13b196f696

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd13b196f696
