import JapanTaxLaw.ApplyFwd7f64453cb2Spec

namespace JapanTaxLaw.ApplyFwd7f64453cb2

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7f64453cb2
