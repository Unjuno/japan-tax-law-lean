import JapanTaxLaw.ApplyFwddc1bae4210Spec

namespace JapanTaxLaw.ApplyFwddc1bae4210

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwddc1bae4210
