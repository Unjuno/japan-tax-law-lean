import JapanTaxLaw.ApplyFwdd53d63320aSpec

namespace JapanTaxLaw.ApplyFwdd53d63320a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd53d63320a
