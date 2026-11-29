import JapanTaxLaw.AggregateAmounts

/-! Independent spec: foldr over the list, plus append/scaling/monotonicity laws
    that are not definitional. -/

namespace JapanTaxLaw.AggregateAmounts

def specTotal (xs : List Nat) : Nat := xs.foldr (fun x acc => x + acc) 0

theorem total_agrees (xs : List Nat) : total xs = specTotal xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [total, specTotal, ih]

theorem total_append (xs ys : List Nat) : total (xs ++ ys) = total xs + total ys := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
      simp [total, ih, Nat.add_assoc]

theorem total_scaled (k : Nat) (xs : List Nat) :
    total (xs.map (fun x => x * k)) = total xs * k := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
      simp [total, ih, Nat.add_mul]

inductive PointwiseLE : List Nat → List Nat → Prop where
  | nil : PointwiseLE [] []
  | cons {a b xs ys} : a ≤ b → PointwiseLE xs ys → PointwiseLE (a :: xs) (b :: ys)

theorem total_mono {xs ys : List Nat}
    (h : PointwiseLE xs ys) : total xs ≤ total ys := by
  induction h with
  | nil => simp [total]
  | cons hab hrest ih =>
      simp [total]
      exact Nat.add_le_add hab ih

end JapanTaxLaw.AggregateAmounts
