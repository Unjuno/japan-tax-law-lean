import JapanTaxLaw.ApplyFwd6c6d39f36eSpec

namespace JapanTaxLaw.ApplyFwd6c6d39f36e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd6c6d39f36e
