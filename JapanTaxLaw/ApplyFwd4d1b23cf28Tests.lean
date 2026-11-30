import JapanTaxLaw.ApplyFwd4d1b23cf28Spec

namespace JapanTaxLaw.ApplyFwd4d1b23cf28

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4d1b23cf28
