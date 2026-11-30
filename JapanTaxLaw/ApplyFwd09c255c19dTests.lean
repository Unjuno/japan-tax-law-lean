import JapanTaxLaw.ApplyFwd09c255c19dSpec

namespace JapanTaxLaw.ApplyFwd09c255c19d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd09c255c19d
