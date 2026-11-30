import JapanTaxLaw.ApplyFwd5e57feaa4bSpec

namespace JapanTaxLaw.ApplyFwd5e57feaa4b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5e57feaa4b
