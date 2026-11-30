import JapanTaxLaw.ApplyFwda5046f8216Spec

namespace JapanTaxLaw.ApplyFwda5046f8216

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda5046f8216
