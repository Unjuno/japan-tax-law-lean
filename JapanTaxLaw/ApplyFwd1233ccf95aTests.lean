import JapanTaxLaw.ApplyFwd1233ccf95aSpec

namespace JapanTaxLaw.ApplyFwd1233ccf95a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1233ccf95a
