# Workflow Presentation Validation

This comparison checks JSON structure and unchanged saved data. It does not prove runtime functionality or visual quality.

Visual inspection is a separate user review. No workflow execution was performed by this validator.

## Frame Interpolation.json

Result: **PASS** — 24 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: 38.

Original SHA-256: `300c0e05bd3f2429864c511695213e4aba6f28199d1367829703c894ed41ac92`

Modified SHA-256: `1d94e06a8640e5952fb4860a060577f80ae567acc2043989d45b57d94e62a4c4`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /definitions/subgraphs/1/nodes/0/title | Node 20 (GetVideoComponents) | "Read Source FPS + Audio" | "Read Source FPS and Audio" | Allowed |
| /definitions/subgraphs/1/nodes/3/title | Node 4 (ComfyMathExpression) | "Select Every Nth (whole interval)" | "Select Every Nth Frame (Whole Interval)" | Allowed |
| /definitions/subgraphs/1/nodes/15/bgcolor | Node 18 (MarkdownNote) | "#653" | "#30343B" | Allowed |
| /definitions/subgraphs/1/nodes/15/color | Node 18 (MarkdownNote) | "#432" | "#35414A" | Allowed |
| /definitions/subgraphs/1/nodes/15/title | Node 18 (MarkdownNote) | "How it works" | "Quick Start" | Allowed |
| /definitions/subgraphs/1/nodes/15/widgets_values/0 | Note 18 | "### Exact FPS with even cadence\nChoose a target FPS preset; Original bypasses conversion. Reads source FPS automatically. Finds the smallest integer interpolation multiplier (1–16) whose generated FPS divided by target FPS is a whole number. VHS keeps every Nth frame. Unsupported combinations fall back to original FPS; check Actual FPS. 24 → 60: 5x then every 2nd frame. No extra Python nodes. Tail hold pads the final source-frame interval; fractional output lengths round up by less than one frame. Original audio is passed through. High multipliers use more memory. The native Custom Combo INDEX drives the integer target lookup. If a promoted choice does not update the index on your frontend, test the combo inside the subgraph or use the numeric version." | "### What It Does\n\nConvert a video to a supported target frame rate using NVIDIA RTX Frame Generation.\n\n### How to Use\n\n1. Connect a clip to **Video** and choose **Target FPS**. Select **Original** to keep the source rate.\n2. Use **Actual FPS** to check the result. Unsupported conversions fall back to the original rate.\n3. Connect **VIDEO** to a video preview or save node. Use **IMAGE** to access the frames.\n\n### Conversion Details\n\n### Exact FPS with even cadence\nChoose a target FPS preset; Original bypasses conversion. Reads source FPS automatically. Finds the smallest integer interpolation multiplier (1–16) whose generated FPS divided by target FPS is a whole number. VHS keeps every Nth frame. Unsupported combinations fall back to original FPS; check Actual FPS. 24 → 60: 5x then every 2nd frame. No extra Python nodes. Tail hold pads the final source-frame interval; fractional output lengths round up by less than one frame. Original audio is passed through. High multipliers use more memory. The native Custom Combo INDEX drives the integer target lookup. If a promoted choice does not update the index on your frontend, test the combo inside the subgraph or use the numeric version." | Allowed |
| /definitions/subgraphs/1/nodes/15/widgets_values_named/text | Note 18 | "### Exact FPS with even cadence\nChoose a target FPS preset; Original bypasses conversion. Reads source FPS automatically. Finds the smallest integer interpolation multiplier (1–16) whose generated FPS divided by target FPS is a whole number. VHS keeps every Nth frame. Unsupported combinations fall back to original FPS; check Actual FPS. 24 → 60: 5x then every 2nd frame. No extra Python nodes. Tail hold pads the final source-frame interval; fractional output lengths round up by less than one frame. Original audio is passed through. High multipliers use more memory. The native Custom Combo INDEX drives the integer target lookup. If a promoted choice does not update the index on your frontend, test the combo inside the subgraph or use the numeric version." | "### What It Does\n\nConvert a video to a supported target frame rate using NVIDIA RTX Frame Generation.\n\n### How to Use\n\n1. Connect a clip to **Video** and choose **Target FPS**. Select **Original** to keep the source rate.\n2. Use **Actual FPS** to check the result. Unsupported conversions fall back to the original rate.\n3. Connect **VIDEO** to a video preview or save node. Use **IMAGE** to access the frames.\n\n### Conversion Details\n\n### Exact FPS with even cadence\nChoose a target FPS preset; Original bypasses conversion. Reads source FPS automatically. Finds the smallest integer interpolation multiplier (1–16) whose generated FPS divided by target FPS is a whole number. VHS keeps every Nth frame. Unsupported combinations fall back to original FPS; check Actual FPS. 24 → 60: 5x then every 2nd frame. No extra Python nodes. Tail hold pads the final source-frame interval; fractional output lengths round up by less than one frame. Original audio is passed through. High multipliers use more memory. The native Custom Combo INDEX drives the integer target lookup. If a promoted choice does not update the index on your frontend, test the combo inside the subgraph or use the numeric version." | Allowed |
| /definitions/subgraphs/1/nodes/16/title | Node 19 (ComfyMathExpression) | "FPS preset (INDEX to INT)" | "Convert FPS Preset Index to Integer" | Allowed |
| /nodes/0/title | Node 32 (d8c0fbe5-b46e-4831-ac00-606bc2be33b1) | (absent; ComfyUI default) | "Read Video Metadata" | Allowed |
| /nodes/1/bgcolor | Node 33 (SaveVideo) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/1/color | Node 33 (SaveVideo) | (absent; ComfyUI default) | "#2B644C" | Allowed |
| /nodes/1/title | Node 33 (SaveVideo) | (absent; ComfyUI default) | "Save Video" | Allowed |
| /nodes/2/bgcolor | Node 34 (PreviewAny) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/2/color | Node 34 (PreviewAny) | (absent; ComfyUI default) | "#594A72" | Allowed |
| /nodes/2/title | Node 34 (PreviewAny) | "Video Metadata" | "Video Details" | Allowed |
| /nodes/3/color | Node 35 (548f8e3f-544f-46fe-8676-bdccb372f408) | "#35414A" | "#715B2D" | Allowed |
| /nodes/3/title | Node 35 (548f8e3f-544f-46fe-8676-bdccb372f408) | (absent; ComfyUI default) | "RTX Frame Interpolation" | Allowed |
| /nodes/4/bgcolor | Node 36 (LoadVideo) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/4/color | Node 36 (LoadVideo) | (absent; ComfyUI default) | "#235B74" | Allowed |
| /nodes/4/title | Node 36 (LoadVideo) | (absent; ComfyUI default) | "Input Video" | Allowed |
| /nodes/5/bgcolor | Node 37 (PreviewAny) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/5/color | Node 37 (PreviewAny) | (absent; ComfyUI default) | "#594A72" | Allowed |
| /nodes/6 | Authorized instructional note addition | (absent; ComfyUI default) | {"id": 38, "type": "MarkdownNote", "pos": [-540, 400], "size": [480, 360], "flags": {}, "order": 6, "mode": 0, "inputs": [], "outputs": [], "title": "Quick Start", "properties": {}, "widgets_values": ["### What It Does\n\nIncrease the frame rate of a video with NVIDIA RTX Frame Generation.\n\n### How to Use\n\n1. Load a clip in **Input Video**. Choose **Target FPS** in **RTX Frame Interpolation**.\n2. Click **Run**. Check **Actual FPS** because unsupported conversions can fall back to the original rate.\n3. Find the output in **Save Video** or under `ComfyUI/output/video/`."], "color": "#35414A", "bgcolor": "#30343B"} | Allowed |
| /last_node_id | Authorized instructional note addition | 37 | 38 | Allowed |

