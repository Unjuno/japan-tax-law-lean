import JapanTaxLaw.ApplyFwd92c1ccea3aSpec

namespace JapanTaxLaw.ApplyFwd92c1ccea3a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd92c1ccea3a
