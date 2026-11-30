import JapanTaxLaw.ApplyFwdd67110faf3Spec

namespace JapanTaxLaw.ApplyFwdd67110faf3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd67110faf3
