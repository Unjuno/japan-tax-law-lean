import JapanTaxLaw.ApplyFwd1440fae05cSpec

namespace JapanTaxLaw.ApplyFwd1440fae05c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1440fae05c
