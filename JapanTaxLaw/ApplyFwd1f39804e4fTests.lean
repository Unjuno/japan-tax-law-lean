import JapanTaxLaw.ApplyFwd1f39804e4fSpec

namespace JapanTaxLaw.ApplyFwd1f39804e4f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1f39804e4f
