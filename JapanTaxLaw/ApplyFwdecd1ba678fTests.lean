import JapanTaxLaw.ApplyFwdecd1ba678fSpec

namespace JapanTaxLaw.ApplyFwdecd1ba678f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdecd1ba678f
