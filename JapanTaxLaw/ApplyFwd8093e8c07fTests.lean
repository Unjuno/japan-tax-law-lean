import JapanTaxLaw.ApplyFwd8093e8c07fSpec

namespace JapanTaxLaw.ApplyFwd8093e8c07f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8093e8c07f
