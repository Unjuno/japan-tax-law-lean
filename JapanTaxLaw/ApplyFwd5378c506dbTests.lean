import JapanTaxLaw.ApplyFwd5378c506dbSpec

namespace JapanTaxLaw.ApplyFwd5378c506db

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5378c506db
