import JapanTaxLaw.ApplyFwd4e03fe2887Spec

namespace JapanTaxLaw.ApplyFwd4e03fe2887

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4e03fe2887
