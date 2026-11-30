import JapanTaxLaw.ApplyFwd01e3495eddSpec

namespace JapanTaxLaw.ApplyFwd01e3495edd

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd01e3495edd
