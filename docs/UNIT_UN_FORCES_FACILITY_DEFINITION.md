# Unit review — 日本国における国際連合の軍隊の地位に関する協定の実施に伴う地方税法の臨時特例に関する法律 art.2(1)(6) 第二列第一句（CONDITION）

Normative unit id: `NORM|3f2a8da12d2428d8dec042c728a5413875a75031575be7ec79a612459ef44325`
Law: `329AC0000000188`, revision `329AC0000000188_20260401_508AC0000000002` (`CurrentEnforced`, enforcement `2026-04-01`).
Source: `data/raw/329AC0000000188_20260401_508AC0000000002.law.json`
SHA-256 (CRLF→LF): `0b656810c359c5f15abac674f5dce950efb361000335fcc70ae8926b9ef71361`
Provision: `LawBody[1]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/Item#6/ItemSentence/Column#2/Sentence#1`

Verbatim (CONDITION): 「派遣国の歳出外資金により国際連合の軍隊の使用する施設内に設置された諸機関のうち国際連合の軍隊が公認し、且つ、規制するもので、国際連合の軍隊の構成員及び軍属並びにこれらの者の家族（以下「国際連合の軍隊の構成員等」という。）の利用に供されるものをいう。」
Source-located text (pinned, verbatim unit text inside scoped article): `派遣国の歳出外資金により国際連合の軍隊の使用する施設内に設置された諸機関のうち国際連合の軍隊が公認し、且つ、規制するもので、国際連合の軍隊の構成員及び軍属並びにこれらの者の家族（以下「国際連合の軍隊の構成員等」という。）の利用に供されるものをいう。`

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H | The clause defines a 諸機関 as one that (a) is 派遣国の歳出外資金により set up, (b) sits 国際連合の軍隊の使用する施設内, (c) is 国際連合の軍隊が公認し, (d) 且つ、規制するもので, (e) is for 国際連合の軍隊の構成員及び軍属並びにこれらの者の家族の利用. Computable slice: `unForcesFacility org recognized regulated forMembers = org && recognized && regulated && forMembers`. No statutory numeral; anchored by verbatim needle. |
| T | Pin `data/TRANSCRIPTION_PINS/UnForcesFacilityDefinition.json`; `transcription_audit.py` scoped to art.2; needle unique; raw SHA `0b656810c359c5f15abac674f5dce950efb361000335fcc70ae8926b9ef71361`; revision `329AC0000000188_20260401_508AC0000000002`; `CurrentEnforced`. |
| D | PASS — verbatim-unique needle, correct revision/status, no blocking transcription defect. |
| C | `coverage.exact=true`, `unique_ids=true`, `status=COVERED`, `unhandled_conditions=[]`, no dependencies; `source_path` `LawBody[1]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/Item#6/ItemSentence/Column#2/Sentence#1`; verbatim unit text inside scoped article. |
| U | Only the boolean conjunction is modelled. Concrete organization, 派遣国の歳出外資金, 施設内, 公認, 規制, 構成員等, downstream 地方税法 effect, cross-law application need their own units. Human legal review `LEGAL_REVIEW_PENDING`. |

## Model and proof

- Impl: `UnForcesFacilityDefinition.lean` — `unForcesFacility : Bool→Bool→Bool→Bool→Bool`, `org && recognized && regulated && forMembers`.
- Independent spec: `UnForcesFacilityDefinitionSpec.lean` — `specUnForcesFacility`, nested `if … = true`, no implementation definitions reused.
- Universal kernel proof: `agree_unForcesFacility`, `cases <;> rfl`; axiom-free; no `sorry`/`admit`/`axiom`/`omega`/`simp`/`Classical.choice`.
- Tests: `UnForcesFacilityDefinitionTests.lean`, kernel-decided `by decide` examples; exhaustive 16-combination grid plus universal theorem; finite checks not presented as universal proof; boundary markers `0-0=0`,`1-1=0`.
- Units/domains recorded: discrete Bool flags; `Bool×Bool×Bool×Bool→Bool`; no numeric unit.
- `LEGAL_REVIEW_PENDING` on the separate legal axis; no legal-correctness claim; no whole-article/whole-law completion.
