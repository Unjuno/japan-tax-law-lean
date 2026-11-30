import JapanTaxLaw.ApplyFwd462e7b336bSpec

namespace JapanTaxLaw.ApplyFwd462e7b336b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd462e7b336b
