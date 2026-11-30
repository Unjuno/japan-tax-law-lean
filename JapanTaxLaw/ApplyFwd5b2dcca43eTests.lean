import JapanTaxLaw.ApplyFwd5b2dcca43eSpec

namespace JapanTaxLaw.ApplyFwd5b2dcca43e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5b2dcca43e
