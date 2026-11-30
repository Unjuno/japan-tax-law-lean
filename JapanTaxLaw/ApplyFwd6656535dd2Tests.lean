import JapanTaxLaw.ApplyFwd6656535dd2Spec

namespace JapanTaxLaw.ApplyFwd6656535dd2

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd6656535dd2
