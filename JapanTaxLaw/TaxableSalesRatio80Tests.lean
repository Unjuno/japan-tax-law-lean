import JapanTaxLaw.TaxableSalesRatio80Spec

namespace JapanTaxLaw.TaxableSalesRatio80

example : atLeast80Percent 80 100 := by decide
example : ¬ atLeast80Percent 79 100 := by decide
example : atLeast80Percent 160 200 := by decide
example : ¬ atLeast80Percent 159 200 := by decide
example : atLeast80Percent 0 0 := by decide
example : specAtLeast80Percent 80 100 := by decide
example : specAtLeast80Percent 160 200 ↔ atLeast80Percent 160 200 := agreeAtLeast80Percent 160 200
example : specAtLeast80Percent 159 200 ↔ atLeast80Percent 159 200 := agreeAtLeast80Percent 159 200

-- equality-form boundary examples (spec literals 4 and 5)
example : decide (atLeast80Percent 5 4) = true := by decide
example : decide (atLeast80Percent 3 5) = false := by decide
example : decide (atLeast80Percent 5 6) = true := by decide
example : decide (atLeast80Percent 10 8) = true := by decide
example : decide (atLeast80Percent 7 10) = false := by decide
example : decide (atLeast80Percent 0 0) = true := by decide

end JapanTaxLaw.TaxableSalesRatio80
