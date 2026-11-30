import JapanTaxLaw.ApplyFwd53b8ef5583Spec

namespace JapanTaxLaw.ApplyFwd53b8ef5583

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd53b8ef5583
