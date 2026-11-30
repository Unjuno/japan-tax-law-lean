import JapanTaxLaw.ApplyFwdef21b95145Spec

namespace JapanTaxLaw.ApplyFwdef21b95145

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdef21b95145
