# Local tax ordinance coverage (machine-generated)

Do not hand-edit. Regenerate: `python scripts/law_audit/inventory/local_ordinance_ledger.py`.

Objective §2 requires 地方税条例 to be collected per municipality. This ledger fixes the TARGET population at municipality granularity from the authoritative MIC local-government code list.

Acquired snapshots: 9 of 1794 (0.5017%). Acquired snapshots are SHA-pinned and mechanically phrase-reviewed only; none is formalized or kernel-proved, and human legal review is a separate axis (currently 0). This layer is separated from the 327-law national inventory, the treaty layer and the interpretive layer; no cross-layer counts are merged.

- source: 総務省 全国地方公共団体コード (nojimage/local-gov-code-jp mirror)
- source sha256: `9b5a7f7c11f1901d89d4cb5fd08ba6bfc02d3727a9b720dccd8abcd6d60d735f`
- prefectures: 47
- municipalities: 1747
- local governments total: 1794
- acquired: 9
- not acquired: 1785
- acquisition coverage: 0.5017%

## Per-prefecture target counts (acquired column)

| prefecture | local governments | acquired |
|---|---:|---:|
| 三重県 | 30 | 0 |
| 京都府 | 27 | 1 |
| 佐賀県 | 21 | 0 |
| 兵庫県 | 42 | 1 |
| 北海道 | 186 | 1 |
| 千葉県 | 55 | 0 |
| 和歌山県 | 31 | 0 |
| 埼玉県 | 64 | 0 |
| 大分県 | 19 | 0 |
| 大阪府 | 44 | 1 |
| 奈良県 | 40 | 0 |
| 宮城県 | 36 | 0 |
| 宮崎県 | 27 | 0 |
| 富山県 | 16 | 0 |
| 山口県 | 20 | 0 |
| 山形県 | 36 | 0 |
| 山梨県 | 28 | 0 |
| 岐阜県 | 43 | 0 |
| 岡山県 | 28 | 0 |
| 岩手県 | 34 | 0 |
| 島根県 | 20 | 0 |
| 広島県 | 24 | 0 |
| 徳島県 | 25 | 0 |
| 愛媛県 | 21 | 0 |
| 愛知県 | 55 | 1 |
| 新潟県 | 31 | 0 |
| 東京都 | 63 | 0 |
| 栃木県 | 26 | 0 |
| 沖縄県 | 42 | 0 |
| 滋賀県 | 20 | 0 |
| 熊本県 | 46 | 0 |
| 石川県 | 20 | 0 |
| 神奈川県 | 34 | 1 |
| 福井県 | 18 | 0 |
| 福岡県 | 61 | 3 |
| 福島県 | 60 | 0 |
| 秋田県 | 26 | 0 |
| 群馬県 | 36 | 0 |
| 茨城県 | 45 | 0 |
| 長崎県 | 22 | 0 |
| 長野県 | 78 | 0 |
| 青森県 | 41 | 0 |
| 静岡県 | 36 | 0 |
| 香川県 | 18 | 0 |
| 高知県 | 35 | 0 |
| 鳥取県 | 20 | 0 |
| 鹿児島県 | 44 | 0 |

## Acquired snapshots (mechanically reviewed; human legal review pending)

| local_id | name | sha256 (first 12) | status |
|---|---|---|---|
| LOCAL-011002 | 北海道札幌市 | `78c9a8add670` | ACQUIRED_MECHANICALLY_REVIEWED |
| LOCAL-141003 | 神奈川県横浜市 | `c61a8d62283f` | ACQUIRED_MECHANICALLY_REVIEWED |
| LOCAL-231002 | 愛知県名古屋市 | `d10051690c95` | ACQUIRED_MECHANICALLY_REVIEWED |
| LOCAL-262048 | 京都府宇治市 | `5d195a7f26cf` | ACQUIRED_MECHANICALLY_REVIEWED |
| LOCAL-271004 | 大阪府大阪市 | `d8941e0259c1` | ACQUIRED_MECHANICALLY_REVIEWED |
| LOCAL-281000 | 兵庫県神戸市 | `cc57f4267c9c` | ACQUIRED_MECHANICALLY_REVIEWED |
| LOCAL-401307 | 福岡県福岡市 | `58217d10bd31` | ACQUIRED_MECHANICALLY_REVIEWED |
| LOCAL-402168 | 福岡県小郡市 | `843ed3b60d9d` | ACQUIRED_MECHANICALLY_REVIEWED |
| LOCAL-404217 | 福岡県桂川町 | `bf2300de90dc` | ACQUIRED_MECHANICALLY_REVIEWED |
