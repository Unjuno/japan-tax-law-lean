import JapanTaxLaw.ApplyFwde94773c0c6Spec

namespace JapanTaxLaw.ApplyFwde94773c0c6

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde94773c0c6
