import JapanTaxLaw.ApplyFwdff439c35dcSpec

namespace JapanTaxLaw.ApplyFwdff439c35dc

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdff439c35dc
