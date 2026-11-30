import JapanTaxLaw.ApplyFwd4f93ed902cSpec

namespace JapanTaxLaw.ApplyFwd4f93ed902c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4f93ed902c
