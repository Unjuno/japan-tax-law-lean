import JapanTaxLaw.ApplyFwd54f446087dSpec

namespace JapanTaxLaw.ApplyFwd54f446087d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd54f446087d
