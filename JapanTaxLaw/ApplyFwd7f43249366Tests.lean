import JapanTaxLaw.ApplyFwd7f43249366Spec

namespace JapanTaxLaw.ApplyFwd7f43249366

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7f43249366
