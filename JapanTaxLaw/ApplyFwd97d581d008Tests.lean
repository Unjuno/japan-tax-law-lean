import JapanTaxLaw.ApplyFwd97d581d008Spec

namespace JapanTaxLaw.ApplyFwd97d581d008

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd97d581d008
