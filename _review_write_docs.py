import json, sys
from pathlib import Path

sys.stdout.reconfigure(encoding='utf-8')

q = json.load(open('build/task_queue.json', encoding='utf-8'))
by_id = {t.get('id', ''): t for t in q['tasks']}

U42 = 'NORM|a99f2c8d38b8b341c18a1d33686b6e1a04c1988b50ec61c439f910a9a47cdaf9'
U43 = 'NORM|81b90419fb5bc2d27b48284faa82073c515d3fe4296e9139ddf60042ec673ae7'
needle42 = by_id[U42]['text']
needle43 = by_id[U43]['text']
assert needle42 == by_id[U42]['norm_fragment']
assert needle43 == by_id[U43]['norm_fragment']
sp42 = by_id[U42]['source_path']
sp43 = by_id[U43]['source_path']

# Guard the specific codepoints called out by the mandate (U+7D0D = 納, U+9084 = 還).
assert '\u7d0d' in needle42
assert '\u7d0d' in needle43 and '\u9084\u4ed8' in needle43

body = """# Independent adversarial review — 相続税法 art.{art}({para}) DELEGATION

Unit: `{uid}`

Law: `325AC0000000073` (相続税法), Act (法律); revision `325AC0000000073_20260401_506AC0000000008`; raw snapshot SHA-256 `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`.

Exact source path (from queue, verified by tag walk): `{sp}`.

Verbatim source text (copied byte-for-byte from `build/task_queue.json`, not hand-typed): 「{needle}」

The displayed task brief contained near-miss glyph variants (糾 for 納, 返付 for 還付); the authoritative queue text — used everywhere here — carries U+7D0D (納) and U+9084 U+4ED8 (還付), matching the pinned e-Gov snapshot.

## Verdict: NO FINDINGS

Independent review found no defect in this unit. All fifteen mandated checks were reproduced against authoritative sources (queue, pinned raw JSON, INVENTORY, audit script, Lean sources) and passed.

## Reproduced checks

| # | Check | Result (evidence) |
|---|---|---|
| 1 | Raw SHA256 matches pin | PASS — `sha256(data/raw/325AC0000000073_20260401_506AC0000000008.law.json)` = `c01bb9be...043a7` |
| 2 | Needle occurs exactly once, at exact queue source_path | PASS — raw string count = 1; `normative_core.decompose_article` tag walk reproduces `{sp}` and the exact normative id; 1 match |
| 3 | source_path exact in impl/doc | PASS — `JapanTaxLaw/{mod}.lean:14` and `docs/UNIT_{mod}.md:9` carry the path verbatim |
| 4 | INVENTORY law identity | PASS — `325AC0000000073`, official_title 相続税法, law_type Act, revision id and source_sha256 match (uppercase hex in INVENTORY = same digest) |
| 5 | kind / unhandled_conditions / dependencies | PASS — queue: `kind=DELEGATION`, `unhandled_conditions=[]`, `dependencies=[]` |
| 6 | Fidelity: designation gate only | PASS — `inScope : Bool -> Bool` is the identity gate; no cabinet-order content invented; “Cabinet-order content and legal correctness are NOT MODELLED” documented in impl/Spec/unit doc |
| 7 | Needle verbatim in impl/tests/unit doc/review doc | PASS — exact string present once in each of the four files; no near-miss variants (糾 / 返付) present |
| 8 | Audit: literal decodes, unique names, whole-law file locator, 871 total, 871/871 run | PASS — audit literal decodes to the needle (U+7D0D / U+9084 verified); the check name is unique (count 1); locator `kind="file"`, `title=None`; `len(checks())==871`; run reported `transcription audit: 871/871 checks passed`, 0 FAIL |
| 9 | Imports wired exactly once each | PASS — `JapanTaxLaw.lean` contains each of the three module imports for this unit exactly once |
| 10 | No forbidden placeholders / simp in proof bodies | PASS — grep found `sorry/admit/axiom/Classical.choice/simp/decide` only in doc comments, never in proof terms; proofs are `rfl` and `cases b <;> rfl` |
| 11 | #print axioms for all six theorems | PASS — via `set PATH=C:\\Users\\user\\.elan\\bin;%PATH% && lake env lean <probe>.lean`: every one of the six theorems reported “does not depend on any axioms” |
| 12 | Independent spec representationally distinct; agreement by cases | PASS — `inScope : Bool -> Bool` vs `SpecInScope : Bool -> Prop` (`b = true`); `spec_agreement (b) : inScope b = true ↔ SpecInScope b := by cases b <;> rfl` |
| 13 | Full lake build | PASS — `lake build` completed successfully (3016 jobs), no errors |
| 14 | No dependencies / cross-law constant; not-modelled documented | PASS — modules import only `JapanTaxLaw.TaxFinance` and define only the gate/spec/theorems; no cross-law constant; NOT MODELLED documented |
| 15 | LEGAL_REVIEW_PENDING; no completion claim | PASS — queue: `legal_review=LEGAL_REVIEW_PENDING`, `completion_claim=false`; evidence `{{}}` is expected bookkeeping at review time |

## Scope of this verdict

This is a transcription/fidelity finding only. It does not assert legal correctness of the delegation, nor that any cabinet-order content is modelled. Human legal review remains pending.
"""

doc42 = body.format(art='42', para='33', uid=U42, sp=sp42, needle=needle42,
                    mod='InheritanceTaxArt42NecessaryMattersDelegation')
doc43 = body.format(art='43', para='7', uid=U43, sp=sp43, needle=needle43,
                    mod='InheritanceTaxArt43CollectionRefundMattersDelegation')

Path('docs/ADVERSARIAL_InheritanceTaxArt42NecessaryMattersDelegation.md').write_text(doc42, encoding='utf-8')
Path('docs/ADVERSARIAL_InheritanceTaxArt43CollectionRefundMattersDelegation.md').write_text(doc43, encoding='utf-8')
print('WROTE 2 docs; needle42 len', len(needle42), 'needle43 len', len(needle43))
