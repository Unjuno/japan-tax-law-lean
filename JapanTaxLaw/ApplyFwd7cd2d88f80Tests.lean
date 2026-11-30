import JapanTaxLaw.ApplyFwd7cd2d88f80Spec

namespace JapanTaxLaw.ApplyFwd7cd2d88f80

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7cd2d88f80
