import JapanTaxLaw.ApplyFwdf2ebcfc434Spec

namespace JapanTaxLaw.ApplyFwdf2ebcfc434

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf2ebcfc434
