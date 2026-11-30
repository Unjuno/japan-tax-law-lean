import JapanTaxLaw.ApplyFwdf86559e26bSpec

namespace JapanTaxLaw.ApplyFwdf86559e26b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf86559e26b
