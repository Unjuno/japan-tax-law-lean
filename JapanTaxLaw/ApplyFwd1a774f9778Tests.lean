import JapanTaxLaw.ApplyFwd1a774f9778Spec

namespace JapanTaxLaw.ApplyFwd1a774f9778

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1a774f9778
