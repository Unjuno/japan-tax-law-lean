import JapanTaxLaw.ApplyFwd91caba4425Spec

namespace JapanTaxLaw.ApplyFwd91caba4425

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd91caba4425
