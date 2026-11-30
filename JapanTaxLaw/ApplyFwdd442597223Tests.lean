import JapanTaxLaw.ApplyFwdd442597223Spec

namespace JapanTaxLaw.ApplyFwdd442597223

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd442597223
