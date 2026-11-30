import JapanTaxLaw.ApplyFwd73bb768309Spec

namespace JapanTaxLaw.ApplyFwd73bb768309

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd73bb768309
