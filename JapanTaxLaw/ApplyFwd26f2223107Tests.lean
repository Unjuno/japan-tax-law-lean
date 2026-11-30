import JapanTaxLaw.ApplyFwd26f2223107Spec

namespace JapanTaxLaw.ApplyFwd26f2223107

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd26f2223107
