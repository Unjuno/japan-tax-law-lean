import JapanTaxLaw.ApplyFwd8314eac532Spec

namespace JapanTaxLaw.ApplyFwd8314eac532

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8314eac532
