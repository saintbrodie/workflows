# Workflow Presentation Validation

This comparison checks JSON structure and unchanged saved data. It does not prove runtime functionality or visual quality.

Visual inspection is a separate user review. No workflow execution was performed by this validator.

## Ideogram 4.6 Edit.json

Result: **PASS** — 44 changed fields; 0 unauthorized changes.

Original: `Working copy before standardization`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `200e31197570ae36cc0c2f17013769698e455b0c4e73d44d896cf9e9f5c4f17d`

Modified SHA-256: `14e87f59b8d87741b4bbedf571d46377e0a445c46f8d993b848c5024de10d715`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /definitions/subgraphs/0/groups/0/color | Group 1 | "#3f789e" | "#35414A" | Allowed |
| /definitions/subgraphs/0/groups/1/color | Group 2 | "#3f789e" | "#35414A" | Allowed |
| /definitions/subgraphs/0/groups/2/color | Group 5 | "#A88" | "#235B74" | Allowed |
| /definitions/subgraphs/0/groups/3/color | Group 3 | "#3f789e" | "#35414A" | Allowed |
| /definitions/subgraphs/0/groups/4/color | Group 6 | "#3f789e" | "#D2B16F" | Allowed |
| /definitions/subgraphs/0/nodes/0/bgcolor | Node 5 (PrimitiveStringMultiline) | "#533" | "#30343B" | Allowed |
| /definitions/subgraphs/0/nodes/0/color | Node 5 (PrimitiveStringMultiline) | "#322" | "#235B74" | Allowed |
| /definitions/subgraphs/0/nodes/2/bgcolor | Node 6 (PrimitiveBoolean) | "#533" | "#30343B" | Allowed |
| /definitions/subgraphs/0/nodes/2/color | Node 6 (PrimitiveBoolean) | "#322" | "#715B2D" | Allowed |
| /definitions/subgraphs/0/nodes/2/title | Node 6 (PrimitiveBoolean) | "Magic prompt (rewrite the prompt into a caption)" | "Use Prompt Enhancement" | Allowed |
| /definitions/subgraphs/0/nodes/5/title | Node 8 (ComfySwitchNode) | "Use the magic prompt caption" | "Select Prompt Caption" | Allowed |
| /definitions/subgraphs/0/nodes/6/title | Node 4 (LoraLoader) | "Magic prompt LoRA (text encoder only)" | "Magic Prompt LoRA (Text Encoder Only)" | Allowed |
| /definitions/subgraphs/0/nodes/7/bgcolor | Node 7 (Ideogram46MagicPrompt) | "#533" | "#30343B" | Allowed |
| /definitions/subgraphs/0/nodes/7/color | Node 7 (Ideogram46MagicPrompt) | "#322" | "#35414A" | Allowed |
| /definitions/subgraphs/0/nodes/7/title | Node 7 (Ideogram46MagicPrompt) | (absent; ComfyUI default) | "Ideogram 4.6 Magic Prompt" | Allowed |
| /definitions/subgraphs/0/nodes/8/bgcolor | Node 52 (PreviewAny) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/0/nodes/8/color | Node 52 (PreviewAny) | (absent; ComfyUI default) | "#594A72" | Allowed |
| /definitions/subgraphs/0/nodes/8/title | Node 52 (PreviewAny) | (absent; ComfyUI default) | "Selected Prompt Preview" | Allowed |
| /definitions/subgraphs/0/nodes/11/bgcolor | Node 59 (ReferenceMultiLatent) | "#533" | "#30343B" | Allowed |
| /definitions/subgraphs/0/nodes/11/color | Node 59 (ReferenceMultiLatent) | "#322" | "#35414A" | Allowed |
| /definitions/subgraphs/0/nodes/11/title | Node 59 (ReferenceMultiLatent) | (absent; ComfyUI default) | "Set Reference Multi Latent" | Allowed |
| /definitions/subgraphs/0/nodes/20/title | Node 96 (ComfySwitchNode) | "custom h" | "Select Output Height" | Allowed |
| /definitions/subgraphs/0/nodes/21/title | Node 97 (ComfySwitchNode) | "custom w" | "Select Output Width" | Allowed |
| /definitions/subgraphs/0/nodes/23/title | Node 99 (ComfyMathExpression) | "megapixel int to float" | "Convert Megapixels to Float" | Allowed |
| /definitions/subgraphs/0/nodes/24/bgcolor | Node 100 (PrimitiveBoolean) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /definitions/subgraphs/0/nodes/24/color | Node 100 (PrimitiveBoolean) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /definitions/subgraphs/0/nodes/24/title | Node 100 (PrimitiveBoolean) | "custom h/w?" | "Use Custom Ratio" | Allowed |
| /definitions/subgraphs/0/nodes/26/title | Node 102 (ComfySwitchNode) | "custom latent" | "Select Output Latent Size" | Allowed |
| /nodes/0/bgcolor | Node 18 (SaveImage) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/0/color | Node 18 (SaveImage) | (absent; ComfyUI default) | "#2B644C" | Allowed |
| /nodes/0/title | Node 18 (SaveImage) | (absent; ComfyUI default) | "Save Image" | Allowed |
| /nodes/1/bgcolor | Node 51 (MarkdownNote) | "#000" | "#30343B" | Allowed |
| /nodes/1/color | Node 51 (MarkdownNote) | "#222" | "#35414A" | Allowed |
| /nodes/1/title | Node 51 (MarkdownNote) | "Ideogram 4.6 · Image Edit" | "Quick Start" | Allowed |
| /nodes/1/widgets_values/0 | Note 51 | "# Ideogram 4.6 · Image Edit\n\n## Input Asset\n\n- [studio_portrait_young.png](https://raw.githubusercontent.com/Comfy-Org/workflow_templates/refs/heads/main/input/studio_portrait_young.png)\n\nEdit a picture by describing the change. The source travels through the graph **three times**, always in the same order:\n\n1. `Resize Image` → `Set Reference Multi Latent` — encodes the picture and appends its latent to the conditioning\n2. `Ideogram 4.6 Magic Prompt` → `images` — the rewriter reads it while producing the caption\n3. `Ideogram 4.6 Snapback` → `reference` — restores the pixels you did not ask to change\n\n**Prompt rewriter**\n\n- `Ideogram 4.6 Magic Prompt` runs Qwen3-VL-8B with the magic prompt LoRA\n- the caption it produces is what `CLIP Text Encode (no LoRA)` sends to the sampler\n- switch the `BOOL` node off to send your own text verbatim — exact copy, hex codes, JSON captions\n\n**Sampler** — 12 steps, mu 1.25, sigma 2.25, alpha 0.25, `euler` inside `Sampler Custom Advanced`\n\n**Snapback**\n\n- defaults 15 / 8 / 60 with shade match on\n- any pixel whose blurred mean RGB moves under 15 levels stays as it was, so skin, hair and background survive\n\n**Prompting**\n\n- describe the change, not the whole picture: \"a forest-green wool coat, a cream scarf\"\n- say what must not move\n- one change per run beats three" | "### What It Does\n\nEdit a reference image with Ideogram 4.6 by describing the changes you want.\n\n### How to Use\n\n1. Load your original in **Reference Image**. It connects to **Image 1**. Connect extra references to **Image 2** through **Image 5** if needed.\n2. In **Ideogram 4.6 Edit**, describe what should change and what should stay the same. Turn off **Prompt Enhance** if you want your wording used verbatim.\n3. Click **Run**. **Save Image** writes the result under `ComfyUI/output/` with the `ideogram_4_6_image_edit` prefix.\n\n### Setup and Reference\n\n## Input Asset\n\n- [studio_portrait_young.png](https://raw.githubusercontent.com/Comfy-Org/workflow_templates/refs/heads/main/input/studio_portrait_young.png)\n\nEdit a picture by describing the change. The source travels through the graph **three times**, always in the same order:\n\n1. `Resize Image` → `Set Reference Multi Latent` — encodes the picture and appends its latent to the conditioning\n2. `Ideogram 4.6 Magic Prompt` → `images` — the rewriter reads it while producing the caption\n3. `Ideogram 4.6 Snapback` → `reference` — restores the pixels you did not ask to change\n\n**Prompt rewriter**\n\n- `Ideogram 4.6 Magic Prompt` runs Qwen3-VL-8B with the magic prompt LoRA\n- the caption it produces is what `CLIP Text Encode (no LoRA)` sends to the sampler\n- turn **Prompt Enhance** off to send your own text verbatim — exact copy, hex codes, JSON captions\n\n**Sampler** — 12 steps, mu 1.25, sigma 2.25, alpha 0.25, `euler` inside `Sampler Custom Advanced`\n\n**Snapback**\n\n- defaults 15 / 8 / 60 with shade match on\n- any pixel whose blurred mean RGB moves under 15 levels stays as it was, so skin, hair and background survive\n\n**Prompting**\n\n- describe the change, not the whole picture: \"a forest-green wool coat, a cream scarf\"\n- say what must not move\n- one change per run beats three" | Allowed |
| /nodes/1/widgets_values_named/text | Note 51 | "# Ideogram 4.6 · Image Edit\n\n## Input Asset\n\n- [studio_portrait_young.png](https://raw.githubusercontent.com/Comfy-Org/workflow_templates/refs/heads/main/input/studio_portrait_young.png)\n\nEdit a picture by describing the change. The source travels through the graph **three times**, always in the same order:\n\n1. `Resize Image` → `Set Reference Multi Latent` — encodes the picture and appends its latent to the conditioning\n2. `Ideogram 4.6 Magic Prompt` → `images` — the rewriter reads it while producing the caption\n3. `Ideogram 4.6 Snapback` → `reference` — restores the pixels you did not ask to change\n\n**Prompt rewriter**\n\n- `Ideogram 4.6 Magic Prompt` runs Qwen3-VL-8B with the magic prompt LoRA\n- the caption it produces is what `CLIP Text Encode (no LoRA)` sends to the sampler\n- switch the `BOOL` node off to send your own text verbatim — exact copy, hex codes, JSON captions\n\n**Sampler** — 12 steps, mu 1.25, sigma 2.25, alpha 0.25, `euler` inside `Sampler Custom Advanced`\n\n**Snapback**\n\n- defaults 15 / 8 / 60 with shade match on\n- any pixel whose blurred mean RGB moves under 15 levels stays as it was, so skin, hair and background survive\n\n**Prompting**\n\n- describe the change, not the whole picture: \"a forest-green wool coat, a cream scarf\"\n- say what must not move\n- one change per run beats three" | "### What It Does\n\nEdit a reference image with Ideogram 4.6 by describing the changes you want.\n\n### How to Use\n\n1. Load your original in **Reference Image**. It connects to **Image 1**. Connect extra references to **Image 2** through **Image 5** if needed.\n2. In **Ideogram 4.6 Edit**, describe what should change and what should stay the same. Turn off **Prompt Enhance** if you want your wording used verbatim.\n3. Click **Run**. **Save Image** writes the result under `ComfyUI/output/` with the `ideogram_4_6_image_edit` prefix.\n\n### Setup and Reference\n\n## Input Asset\n\n- [studio_portrait_young.png](https://raw.githubusercontent.com/Comfy-Org/workflow_templates/refs/heads/main/input/studio_portrait_young.png)\n\nEdit a picture by describing the change. The source travels through the graph **three times**, always in the same order:\n\n1. `Resize Image` → `Set Reference Multi Latent` — encodes the picture and appends its latent to the conditioning\n2. `Ideogram 4.6 Magic Prompt` → `images` — the rewriter reads it while producing the caption\n3. `Ideogram 4.6 Snapback` → `reference` — restores the pixels you did not ask to change\n\n**Prompt rewriter**\n\n- `Ideogram 4.6 Magic Prompt` runs Qwen3-VL-8B with the magic prompt LoRA\n- the caption it produces is what `CLIP Text Encode (no LoRA)` sends to the sampler\n- turn **Prompt Enhance** off to send your own text verbatim — exact copy, hex codes, JSON captions\n\n**Sampler** — 12 steps, mu 1.25, sigma 2.25, alpha 0.25, `euler` inside `Sampler Custom Advanced`\n\n**Snapback**\n\n- defaults 15 / 8 / 60 with shade match on\n- any pixel whose blurred mean RGB moves under 15 levels stays as it was, so skin, hair and background survive\n\n**Prompting**\n\n- describe the change, not the whole picture: \"a forest-green wool coat, a cream scarf\"\n- say what must not move\n- one change per run beats three" | Allowed |
| /nodes/2/bgcolor | Node 89 (2b74197d-c9db-455c-a157-dfde23baf9f2) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/2/color | Node 89 (2b74197d-c9db-455c-a157-dfde23baf9f2) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /nodes/2/title | Node 89 (2b74197d-c9db-455c-a157-dfde23baf9f2) | (absent; ComfyUI default) | "Ideogram 4.6 Edit" | Allowed |
| /nodes/3/bgcolor | Node 90 (LoadImage) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/3/color | Node 90 (LoadImage) | (absent; ComfyUI default) | "#235B74" | Allowed |
| /nodes/3/title | Node 90 (LoadImage) | (absent; ComfyUI default) | "Reference Image" | Allowed |
| /nodes/4/bgcolor | Node 93 (PrimitiveInt) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/4/color | Node 93 (PrimitiveInt) | (absent; ComfyUI default) | "#715B2D" | Allowed |

