import JapanTaxLaw.ApplyFwd387aeb7cacSpec

namespace JapanTaxLaw.ApplyFwd387aeb7cac

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd387aeb7cac
