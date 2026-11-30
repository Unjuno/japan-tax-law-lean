import JapanTaxLaw.ApplyFwdf770df027aSpec

namespace JapanTaxLaw.ApplyFwdf770df027a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf770df027a
