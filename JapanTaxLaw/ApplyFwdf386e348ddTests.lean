import JapanTaxLaw.ApplyFwdf386e348ddSpec

namespace JapanTaxLaw.ApplyFwdf386e348dd

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf386e348dd
