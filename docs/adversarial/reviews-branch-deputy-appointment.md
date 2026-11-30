# Adversarial review — 国税不服審判所組織令 第二条 / BranchDeputyAppointment

### BranchDeputyAppointment.lean

Norm unit: `NORM|35a13101d938c5a9c05255d24d04e44109960098179da222845b9be835da34e7`
Method: 独立再抽出 from the pinned bytes, 一次資料 照合, 判定 recorded in H/T/D/C/U form. Technical review only; not a legal determination.

## H — falsifiable hypotheses
1. 「各一人」 means at most one deputy per designated branch rather than exactly one.
2. The ordinance designation is a numeric threshold rather than a DELEGATION flag.
3. The spec merely restates the implementation's count.

## T — reproduction tests
1. `deputyCount n = n` for kernel-decided n = 0,1,2,3,10 (one per designated branch).
2. `designationByOrdinance` is a Bool flag; no numeric threshold is invented.
3. Spec defines its own per-branch count and bridge theorems; `independent_spec_ok` passes.

## D — decisions
1. REFUTED — 「各一人」 is exactly one; kernel-decided counts confirm n branches -> n deputies.
2. REFUTED — designation is `Bool`, recorded as DELEGATION, not a threshold.
3. REFUTED — spec has its own definitions; agreement is a theorem.

## C — competing interpretations
- Which specific branches are designated is determined by 財務省令 and is not modelled; only the count consequence is.

## U — uncertainty
- Appointment procedures and qualifications are separate norms. Human legal review pending (`LEGAL_REVIEW_PENDING`).
