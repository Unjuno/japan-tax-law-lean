import JapanTaxLaw.ApplyFwd96262f6c8fSpec

namespace JapanTaxLaw.ApplyFwd96262f6c8f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd96262f6c8f