## Klein Dataset Maker.json

Result: **PASS** — 49 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: 381.

Original SHA-256: `c6abf4d32e6fd12e3a72c5595880b19876e5e3fdca45eca3654a872105c173d0`

Modified SHA-256: `6098718f7633cd942e0346f3f74e54a9f973195bc3669d66b7f7eee1060af5e9`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /groups/0/color | Group 1 | "#8AA" | "#35414A" | Allowed |
| /groups/1/color | Group 2 | "#a1309b" | "#235B74" | Allowed |
| /groups/2/color | Group 3 | "#3f789e" | "#35414A" | Allowed |
| /groups/3/color | Group 4 | "#a1309b" | "#235B74" | Allowed |
| /nodes/0/bgcolor | Node 153 (GetImageSize) | "#000" | "#30343B" | Allowed |
| /nodes/0/color | Node 153 (GetImageSize) | "#222" | "#35414A" | Allowed |
| /nodes/1/bgcolor | Node 351 (CLIPTextEncode) | "#535" | "#30343B" | Allowed |
| /nodes/1/color | Node 351 (CLIPTextEncode) | "#323" | "#35414A" | Allowed |
| /nodes/2/bgcolor | Node 146 (CLIPLoader) | "#3f5159" | "#30343B" | Allowed |
| /nodes/2/color | Node 146 (CLIPLoader) | "#2a363b" | "#35414A" | Allowed |
| /nodes/3/bgcolor | Node 149 (VAELoader) | "#3f5159" | "#30343B" | Allowed |
| /nodes/3/color | Node 149 (VAELoader) | "#2a363b" | "#35414A" | Allowed |
| /nodes/4/bgcolor | Node 155 (VAEEncode) | "#000" | "#30343B" | Allowed |
| /nodes/4/color | Node 155 (VAEEncode) | "#222" | "#35414A" | Allowed |
| /nodes/5/bgcolor | Node 156 (ReferenceLatent) | "#000" | "#30343B" | Allowed |
| /nodes/5/color | Node 156 (ReferenceLatent) | "#222" | "#35414A" | Allowed |
| /nodes/6/bgcolor | Node 154 (ReferenceLatent) | "#000" | "#30343B" | Allowed |
| /nodes/6/color | Node 154 (ReferenceLatent) | "#222" | "#35414A" | Allowed |
| /nodes/7/bgcolor | Node 159 (ConditioningZeroOut) | "#000" | "#30343B" | Allowed |
| /nodes/7/color | Node 159 (ConditioningZeroOut) | "#222" | "#35414A" | Allowed |
| /nodes/8/bgcolor | Node 377 (CR Prompt List) | "#535" | "#30343B" | Allowed |
| /nodes/8/color | Node 377 (CR Prompt List) | "#323" | "#235B74" | Allowed |
| /nodes/8/title | Node 377 (CR Prompt List) | (absent; ComfyUI default) | "Dataset Prompts" | Allowed |
| /nodes/9/bgcolor | Node 179 (EmptyFlux2LatentImage) | "#355" | "#30343B" | Allowed |
| /nodes/9/color | Node 179 (EmptyFlux2LatentImage) | "#233" | "#35414A" | Allowed |
| /nodes/10/bgcolor | Node 342 (Flux2Scheduler) | "#355" | "#30343B" | Allowed |
| /nodes/10/color | Node 342 (Flux2Scheduler) | "#233" | "#35414A" | Allowed |
| /nodes/11/bgcolor | Node 308 (KSamplerSelect) | "#355" | "#30343B" | Allowed |
| /nodes/11/color | Node 308 (KSamplerSelect) | "#233" | "#35414A" | Allowed |
| /nodes/12/bgcolor | Node 186 (CFGGuider) | "#355" | "#30343B" | Allowed |
| /nodes/12/color | Node 186 (CFGGuider) | "#233" | "#35414A" | Allowed |
| /nodes/13/bgcolor | Node 280 (SaveImage) | "#653" | "#30343B" | Allowed |
| /nodes/13/color | Node 280 (SaveImage) | "#432" | "#2B644C" | Allowed |
| /nodes/13/title | Node 280 (SaveImage) | "Save Image (Set your directory)" | "Save Image (Set Your Directory)" | Allowed |
| /nodes/14/bgcolor | Node 188 (SamplerCustomAdvanced) | "#355" | "#30343B" | Allowed |
| /nodes/14/color | Node 188 (SamplerCustomAdvanced) | "#233" | "#35414A" | Allowed |
| /nodes/15/bgcolor | Node 143 (VAEDecode) | "#355" | "#30343B" | Allowed |
| /nodes/15/color | Node 143 (VAEDecode) | "#233" | "#35414A" | Allowed |
| /nodes/16/bgcolor | Node 185 (RandomNoise) | "#355" | "#30343B" | Allowed |
| /nodes/16/color | Node 185 (RandomNoise) | "#233" | "#715B2D" | Allowed |
| /nodes/16/title | Node 185 (RandomNoise) | (absent; ComfyUI default) | "Seed" | Allowed |
| /nodes/17/bgcolor | Node 151 (ImageScaleToTotalPixels) | "#000" | "#30343B" | Allowed |
| /nodes/17/color | Node 151 (ImageScaleToTotalPixels) | "#222" | "#35414A" | Allowed |
| /nodes/18/bgcolor | Node 76 (LoadImage) | "#353" | "#30343B" | Allowed |
| /nodes/18/color | Node 76 (LoadImage) | "#232" | "#235B74" | Allowed |
| /nodes/20/bgcolor | Node 145 (UNETLoader) | "#3f5159" | "#30343B" | Allowed |
| /nodes/20/color | Node 145 (UNETLoader) | "#2a363b" | "#35414A" | Allowed |
| /nodes/21 | Authorized instructional note addition | (absent; ComfyUI default) | {"id": 381, "type": "MarkdownNote", "pos": [-1380, 280], "size": [480, 360], "flags": {}, "order": 21, "mode": 0, "inputs": [], "outputs": [], "title": "Quick Start", "properties": {}, "widgets_values": ["### What It Does\n\nMake a set of edited images from one reference headshot and a list of prompts.\n\n### How to Use\n\n1. Load your source in **Reference Headshot**.\n2. Enter one instruction per line in **Dataset Prompts**. Set **max_rows** to 1 for a first test. Use **start_index** to pick the first row.\n3. Set the filename prefix in **Save Image (Set Your Directory)** and click **Run**. Find the images under `ComfyUI/output/`."], "color": "#35414A", "bgcolor": "#30343B"} | Allowed |
| /last_node_id | Authorized instructional note addition | 380 | 381 | Allowed |

