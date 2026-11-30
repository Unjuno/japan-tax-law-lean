import JapanTaxLaw.ApplyFwdab28c015b6Spec

namespace JapanTaxLaw.ApplyFwdab28c015b6

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdab28c015b6
