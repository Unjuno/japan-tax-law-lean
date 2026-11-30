import JapanTaxLaw.ApplyFwd79e88e6a4aSpec

namespace JapanTaxLaw.ApplyFwd79e88e6a4a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd79e88e6a4a
