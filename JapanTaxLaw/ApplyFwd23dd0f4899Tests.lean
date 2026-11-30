import JapanTaxLaw.ApplyFwd23dd0f4899Spec

namespace JapanTaxLaw.ApplyFwd23dd0f4899

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd23dd0f4899