## Klein Edit.json

Result: **PASS** — 19 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `abce405fdedac62db2a1ebc2e9e0bddf580c02e4e8d950e2062b62e156ef7dc2`

Modified SHA-256: `a67773c3709928b288ac85f58f70e7c836dc2310578c22f9cd8794a9efdae93c`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /definitions/subgraphs/2/nodes/0/bgcolor | Node 306 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/2/nodes/0/color | Node 306 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/2/nodes/1/bgcolor | Node 307 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/2/nodes/1/color | Node 307 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/2/nodes/2/bgcolor | Node 308 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/2/nodes/2/color | Node 308 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/2/nodes/3/title | Node 309 (GLSLShader) | "01 \| Dirty lens & missed focus" | "01 · Dirty Lens and Missed Focus" | Allowed |
| /definitions/subgraphs/2/nodes/4/title | Node 310 (GLSLShader) | "02 \| Digital zoom & artifacts" | "02 · Digital Zoom and Artifacts" | Allowed |
| /definitions/subgraphs/3/nodes/0/bgcolor | Node 300 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/3/nodes/0/color | Node 300 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/3/nodes/1/bgcolor | Node 301 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/3/nodes/1/color | Node 301 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/3/nodes/2/bgcolor | Node 302 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/3/nodes/2/color | Node 302 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/3/nodes/3/title | Node 303 (GLSLShader) | "01 \| Optics & exposure motion" | "01 · Optics and Exposure Motion" | Allowed |
| /definitions/subgraphs/3/nodes/4/title | Node 304 (GLSLShader) | "02 \| Smartphone ISP" | "02 · Smartphone Image Processing" | Allowed |
| /definitions/subgraphs/3/nodes/5/title | Node 305 (GLSLShader) | "03 \| Noise, compression & master mix" | "03 · Noise, Compression, and Final Blend" | Allowed |
| /nodes/3/title | Node 737 (SaveImage) | (absent; ComfyUI default) | "Save Image" | Allowed |
| /nodes/10/title | Node 800 (SaveImage) | (absent; ComfyUI default) | "Save Image" | Allowed |

