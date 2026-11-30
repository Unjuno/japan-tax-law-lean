import JapanTaxLaw.ApplyFwd0fe67ec9dcSpec

namespace JapanTaxLaw.ApplyFwd0fe67ec9dc

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0fe67ec9dc
