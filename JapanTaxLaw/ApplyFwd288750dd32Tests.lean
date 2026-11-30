import JapanTaxLaw.ApplyFwd288750dd32Spec

namespace JapanTaxLaw.ApplyFwd288750dd32

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd288750dd32
