import JapanTaxLaw.ApplyFwd0c2c5ea49eSpec

namespace JapanTaxLaw.ApplyFwd0c2c5ea49e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0c2c5ea49e
