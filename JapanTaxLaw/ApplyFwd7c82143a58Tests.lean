import JapanTaxLaw.ApplyFwd7c82143a58Spec

namespace JapanTaxLaw.ApplyFwd7c82143a58

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7c82143a58
