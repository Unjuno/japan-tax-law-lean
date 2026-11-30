import JapanTaxLaw.ApplyFwd35ce80b864Spec

namespace JapanTaxLaw.ApplyFwd35ce80b864

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd35ce80b864
