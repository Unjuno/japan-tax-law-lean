import JapanTaxLaw.ApplyFwdb708153934Spec

namespace JapanTaxLaw.ApplyFwdb708153934

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb708153934
