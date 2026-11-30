import JapanTaxLaw.ApplyFwd5f4471bef1Spec

namespace JapanTaxLaw.ApplyFwd5f4471bef1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5f4471bef1
