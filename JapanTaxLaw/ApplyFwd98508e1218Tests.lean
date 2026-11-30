import JapanTaxLaw.ApplyFwd98508e1218Spec

namespace JapanTaxLaw.ApplyFwd98508e1218

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd98508e1218
