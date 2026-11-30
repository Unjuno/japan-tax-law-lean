import JapanTaxLaw.ApplyFwd7775f31b4aSpec

namespace JapanTaxLaw.ApplyFwd7775f31b4a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7775f31b4a
