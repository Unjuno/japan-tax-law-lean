import JapanTaxLaw.ApplyFwdb7e9a9b4cfSpec

namespace JapanTaxLaw.ApplyFwdb7e9a9b4cf

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb7e9a9b4cf
