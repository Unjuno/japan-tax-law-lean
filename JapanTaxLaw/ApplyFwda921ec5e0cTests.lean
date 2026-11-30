import JapanTaxLaw.ApplyFwda921ec5e0cSpec

namespace JapanTaxLaw.ApplyFwda921ec5e0c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda921ec5e0c
