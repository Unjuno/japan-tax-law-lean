import JapanTaxLaw.ApplyFwd31bd96dca4Spec

namespace JapanTaxLaw.ApplyFwd31bd96dca4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd31bd96dca4
