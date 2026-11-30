import JapanTaxLaw.ApplyFwd254cbf343dSpec

namespace JapanTaxLaw.ApplyFwd254cbf343d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd254cbf343d
