import JapanTaxLaw.ApplyFwddae6dd477fSpec

namespace JapanTaxLaw.ApplyFwddae6dd477f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwddae6dd477f
