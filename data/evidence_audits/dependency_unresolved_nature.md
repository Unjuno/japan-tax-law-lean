# §1 dependency-resolution finding (2026-11-30)

Measured from `build/task_queue.json` dependencies across all 268,107 units:

| Resolution | Count |
|---|---:|
| RESOLVED_IN_LEDGER | 64,855 |
| UNRESOLVED | 116,501 |
| EXTERNAL_UNVERIFIED (delegated orders) | 26,375 |
| HISTORICAL | 11,086 |

Top unresolved names: 財務省令 8,133; 改正法 4,610; 内国法 4,190;
外国法 3,672; 当該法 2,917; 総務省令 2,307; 連結親法 1,915; etc.

These are generic legal categories (ministerial orders, amending acts, domestic
and foreign laws) whose identity cannot be established from the pinned national
law inventory alone. `dependency_parser.py` deliberately refuses to bind them
silently. The unresolved-condition count is therefore not a parser defect; it
reflects genuinely missing external legal sources. No ID-preserving parser
change is warranted on this evidence.

Not legal advice; no completeness claim.