## Klein Face Maker.json

Result: **PASS** — 1 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `b823a4eb88b7bbf19392787ba3df9ba459099606eb64f8e1bf65d807e2f8dfc2`

Modified SHA-256: `d43089bc86c381f0fd95e765f36ab4ad03cc8bbbc6f50494b8b6acf273736519`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /nodes/14/title | Node 115 (SaveImage) | (absent; ComfyUI default) | "Save Image" | Allowed |

## Krea2 Turbo.json

Result: **PASS** — 18 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `1886a9e6013fde07aebdf946749ec6075cc3da8fbf7f4c43c75e05407121be11`

Modified SHA-256: `64ad585032af45d074867404bf6a2a9786ceb17c9b9689fcd0d8946484ed6378`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /definitions/subgraphs/2/nodes/0/bgcolor | Node 300 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/2/nodes/0/color | Node 300 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/2/nodes/1/bgcolor | Node 301 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/2/nodes/1/color | Node 301 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/2/nodes/2/bgcolor | Node 302 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/2/nodes/2/color | Node 302 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/2/nodes/3/title | Node 303 (GLSLShader) | "01 \| Optics & exposure motion" | "01 · Optics and Exposure Motion" | Allowed |
| /definitions/subgraphs/2/nodes/4/title | Node 304 (GLSLShader) | "02 \| Smartphone ISP" | "02 · Smartphone Image Processing" | Allowed |
| /definitions/subgraphs/2/nodes/5/title | Node 305 (GLSLShader) | "03 \| Noise, compression & master mix" | "03 · Noise, Compression, and Final Blend" | Allowed |
| /definitions/subgraphs/3/nodes/0/bgcolor | Node 306 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/3/nodes/0/color | Node 306 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/3/nodes/1/bgcolor | Node 307 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/3/nodes/1/color | Node 307 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/3/nodes/2/bgcolor | Node 308 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/3/nodes/2/color | Node 308 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/3/nodes/3/title | Node 309 (GLSLShader) | "01 \| Dirty lens & missed focus" | "01 · Dirty Lens and Missed Focus" | Allowed |
| /definitions/subgraphs/3/nodes/4/title | Node 310 (GLSLShader) | "02 \| Digital zoom & artifacts" | "02 · Digital Zoom and Artifacts" | Allowed |
| /nodes/4/title | Node 29 (SaveImage) | (absent; ComfyUI default) | "Save Image" | Allowed |

## LTX Video 2.5 I2V.json

Result: **PASS** — 3 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `d6ff12f894b67b586770368932cd7c9c9fceff5a8153e73af926532f6fbdd309`

