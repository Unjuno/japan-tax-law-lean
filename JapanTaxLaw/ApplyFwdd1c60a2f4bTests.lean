import JapanTaxLaw.ApplyFwdd1c60a2f4bSpec

namespace JapanTaxLaw.ApplyFwdd1c60a2f4b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd1c60a2f4b
