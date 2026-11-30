import JapanTaxLaw.ApplyFwda2b27c34aaSpec

namespace JapanTaxLaw.ApplyFwda2b27c34aa

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda2b27c34aa
