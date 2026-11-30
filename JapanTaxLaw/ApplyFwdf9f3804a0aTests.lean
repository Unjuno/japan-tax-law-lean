import JapanTaxLaw.ApplyFwdf9f3804a0aSpec

namespace JapanTaxLaw.ApplyFwdf9f3804a0a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf9f3804a0a
