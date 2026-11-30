import JapanTaxLaw.ApplyFwdab74a38605Spec

namespace JapanTaxLaw.ApplyFwdab74a38605

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdab74a38605
