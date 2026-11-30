import JapanTaxLaw.ApplyFwdec1f03d537Spec

namespace JapanTaxLaw.ApplyFwdec1f03d537

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdec1f03d537
