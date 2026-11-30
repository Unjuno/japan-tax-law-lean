import JapanTaxLaw.ApplyFwd5c0a82ee0aSpec

namespace JapanTaxLaw.ApplyFwd5c0a82ee0a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5c0a82ee0a
