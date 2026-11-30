import JapanTaxLaw.ApplyFwd44fe518ddcSpec

namespace JapanTaxLaw.ApplyFwd44fe518ddc

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd44fe518ddc
