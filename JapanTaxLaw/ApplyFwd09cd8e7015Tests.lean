import JapanTaxLaw.ApplyFwd09cd8e7015Spec

namespace JapanTaxLaw.ApplyFwd09cd8e7015

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd09cd8e7015
