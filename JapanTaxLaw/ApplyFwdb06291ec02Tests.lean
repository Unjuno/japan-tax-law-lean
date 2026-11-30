import JapanTaxLaw.ApplyFwdb06291ec02Spec

namespace JapanTaxLaw.ApplyFwdb06291ec02

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb06291ec02
