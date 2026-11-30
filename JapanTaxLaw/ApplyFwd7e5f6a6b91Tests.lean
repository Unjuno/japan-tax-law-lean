import JapanTaxLaw.ApplyFwd7e5f6a6b91Spec

namespace JapanTaxLaw.ApplyFwd7e5f6a6b91

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7e5f6a6b91
