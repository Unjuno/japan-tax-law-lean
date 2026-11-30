import JapanTaxLaw.ApplyFwde4f556367fSpec

namespace JapanTaxLaw.ApplyFwde4f556367f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde4f556367f
