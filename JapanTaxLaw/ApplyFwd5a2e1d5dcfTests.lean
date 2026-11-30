import JapanTaxLaw.ApplyFwd5a2e1d5dcfSpec

namespace JapanTaxLaw.ApplyFwd5a2e1d5dcf

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5a2e1d5dcf
