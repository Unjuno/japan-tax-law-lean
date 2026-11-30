import JapanTaxLaw.ApplyFwdbf5115b81bSpec

namespace JapanTaxLaw.ApplyFwdbf5115b81b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdbf5115b81b
