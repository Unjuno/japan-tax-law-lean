import JapanTaxLaw.ApplyFwdceccc0bc7eSpec

namespace JapanTaxLaw.ApplyFwdceccc0bc7e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdceccc0bc7e
