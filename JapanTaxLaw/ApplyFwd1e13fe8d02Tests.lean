import JapanTaxLaw.ApplyFwd1e13fe8d02Spec

namespace JapanTaxLaw.ApplyFwd1e13fe8d02

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1e13fe8d02
