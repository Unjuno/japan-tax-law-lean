import JapanTaxLaw.ApplyFwdac17cdeaf6Spec

namespace JapanTaxLaw.ApplyFwdac17cdeaf6

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdac17cdeaf6
