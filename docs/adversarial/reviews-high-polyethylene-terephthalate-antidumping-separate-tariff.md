# Adversarial review — 高重合度ポリエチレンテレフタレート不当廉売関税 art.4 separate duties

Target: `NORM|002a3c8c2e720b21e564754ec9a062aba7c45e506e32a4584866b889f66103f9`
Modules: `HighPolyethyleneTerephthalateAntidumpingSeparateTariff{,Spec,Tests}.lean`
Source: law `429CO0000000234`, revision `429CO0000000234_20230204_505CO0000000028`, enforcement `2023-02-04`, article 4 paragraph 1.
Raw snapshot: `data/raw/429CO0000000234_20230204_505CO0000000028.law.json`, SHA-256 `83f1b51794092f8186f8eae7d52fbb2344d0b801850b609bec3f3fa2d8e700ad`.
Exact source path: `LawBody[2]/MainProvision/MainProvision[3]/Article:4/Article#4/Paragraph#1/ParagraphSentence/Sentence#1`.

## H — falsifiable hypotheses checked

1. Article 4 applies Customs Law (`関税法`, `昭和二十九年法律第六十一号`) chapter 2 separately (`それぞれ別個の関税`) to each duty stream.
2. Two streams remain distinct: 不当廉売関税 and tariff-rate duty (`法の別表の税率...による関税`); no merged single duty is introduced.
3. Tariff-rate selection uses 法の別表の税率 unless a treaty has special customs provisions and those provisions apply, in which case the treaty special rate applies (`条約中に関税について特別の規定があり当該特別の規定の適用がある場合にあっては、当該特別の規定による税率とする`).
4. The applicability conditions for 特定貨物/暫定不当廉売関税賦課貨物, numeric rates, and treaty-special-rate applicability are caller-established, not silently proved.

## T — reproducible checks actually run

- `python scripts/ci/transcription_audit.py` checks exact source needle independently of Lean.
- `python scripts/ci/generate_umbrella.py` + `--check` checks canonical umbrella import.
- `C:\Users\user\.elan\bin\lake.exe build JapanTaxLaw.HighPolyethyleneTerephthalateAntidumpingSeparateTariffTests`.
- `python scripts/ci/check_no_sorry.py`.
- `#print axioms` on implementation/spec bridge theorems; no `sorryAx`, `Classical.choice`, `propext`, or `Quot.sound`.
- `python scripts/ci/run_python_gates.py`; full generator fixed point; no SKIP counted as PASS.

## D — verdict

**PASS** for transcription fidelity, independent-spec agreement, kernel construction, no forbidden placeholders, axiom-free proofs, boundary tests, canonical umbrella, and preservation of gates. **Not** a legal-correctness determination, not numeric-rate verification, and not whole-target §5 completion. Human legal review remains pending.

## C — competing interpretations examined

- **One merged duty vs two separate duties.** Article says `それぞれ別個の関税`; model keeps `DutyStream.antidumpingDuty` and `DutyStream.tariffRateDuty` distinct and applies chapter 2 separately.
- **Appended table vs treaty special rate.** Both possible bases are modeled; `treatySpecialRateApplies=true` chooses `RateBasis.treatySpecialRate`, `false` chooses `RateBasis.appendedTable`. No claim is made about which treaties exist or apply.
- **Scope.** Only article 4(1) is modeled; other articles and source background are not claimed.

## U — residual uncertainty

- Numeric appended-table rates, treaty texts, facts establishing goods eligibility, and whether treaty special provisions apply are not decided.
- Source transcription fidelity is not semantics audit or legal correctness; independent human legal review is not recorded.
- No merge, no REST/GraphQL-green CI claim, no post-merge regeneration/re-measurement claim at time of writing; §5 remains unmet.
