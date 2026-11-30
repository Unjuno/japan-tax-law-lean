import JapanTaxLaw.ApplyFwd37d654bd56Spec

namespace JapanTaxLaw.ApplyFwd37d654bd56

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd37d654bd56