## Remove Background (BiRefNet v2).json

Result: **PASS** — 15 changed fields; 0 unauthorized changes.

Original: `Working copy before standardization`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: enabled.

Instructional note addition allowance: none.

Original SHA-256: `a29e9cdb189c002532a52578bdf846bdd114ed287a16f21bd5dff8addea4e16c`

Modified SHA-256: `f9aa2035f894679b9c7a84dcf0ffffd600683f9bcaf99c38d8f1606352e123e8`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /definitions/subgraphs/0/nodes/6/title | Node 28 (ComfySwitchNode) | "feather?" | "Apply Mask Feathering" | Allowed |
| /nodes/0/bgcolor | Node 22 (SaveImage) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/0/color | Node 22 (SaveImage) | (absent; ComfyUI default) | "#2B644C" | Allowed |
| /nodes/0/title | Node 22 (SaveImage) | (absent; ComfyUI default) | "Save Image" | Allowed |
| /nodes/1/bgcolor | Node 19 (8808fd70-f3d3-4e91-9245-a7114542b51a) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/1/color | Node 19 (8808fd70-f3d3-4e91-9245-a7114542b51a) | (absent; ComfyUI default) | "#715B2D" | Allowed |
| /nodes/1/title | Node 19 (8808fd70-f3d3-4e91-9245-a7114542b51a) | (absent; ComfyUI default) | "Remove Background (BiRefNet v2)" | Allowed |
| /nodes/2/bgcolor | Node 20 (MaskPreview) | (absent; ComfyUI default) | "#30343B" | Allowed |
| /nodes/2/color | Node 20 (MaskPreview) | (absent; ComfyUI default) | "#594A72" | Allowed |
| /nodes/2/title | Node 20 (MaskPreview) | (absent; ComfyUI default) | "Mask Preview" | Allowed |
| /nodes/3/bgcolor | Node 21 (MarkdownNote) | "#000" | "#30343B" | Allowed |
| /nodes/3/color | Node 21 (MarkdownNote) | "#222" | "#35414A" | Allowed |
| /nodes/3/title | Node 21 (MarkdownNote) | "Note: BiRefNet v2" | "Quick Start" | Allowed |
| /nodes/3/widgets_values/0 | Note 21 | "## Remove Background: BiRefNet v2\n\nBiRefNet v2 returns an RGBA cutout plus the raw matte, and keeps thin structure — hair strands, wires, mesh — in the matte.\n\n**bg_removal_name** picks the checkpoint. **expand** grows (positive) or shrinks (negative) the mask edge; `0` keeps the matte exactly as the model produced it.\n\n\| Checkpoint \| Use it for \|\n\| --- \| --- \|\n\| `birefnet_v2_dis5k_bf16` (default, 596 MB) \| General cutouts with fine detail \|\n\| `birefnet_v2_lite_dis5k_bf16` (67.6 MB) \| Same task, about 2x faster, slightly less precise \|\n\| `birefnet_v2_hrsod_bf16` (596 MB) \| Large photos — raise **resolution** inside the subgraph to 2048+ \|\n\| `birefnet_v2_cod_bf16` (596 MB) \| Subjects that blend into their surroundings \|\n\nThese are the paper's benchmark checkpoints; the author still points to BiRefNet v1 for matting. Replace the sample photo in **Load Image**.\n\n## Model Links\n\n- [Hugging Face: Comfy-Org/BiRefNet-v2](https://huggingface.co/Comfy-Org/BiRefNet-v2)\n\n### Alternative Repos\n\n- [ModelScope: Comfy-Org/BiRefNet-v2](https://modelscope.cn/models/Comfy-Org/BiRefNet-v2)\n\n**background_removal**\n\n- [birefnet_v2_dis5k_bf16.safetensors](https://huggingface.co/Comfy-Org/BiRefNet-v2/resolve/main/background_removal/birefnet_v2_dis5k_bf16.safetensors) (596 MB)\n\n## Model Storage Location\n\n```\n📂 ComfyUI/\n├── 📂 models/\n│   └── 📂 background_removal/\n│       └── birefnet_v2_dis5k_bf16.safetensors\n```\n\n## Report Issue\n\nNote: Please update ComfyUI first ([guide](https://docs.comfy.org/installation/update_comfyui)) and prepare required models. Desktop/Cloud updates follow stable releases, so some nightly-supported models may not be available yet.\n\n- Cannot run / runtime errors: [ComfyUI/issues](https://github.com/comfyanonymous/ComfyUI/issues)\n- UI / frontend issues: [ComfyUI_frontend/issues](https://github.com/Comfy-Org/ComfyUI_frontend/issues)\n- Workflow issues: [workflow_templates/issues](https://github.com/Comfy-Org/workflow_templates/issues)" | "### What It Does\n\nRemove the background from an image with BiRefNet v2. The workflow produces a transparent cutout and a separate mask.\n\n### How to Use\n\n1. Load your photo in **Reference Image**.\n2. Start with the saved settings in **Remove Background (BiRefNet v2)**. Adjust **expand** to grow or shrink the mask. Use **feather** and **feather amount** to soften the edge.\n3. Click **Run** and inspect **Mask Preview**. **Save Image** writes the cutout under `ComfyUI/output/` with the `utility_birefnet_v2_remove_background` prefix.\n\n### Setup and Reference\n\nBiRefNet v2 returns an RGBA cutout plus the raw matte, and keeps thin structure — hair strands, wires, mesh — in the matte.\n\n**bg_removal_name** picks the checkpoint. **expand** grows (positive) or shrinks (negative) the mask edge; `0` keeps the matte exactly as the model produced it.\n\n\| Checkpoint \| Use it for \|\n\| --- \| --- \|\n\| `birefnet_v2_dis5k_bf16` (default, 596 MB) \| General cutouts with fine detail \|\n\| `birefnet_v2_lite_dis5k_bf16` (67.6 MB) \| Same task, about 2x faster, slightly less precise \|\n\| `birefnet_v2_hrsod_bf16` (596 MB) \| Large photos — raise **resolution** inside the subgraph to 2048+ \|\n\| `birefnet_v2_cod_bf16` (596 MB) \| Subjects that blend into their surroundings \|\n\nThese are the paper's benchmark checkpoints; the author still points to BiRefNet v1 for matting. Replace the sample photo in **Reference Image**.\n\n## Model Links\n\n- [Hugging Face: Comfy-Org/BiRefNet-v2](https://huggingface.co/Comfy-Org/BiRefNet-v2)\n\n### Alternative Repos\n\n- [ModelScope: Comfy-Org/BiRefNet-v2](https://modelscope.cn/models/Comfy-Org/BiRefNet-v2)\n\n**background_removal**\n\n- [birefnet_v2_dis5k_bf16.safetensors](https://huggingface.co/Comfy-Org/BiRefNet-v2/resolve/main/background_removal/birefnet_v2_dis5k_bf16.safetensors) (596 MB)\n\n## Model Storage Location\n\n```\n📂 ComfyUI/\n├── 📂 models/\n│   └── 📂 background_removal/\n│       └── birefnet_v2_dis5k_bf16.safetensors\n```\n\n## Report Issue\n\nNote: Please update ComfyUI first ([guide](https://docs.comfy.org/installation/update_comfyui)) and prepare required models. Desktop/Cloud updates follow stable releases, so some nightly-supported models may not be available yet.\n\n- Cannot run / runtime errors: [ComfyUI/issues](https://github.com/comfyanonymous/ComfyUI/issues)\n- UI / frontend issues: [ComfyUI_frontend/issues](https://github.com/Comfy-Org/ComfyUI_frontend/issues)\n- Workflow issues: [workflow_templates/issues](https://github.com/Comfy-Org/workflow_templates/issues)" | Allowed |
| /nodes/3/widgets_values_named/text | Note 21 | "## Remove Background: BiRefNet v2\n\nBiRefNet v2 returns an RGBA cutout plus the raw matte, and keeps thin structure — hair strands, wires, mesh — in the matte.\n\n**bg_removal_name** picks the checkpoint. **expand** grows (positive) or shrinks (negative) the mask edge; `0` keeps the matte exactly as the model produced it.\n\n\| Checkpoint \| Use it for \|\n\| --- \| --- \|\n\| `birefnet_v2_dis5k_bf16` (default, 596 MB) \| General cutouts with fine detail \|\n\| `birefnet_v2_lite_dis5k_bf16` (67.6 MB) \| Same task, about 2x faster, slightly less precise \|\n\| `birefnet_v2_hrsod_bf16` (596 MB) \| Large photos — raise **resolution** inside the subgraph to 2048+ \|\n\| `birefnet_v2_cod_bf16` (596 MB) \| Subjects that blend into their surroundings \|\n\nThese are the paper's benchmark checkpoints; the author still points to BiRefNet v1 for matting. Replace the sample photo in **Load Image**.\n\n## Model Links\n\n- [Hugging Face: Comfy-Org/BiRefNet-v2](https://huggingface.co/Comfy-Org/BiRefNet-v2)\n\n### Alternative Repos\n\n- [ModelScope: Comfy-Org/BiRefNet-v2](https://modelscope.cn/models/Comfy-Org/BiRefNet-v2)\n\n**background_removal**\n\n- [birefnet_v2_dis5k_bf16.safetensors](https://huggingface.co/Comfy-Org/BiRefNet-v2/resolve/main/background_removal/birefnet_v2_dis5k_bf16.safetensors) (596 MB)\n\n## Model Storage Location\n\n```\n📂 ComfyUI/\n├── 📂 models/\n│   └── 📂 background_removal/\n│       └── birefnet_v2_dis5k_bf16.safetensors\n```\n\n## Report Issue\n\nNote: Please update ComfyUI first ([guide](https://docs.comfy.org/installation/update_comfyui)) and prepare required models. Desktop/Cloud updates follow stable releases, so some nightly-supported models may not be available yet.\n\n- Cannot run / runtime errors: [ComfyUI/issues](https://github.com/comfyanonymous/ComfyUI/issues)\n- UI / frontend issues: [ComfyUI_frontend/issues](https://github.com/Comfy-Org/ComfyUI_frontend/issues)\n- Workflow issues: [workflow_templates/issues](https://github.com/Comfy-Org/workflow_templates/issues)" | "### What It Does\n\nRemove the background from an image with BiRefNet v2. The workflow produces a transparent cutout and a separate mask.\n\n### How to Use\n\n1. Load your photo in **Reference Image**.\n2. Start with the saved settings in **Remove Background (BiRefNet v2)**. Adjust **expand** to grow or shrink the mask. Use **feather** and **feather amount** to soften the edge.\n3. Click **Run** and inspect **Mask Preview**. **Save Image** writes the cutout under `ComfyUI/output/` with the `utility_birefnet_v2_remove_background` prefix.\n\n### Setup and Reference\n\nBiRefNet v2 returns an RGBA cutout plus the raw matte, and keeps thin structure — hair strands, wires, mesh — in the matte.\n\n**bg_removal_name** picks the checkpoint. **expand** grows (positive) or shrinks (negative) the mask edge; `0` keeps the matte exactly as the model produced it.\n\n\| Checkpoint \| Use it for \|\n\| --- \| --- \|\n\| `birefnet_v2_dis5k_bf16` (default, 596 MB) \| General cutouts with fine detail \|\n\| `birefnet_v2_lite_dis5k_bf16` (67.6 MB) \| Same task, about 2x faster, slightly less precise \|\n\| `birefnet_v2_hrsod_bf16` (596 MB) \| Large photos — raise **resolution** inside the subgraph to 2048+ \|\n\| `birefnet_v2_cod_bf16` (596 MB) \| Subjects that blend into their surroundings \|\n\nThese are the paper's benchmark checkpoints; the author still points to BiRefNet v1 for matting. Replace the sample photo in **Reference Image**.\n\n## Model Links\n\n- [Hugging Face: Comfy-Org/BiRefNet-v2](https://huggingface.co/Comfy-Org/BiRefNet-v2)\n\n### Alternative Repos\n\n- [ModelScope: Comfy-Org/BiRefNet-v2](https://modelscope.cn/models/Comfy-Org/BiRefNet-v2)\n\n**background_removal**\n\n- [birefnet_v2_dis5k_bf16.safetensors](https://huggingface.co/Comfy-Org/BiRefNet-v2/resolve/main/background_removal/birefnet_v2_dis5k_bf16.safetensors) (596 MB)\n\n## Model Storage Location\n\n```\n📂 ComfyUI/\n├── 📂 models/\n│   └── 📂 background_removal/\n│       └── birefnet_v2_dis5k_bf16.safetensors\n```\n\n## Report Issue\n\nNote: Please update ComfyUI first ([guide](https://docs.comfy.org/installation/update_comfyui)) and prepare required models. Desktop/Cloud updates follow stable releases, so some nightly-supported models may not be available yet.\n\n- Cannot run / runtime errors: [ComfyUI/issues](https://github.com/comfyanonymous/ComfyUI/issues)\n- UI / frontend issues: [ComfyUI_frontend/issues](https://github.com/Comfy-Org/ComfyUI_frontend/issues)\n- Workflow issues: [workflow_templates/issues](https://github.com/Comfy-Org/workflow_templates/issues)" | Allowed |

## Background Removal (SAM3).json

Result: **PASS** — 1 changed fields; 0 unauthorized changes.

Original: `Working copy before standardization`

Layout allowance: none; all positions, sizes, and group bounds are protected.

Instructional note text allowance: disabled.

Instructional note addition allowance: none.

Original SHA-256: `7adae926f871fc32379bc00559109ee10d654e822f62cbe7eecff1cda4038f05`

Modified SHA-256: `88df9991856a8b7a45aa4212856f1be0e4858deca8f18b987a7b0fefc11f55ad`

| JSON Pointer | Object | Before | After | Result |
| --- | --- | --- | --- | --- |
| /nodes/2/title | Node 322 (05456c0c-65e7-4f52-b12f-5175972df56a) | (absent; ComfyUI default) | "Background Removal (SAM3)" | Allowed |
