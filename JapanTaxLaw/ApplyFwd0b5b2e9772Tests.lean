import JapanTaxLaw.ApplyFwd0b5b2e9772Spec

namespace JapanTaxLaw.ApplyFwd0b5b2e9772

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0b5b2e9772
