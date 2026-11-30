import JapanTaxLaw.ApplyFwde69ad9dbe1Spec

namespace JapanTaxLaw.ApplyFwde69ad9dbe1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde69ad9dbe1