Modified SHA-256: `0b22f6c2e684c7e1bf4266882a59eed90247c92e4cc82cfd364b449bb0994ecc`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /nodes/0/title | Node 75 (SaveVideo) | (absent; ComfyUI default) | "Save Video" | Allowed |
| /nodes/8/bgcolor | Node 414 (PreviewAny) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/8/color | Node 414 (PreviewAny) | (absent; ComfyUI default) | "#594A72" | Allowed |

## Minimax H3 I2V.json

Result: **PASS** — 2 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `dd25829016d5eb99c116d95f22914cfe541d23fca66b6eb2e13c0b7bc94586e5`

Modified SHA-256: `e757b7afde5bb6c551b6a0e7f39bcdf7ee55c360d51ce1027464c48de02c23cc`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /nodes/1/title | Node 293 (SeedNode) | (absent; ComfyUI default) | "Seed" | Allowed |
| /nodes/2/title | Node 290 (SaveVideo) | (absent; ComfyUI default) | "Save Video" | Allowed |

## Minimax H3 R2V.json

Result: **PASS** — 1 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `ebf460d71d6f28cbeaee064b850df13cafcbe2d55ac7cdd353acbe5d1e90f171`

Modified SHA-256: `ba988ff1bda045a4aa6e958ef64cecd966f49d67fe84e3c9ae59981c943564c0`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /nodes/0/title | Node 352 (SaveVideo) | (absent; ComfyUI default) | "Save Video" | Allowed |

## Minimax H3 T2V.json

Result: **PASS** — 2 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `832ddf95067d9b9a9f1174dfd57e2cbc2a38b50be694a1215367376d69a3ab05`

Modified SHA-256: `f87a8bba627d825fc0399f726efb6b43ea030c0e0b7736ad543e38eee55d3eb4`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /nodes/1/title | Node 293 (SeedNode) | (absent; ComfyUI default) | "Seed" | Allowed |
| /nodes/2/title | Node 290 (SaveVideo) | (absent; ComfyUI default) | "Save Video" | Allowed |

## Phone Post Processing.json

Result: **PASS** — 46 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: 320.

Original SHA-256: `78b7ca1d6c01ef8764c92db1f0fa95782e5263faf42624bb6454dd130e8137f6`

