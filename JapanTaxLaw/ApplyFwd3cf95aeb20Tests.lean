import JapanTaxLaw.ApplyFwd3cf95aeb20Spec

namespace JapanTaxLaw.ApplyFwd3cf95aeb20

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3cf95aeb20
