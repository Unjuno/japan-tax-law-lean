import JapanTaxLaw.ApplyFwd23fdda4cf1Spec

namespace JapanTaxLaw.ApplyFwd23fdda4cf1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd23fdda4cf1
