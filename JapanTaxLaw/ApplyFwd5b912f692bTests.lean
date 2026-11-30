import JapanTaxLaw.ApplyFwd5b912f692bSpec

namespace JapanTaxLaw.ApplyFwd5b912f692b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5b912f692b
