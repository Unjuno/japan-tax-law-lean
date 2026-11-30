import JapanTaxLaw.ApplyFwdd7d30fa2bfSpec

namespace JapanTaxLaw.ApplyFwdd7d30fa2bf

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdd7d30fa2bf