Modified SHA-256: `89ffaee7d3d2249c32874c8b44f0e49f393a46ff39facb4e902440a6adbfd06d`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /definitions/subgraphs/0/nodes/0/bgcolor | Node 300 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/0/nodes/0/color | Node 300 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/0/nodes/1/bgcolor | Node 301 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/0/nodes/1/color | Node 301 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/0/nodes/2/bgcolor | Node 302 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/0/nodes/2/color | Node 302 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/0/nodes/3/title | Node 303 (GLSLShader) | "01 \| Optics & exposure motion" | "01 · Optics and Exposure Motion" | Allowed |
| /definitions/subgraphs/0/nodes/4/title | Node 304 (GLSLShader) | "02 \| Smartphone ISP" | "02 · Smartphone Image Processing" | Allowed |
| /definitions/subgraphs/0/nodes/5/title | Node 305 (GLSLShader) | "03 \| Noise, compression & master mix" | "03 · Noise, Compression, and Final Blend" | Allowed |
| /definitions/subgraphs/1/nodes/0/bgcolor | Node 306 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/1/nodes/0/color | Node 306 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/1/nodes/1/bgcolor | Node 307 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/1/nodes/1/color | Node 307 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/1/nodes/2/bgcolor | Node 308 (PrimitiveFloat) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/1/nodes/2/color | Node 308 (PrimitiveFloat) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/1/nodes/3/title | Node 309 (GLSLShader) | "01 \| Dirty lens & missed focus" | "01 · Dirty Lens and Missed Focus" | Allowed |
| /definitions/subgraphs/1/nodes/4/title | Node 310 (GLSLShader) | "02 \| Digital zoom & artifacts" | "02 · Digital Zoom and Artifacts" | Allowed |
| /nodes/0/bgcolor | Node 311 (LoadImage) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/0/color | Node 311 (LoadImage) | (absent; ComfyUI default) | "#235B74" | Allowed |
| /nodes/0/title | Node 311 (LoadImage) | "Test image" | "Input Image" | Allowed |
| /nodes/1/bgcolor | Node 312 (e1202055-c982-4112-b613-5caa15089bbc) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/1/color | Node 312 (e1202055-c982-4112-b613-5caa15089bbc) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /nodes/1/title | Node 312 (e1202055-c982-4112-b613-5caa15089bbc) | (absent; ComfyUI default) | "Phone Photo Finish" | Allowed |
| /nodes/2/bgcolor | Node 313 (6c447a6d-7788-4c14-a019-6a4795d3887e) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/2/color | Node 313 (6c447a6d-7788-4c14-a019-6a4795d3887e) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /nodes/2/title | Node 313 (6c447a6d-7788-4c14-a019-6a4795d3887e) | (absent; ComfyUI default) | "Phone Photo Imperfections" | Allowed |
| /nodes/3/bgcolor | Node 314 (PreviewImage) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/3/color | Node 314 (PreviewImage) | (absent; ComfyUI default) | "#594A72" | Allowed |
| /nodes/3/title | Node 314 (PreviewImage) | "01 \| Original" | "Original Image" | Allowed |
| /nodes/4/bgcolor | Node 315 (PreviewImage) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/4/color | Node 315 (PreviewImage) | (absent; ComfyUI default) | "#594A72" | Allowed |
| /nodes/4/title | Node 315 (PreviewImage) | "02 \| Phone Finish" | "Phone Finish Preview" | Allowed |
| /nodes/5/bgcolor | Node 316 (PreviewImage) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/5/color | Node 316 (PreviewImage) | (absent; ComfyUI default) | "#594A72" | Allowed |
| /nodes/5/title | Node 316 (PreviewImage) | "03 \| With Imperfections" | "Imperfections Preview" | Allowed |
| /nodes/6/bgcolor | Node 317 (Note) | "#653" | "#30343B" | Allowed |
| /nodes/6/color | Node 317 (Note) | "#432" | "#35414A" | Allowed |
| /nodes/6/title | Node 317 (Note) | "Strength Guide \| Phone Finish" | "Phone Finish Strength Guide" | Allowed |
| /nodes/7/bgcolor | Node 318 (Note) | "#653" | "#30343B" | Allowed |
| /nodes/7/color | Node 318 (Note) | "#432" | "#35414A" | Allowed |
| /nodes/7/title | Node 318 (Note) | "Strength Guide \| Imperfections" | "Imperfections Strength Guide" | Allowed |
| /nodes/8/bgcolor | Node 319 (Image Comparer (rgthree)) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/8/color | Node 319 (Image Comparer (rgthree)) | (absent; ComfyUI default) | "#594A72" | Allowed |
| /nodes/8/title | Node 319 (Image Comparer (rgthree)) | (absent; ComfyUI default) | "Image Comparison" | Allowed |
| /nodes/9 | Authorized instructional note addition | (absent; ComfyUI default) | {"id": 320, "type": "MarkdownNote", "pos": [-500, 100], "size": [480, 360], "flags": {}, "order": 9, "mode": 0, "inputs": [], "outputs": [], "title": "Quick Start", "properties": {}, "widgets_values": ["### What It Does\n\nGive a photo a phone-camera look and compare it with the original.\n\n### How to Use\n\n1. Load your photo in **Input Image**. Adjust **Intensity**, **Motion**, or **Low Light** in **Phone Photo Finish**.\n2. Use **Phone Photo Imperfections** for optional digital zoom, lens haze, or missed focus. See the strength guides for examples.\n3. Click **Run** and compare the results in **Image Comparison**."], "color": "#35414A", "bgcolor": "#30343B"} | Allowed |
| /last_node_id | Authorized instructional note addition | 319 | 320 | Allowed |

## Qwen Image 2.1 Edit.json

Result: **PASS** — 2 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `f11d0c2c6257e7fe002bb6ced060388dfb3871a92b82e549063d52556bf1a07b`

Modified SHA-256: `0984c665eba439faed5421769476e0bbb8ba17db97463b320a5ab2f7b53c303c`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /nodes/2/title | Node 934 (SeedNode) | (absent; ComfyUI default) | "Seed" | Allowed |
| /nodes/3/title | Node 939 (SaveImage) | (absent; ComfyUI default) | "Save Image" | Allowed |

## Qwen Image 2.1 Inpaint.json

Result: **PASS** — 2 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `e0ed17e88a01e8014fa690ce81f4625213460e3a566cb53b54310fc1464a8675`

Modified SHA-256: `abda61f6740fecd60199eb8496614db63753ed76c7ad81a6071d75a507fad83f`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /nodes/4/title | Node 5 (SeedNode) | (absent; ComfyUI default) | "Seed" | Allowed |
| /nodes/6/title | Node 7 (SaveImage) | (absent; ComfyUI default) | "Save Image" | Allowed |

## RelayVSR Video x4 Upscale and Interpolation.json

Result: **PASS** — 12 changed fields; 0 unauthorized changes.

Original: `Working copy before cleanup`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `01f3ec80a120c9a0f746ef6d40594659160a3e81a59b95bff03d3929c29d630f`

