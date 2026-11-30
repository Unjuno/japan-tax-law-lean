import JapanTaxLaw.ApplyFwd21f7bad4f5Spec

namespace JapanTaxLaw.ApplyFwd21f7bad4f5

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd21f7bad4f5
