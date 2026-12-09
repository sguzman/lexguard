# Product source capture — 2026-12-09

Run 48432227771, head 445d20d: all 15 HTTP 200 HTML captures verified; 10 candidate segmentations (919 leaf blocks). Five failures caused by absence of semantic main. Durable compact evidence in data/google/product-capture-evidence-20261209.json. No raw source bytes in repository.

Play has unique id content. YouTube general and paid have unique id main-content and main. Chrome has one h1 and six p nodes but no semantic main. Drive has three article nodes, one h1, eleven p nodes. New source-specific candidate selectors use known content markers and minimum paragraph count; Chrome and Drive require smallest matching container, not entire body. A unique semantic main still takes precedence; ambiguous semantic main is rejected. Fallbacks reject missing or multiple matches. Segmentation now follows recorded selector and checks serialized-region identity. Fixtures cover valid fallback, wrong-page rejection, duplicates and Chrome container choice. Not yet executed.

All 15 are re-probed because shared extraction/segmentation changed. Any fallback still failing remains explicitly unresolved. Candidate text is not full clause verification; leaf algorithm can omit direct parent text. YouTube US PDF remains separately reviewed, not captured in this HTML workflow.
