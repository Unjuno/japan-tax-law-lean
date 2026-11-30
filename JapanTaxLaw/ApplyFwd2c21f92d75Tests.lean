import JapanTaxLaw.ApplyFwd2c21f92d75Spec

namespace JapanTaxLaw.ApplyFwd2c21f92d75

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd2c21f92d75
