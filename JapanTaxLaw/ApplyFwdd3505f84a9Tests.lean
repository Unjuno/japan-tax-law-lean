import JapanTaxLaw.ApplyFwdd3505f84a9Spec

namespace JapanTaxLaw.ApplyFwdd3505f84a9

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd3505f84a9
