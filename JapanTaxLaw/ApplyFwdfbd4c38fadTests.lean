import JapanTaxLaw.ApplyFwdfbd4c38fadSpec

namespace JapanTaxLaw.ApplyFwdfbd4c38fad

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdfbd4c38fad