Modified SHA-256: `6e3d82b6a52b846f42c25308b8d35d9b6134e5410b9d2687dc19ec5913011792`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /definitions/subgraphs/2/nodes/15/bgcolor | Node 230 (MarkdownNote) | "#653" | "#30343B" | Allowed |
| /definitions/subgraphs/2/nodes/15/color | Node 230 (MarkdownNote) | "#432" | "#35414A" | Allowed |
| /definitions/subgraphs/2/nodes/15/title | Node 230 (MarkdownNote) | "How it works" | "Quick Start" | Allowed |
| /definitions/subgraphs/2/nodes/15/widgets_values/0 | Note 230 | "### Exact FPS with even cadence\nChoose a target FPS preset; Original bypasses conversion. Reads source FPS automatically. Finds the smallest integer interpolation multiplier (1–16) whose generated FPS divided by target FPS is a whole number. VHS keeps every Nth frame. Unsupported combinations fall back to original FPS; check Actual FPS. 24 → 60: 5x then every 2nd frame. No extra Python nodes. Tail hold pads the final source-frame interval; fractional output lengths round up by less than one frame. Original audio is passed through. High multipliers use more memory. The native Custom Combo INDEX drives the integer target lookup. If a promoted choice does not update the index on your frontend, test the combo inside the subgraph or use the numeric version." | "### What It Does\n\nConvert a video to a supported target frame rate using NVIDIA RTX Frame Generation.\n\n### How to Use\n\n1. Connect a clip to **Video** and choose **Target FPS**. Select **Original** to keep the source rate.\n2. Use **Actual FPS** to check the result. Unsupported conversions fall back to the original rate.\n3. Connect **VIDEO** to a video preview or save node. Use **IMAGE** to access the frames.\n\n### Conversion Details\n\n### Exact FPS with even cadence\nChoose a target FPS preset; Original bypasses conversion. Reads source FPS automatically. Finds the smallest integer interpolation multiplier (1–16) whose generated FPS divided by target FPS is a whole number. VHS keeps every Nth frame. Unsupported combinations fall back to original FPS; check Actual FPS. 24 → 60: 5x then every 2nd frame. No extra Python nodes. Tail hold pads the final source-frame interval; fractional output lengths round up by less than one frame. Original audio is passed through. High multipliers use more memory. The native Custom Combo INDEX drives the integer target lookup. If a promoted choice does not update the index on your frontend, test the combo inside the subgraph or use the numeric version." | Allowed |
| /definitions/subgraphs/2/nodes/15/widgets_values_named/text | Note 230 | "### Exact FPS with even cadence\nChoose a target FPS preset; Original bypasses conversion. Reads source FPS automatically. Finds the smallest integer interpolation multiplier (1–16) whose generated FPS divided by target FPS is a whole number. VHS keeps every Nth frame. Unsupported combinations fall back to original FPS; check Actual FPS. 24 → 60: 5x then every 2nd frame. No extra Python nodes. Tail hold pads the final source-frame interval; fractional output lengths round up by less than one frame. Original audio is passed through. High multipliers use more memory. The native Custom Combo INDEX drives the integer target lookup. If a promoted choice does not update the index on your frontend, test the combo inside the subgraph or use the numeric version." | "### What It Does\n\nConvert a video to a supported target frame rate using NVIDIA RTX Frame Generation.\n\n### How to Use\n\n1. Connect a clip to **Video** and choose **Target FPS**. Select **Original** to keep the source rate.\n2. Use **Actual FPS** to check the result. Unsupported conversions fall back to the original rate.\n3. Connect **VIDEO** to a video preview or save node. Use **IMAGE** to access the frames.\n\n### Conversion Details\n\n### Exact FPS with even cadence\nChoose a target FPS preset; Original bypasses conversion. Reads source FPS automatically. Finds the smallest integer interpolation multiplier (1–16) whose generated FPS divided by target FPS is a whole number. VHS keeps every Nth frame. Unsupported combinations fall back to original FPS; check Actual FPS. 24 → 60: 5x then every 2nd frame. No extra Python nodes. Tail hold pads the final source-frame interval; fractional output lengths round up by less than one frame. Original audio is passed through. High multipliers use more memory. The native Custom Combo INDEX drives the integer target lookup. If a promoted choice does not update the index on your frontend, test the combo inside the subgraph or use the numeric version." | Allowed |
| /nodes/1/title | Node 106 (SaveVideo) | (absent; ComfyUI default) | "Save Video" | Allowed |
| /nodes/2/title | Node 108 (655021b4-71af-43ca-91cd-267bb1bd9167) | (absent; ComfyUI default) | "RelayVSR Video Upscaler" | Allowed |
| /nodes/3/widgets_values/0 | Note 200 | "### What It Does\n\nTrim a clip, upscale it with RelayVSR, and interpolate frames before saving the video.\n\n### How to Use\n\n1. Load a clip in **Input Video**. Adjust the start and duration in **Trim Video**. The saved settings take the first five seconds.\n2. Start with the saved **RelayVSR Video Upscaler** settings. In **Interpolate Frames**, choose **target_fps** and leave **preserve_playback_speed** enabled for normal-speed playback.\n3. Click **Run**. Check **Video Details** and find the `RelayVSR` video in `ComfyUI/output/video/`.\n\n### Model Setup and Advanced Settings\n\nIn the subgraph: `steps 1`, `cfg 1`, `euler` / `simple`, and a matching weight pair — `relayvsr_x4_int8_convrot` with `relayvsr_flash_vae_x4_fp32`.\n\nThe factor comes from the checkpoint, not from a widget, and mixing x4 with x2 files fails. The big model writes a keyframe every 15 frames; `VSRDecode` expands them to every frame.\n\n- For 2x, swap in `relayvsr_x2_lightx2v_int8_convrot` + `relayvsr_flash_vae_x2_fp32`. Nothing else changes.\n" | "### What It Does\n\nUpscale video with RelayVSR, convert its frame rate with NVIDIA RTX, and save the result.\n\n### How to Use\n\n1. Load a clip in **Input Video**. To work on an excerpt, enable the bypassed **Trim Video** node and set its start and duration.\n2. Start with the saved **RelayVSR Video Upscaler** settings. Choose **Target FPS** in **RTX Frame Interpolation** or select **Original** to keep the input rate.\n3. Click **Run** and check **Video Details** for the actual frame rate. Find the `RelayVSR` video under `ComfyUI/output/video/`.\n\n### Model Setup and Advanced Settings\n\nIn the subgraph: `steps 1`, `cfg 1`, `euler` / `simple`, and a matching weight pair — `relayvsr_x4_int8_convrot` with `relayvsr_flash_vae_x4_fp32`.\n\nThe factor comes from the checkpoint, not from a widget, and mixing x4 with x2 files fails. The big model writes a keyframe every 15 frames; `VSRDecode` expands them to every frame.\n\n- For 2x, swap in `relayvsr_x2_lightx2v_int8_convrot` + `relayvsr_flash_vae_x2_fp32`. Nothing else changes.\n" | Allowed |
| /nodes/3/widgets_values_named/text | Note 200 | "### What It Does\n\nTrim a clip, upscale it with RelayVSR, and interpolate frames before saving the video.\n\n### How to Use\n\n1. Load a clip in **Input Video**. Adjust the start and duration in **Trim Video**. The saved settings take the first five seconds.\n2. Start with the saved **RelayVSR Video Upscaler** settings. In **Interpolate Frames**, choose **target_fps** and leave **preserve_playback_speed** enabled for normal-speed playback.\n3. Click **Run**. Check **Video Details** and find the `RelayVSR` video in `ComfyUI/output/video/`.\n\n### Model Setup and Advanced Settings\n\nIn the subgraph: `steps 1`, `cfg 1`, `euler` / `simple`, and a matching weight pair — `relayvsr_x4_int8_convrot` with `relayvsr_flash_vae_x4_fp32`.\n\nThe factor comes from the checkpoint, not from a widget, and mixing x4 with x2 files fails. The big model writes a keyframe every 15 frames; `VSRDecode` expands them to every frame.\n\n- For 2x, swap in `relayvsr_x2_lightx2v_int8_convrot` + `relayvsr_flash_vae_x2_fp32`. Nothing else changes.\n" | "### What It Does\n\nUpscale video with RelayVSR, convert its frame rate with NVIDIA RTX, and save the result.\n\n### How to Use\n\n1. Load a clip in **Input Video**. To work on an excerpt, enable the bypassed **Trim Video** node and set its start and duration.\n2. Start with the saved **RelayVSR Video Upscaler** settings. Choose **Target FPS** in **RTX Frame Interpolation** or select **Original** to keep the input rate.\n3. Click **Run** and check **Video Details** for the actual frame rate. Find the `RelayVSR` video under `ComfyUI/output/video/`.\n\n### Model Setup and Advanced Settings\n\nIn the subgraph: `steps 1`, `cfg 1`, `euler` / `simple`, and a matching weight pair — `relayvsr_x4_int8_convrot` with `relayvsr_flash_vae_x4_fp32`.\n\nThe factor comes from the checkpoint, not from a widget, and mixing x4 with x2 files fails. The big model writes a keyframe every 15 frames; `VSRDecode` expands them to every frame.\n\n- For 2x, swap in `relayvsr_x2_lightx2v_int8_convrot` + `relayvsr_flash_vae_x2_fp32`. Nothing else changes.\n" | Allowed |
| /nodes/4/title | Node 202 (Video Slice) | (absent; ComfyUI default) | "Trim Video" | Allowed |
| /nodes/7/color | Node 232 (73b416e6-3d17-48bf-bdfe-78209173be4d) | "#35414A" | "#715B2D" | Allowed |
| /nodes/7/title | Node 232 (73b416e6-3d17-48bf-bdfe-78209173be4d) | (absent; ComfyUI default) | "RTX Frame Interpolation" | Allowed |
