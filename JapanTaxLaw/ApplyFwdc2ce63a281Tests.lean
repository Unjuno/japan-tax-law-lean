import JapanTaxLaw.ApplyFwdc2ce63a281Spec

namespace JapanTaxLaw.ApplyFwdc2ce63a281

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc2ce63a281
