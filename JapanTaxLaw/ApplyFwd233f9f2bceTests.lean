import JapanTaxLaw.ApplyFwd233f9f2bceSpec

namespace JapanTaxLaw.ApplyFwd233f9f2bce

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd233f9f2bce
