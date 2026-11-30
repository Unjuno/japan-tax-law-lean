import JapanTaxLaw.ApplyFwd00fbfb5d6eSpec

namespace JapanTaxLaw.ApplyFwd00fbfb5d6e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd00fbfb5d6e
