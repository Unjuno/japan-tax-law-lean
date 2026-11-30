import JapanTaxLaw.ApplyFwdb93468e4bbSpec

namespace JapanTaxLaw.ApplyFwdb93468e4bb

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb93468e4bb
