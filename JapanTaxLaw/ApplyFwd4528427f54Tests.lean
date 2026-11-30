import JapanTaxLaw.ApplyFwd4528427f54Spec

namespace JapanTaxLaw.ApplyFwd4528427f54

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4528427f54
