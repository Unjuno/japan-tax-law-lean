import JapanTaxLaw.ApplyFwd4715248887Spec

namespace JapanTaxLaw.ApplyFwd4715248887

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4715248887
