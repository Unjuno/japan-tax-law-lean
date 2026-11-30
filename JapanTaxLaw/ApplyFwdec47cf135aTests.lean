import JapanTaxLaw.ApplyFwdec47cf135aSpec

namespace JapanTaxLaw.ApplyFwdec47cf135a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdec47cf135a
