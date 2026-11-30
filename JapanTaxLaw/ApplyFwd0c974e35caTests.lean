import JapanTaxLaw.ApplyFwd0c974e35caSpec

namespace JapanTaxLaw.ApplyFwd0c974e35ca

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0c974e35ca
