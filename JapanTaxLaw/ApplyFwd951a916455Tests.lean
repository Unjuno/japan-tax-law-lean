import JapanTaxLaw.ApplyFwd951a916455Spec

namespace JapanTaxLaw.ApplyFwd951a916455

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd951a916455
