import JapanTaxLaw.ApplyFwdd8385625e3Spec

namespace JapanTaxLaw.ApplyFwdd8385625e3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd8385625e3
