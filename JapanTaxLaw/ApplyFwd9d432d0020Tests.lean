import JapanTaxLaw.ApplyFwd9d432d0020Spec

namespace JapanTaxLaw.ApplyFwd9d432d0020

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd9d432d0020
