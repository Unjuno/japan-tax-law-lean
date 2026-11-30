import JapanTaxLaw.ApplyFwd4b02663850Spec

namespace JapanTaxLaw.ApplyFwd4b02663850

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4b02663850
