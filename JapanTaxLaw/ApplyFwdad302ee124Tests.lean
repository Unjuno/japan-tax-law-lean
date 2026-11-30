import JapanTaxLaw.ApplyFwdad302ee124Spec

namespace JapanTaxLaw.ApplyFwdad302ee124

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdad302ee124
