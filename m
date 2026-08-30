From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.accelerate: replace `cudatookit`, enable structuredAttrs
Date: Sun, 30 Aug 2026 09:37:30 +0000
Message-ID: <540127.c5467926740@nixpkgs.nixlore.dev>
In-Reply-To: <540127@nixpkgs.nixlore.dev>
References: <540127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540127#issuecomment-5467926740
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540127`
Commit: `f6c38a25a1f703bf371c2fe204e6e0c518bbbcbb`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 1 package failed to build:

- python313Packages.torchrl

  :white_check_mark: 84 packages built:

- aider-chat-full
- aider-chat-with-help
- docling
- docling-serve
- heretic
- libretranslate
- obliteratus
- open-webui
- paperless-ngx
- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.compressed-tensors
- python313Packages.daft
- python313Packages.deepspeed
- python313Packages.docling
- python313Packages.docling-ibm-models
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.heretic-llm
- python313Packages.k-diffusion
- python313Packages.kserve
- python313Packages.langchain-huggingface
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-docling
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.manifest-ml
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.sentence-transformers
- python313Packages.smolagents
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.txtai
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python313Packages.vllm
- python314Packages.accelerate
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.compressed-tensors
- python314Packages.daft
- python314Packages.deepspeed
- python314Packages.docling
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.heretic-llm
- python314Packages.k-diffusion
- python314Packages.langchain-huggingface
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-docling
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.manifest-ml
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.sentence-transformers
- python314Packages.smolagents
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.trl
- python314Packages.txtai
- python314Packages.unstructured-inference
- ramalama
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- vllm

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :white_check_mark: 74 packages built:

- aider-chat-full
- aider-chat-with-help
- docling
- docling-serve
- heretic
- libretranslate
- obliteratus
- open-webui
- paperless-ngx
- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.compressed-tensors
- python313Packages.daft
- python313Packages.deepspeed
- python313Packages.docling
- python313Packages.docling-ibm-models
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.heretic-llm
- python313Packages.k-diffusion
- python313Packages.langchain-huggingface
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-docling
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.manifest-ml
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.sentence-transformers
- python313Packages.smolagents
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.txtai
- python314Packages.accelerate
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.compressed-tensors
- python314Packages.daft
- python314Packages.deepspeed
- python314Packages.docling
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.heretic-llm
- python314Packages.k-diffusion
- python314Packages.langchain-huggingface
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-docling
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.manifest-ml
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.sentence-transformers
- python314Packages.smolagents
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.trl
- python314Packages.txtai
- ramalama

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 4 packages failed to build:

- python313Packages.daft
- python313Packages.smolagents
- python314Packages.daft
- python314Packages.smolagents

  :white_check_mark: 70 packages built:

- aider-chat-full
- aider-chat-with-help
- docling
- heretic
- libretranslate
- obliteratus
- open-webui
- paperless-ngx
- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.compressed-tensors
- python313Packages.deepspeed
- python313Packages.docling
- python313Packages.docling-ibm-models
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.heretic-llm
- python313Packages.k-diffusion
- python313Packages.langchain-huggingface
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-docling
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.manifest-ml
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.sentence-transformers
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.unstructured-inference
- python314Packages.accelerate
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.compressed-tensors
- python314Packages.deepspeed
- python314Packages.docling
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.heretic-llm
- python314Packages.k-diffusion
- python314Packages.langchain-huggingface
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-docling
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.manifest-ml
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.sentence-transformers
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.trl
- python314Packages.unstructured-inference
- ramalama
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim

---

python313Packages.torchrl
<pre>SKIPPED [2] test/transforms/test_encoder_transforms.py:1333: VC1 should run on cuda
SKIPPED [1] test/transforms/test_env_transforms.py:102: no dm_control detected
SKIPPED [1] test/transforms/test_env_transforms.py:967: no dm_control detected
SKIPPED [1] test/transforms/test_normalization.py:343: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/transforms/test_normalization.py:617: CUDA not available
SKIPPED [1] test/transforms/test_normalization.py:617: MPS not available
SKIPPED [1] test/transforms/test_normalization.py:678: CUDA not available
SKIPPED [1] test/transforms/test_normalization.py:678: MPS not available
SKIPPED [1] test/transforms/test_normalization.py:913: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/transforms/test_timer_video.py:151: matplotlib not installed
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_specs_and_rollout - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_sparse_coordinate_reward - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_construction_time_positions - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_reset_position_overrides - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_macro_helper_api - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_menagerie_ur5e_when_available - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_urscript_macro_smoke - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
FAILED test/test_collectors.py::TestPolicyVersion::test_multi_collector_bumps_on_update[shared_mem-multi_async] - AssertionError: Worker version drifted past 1 without an update: tensor([0,...
= 1 failed, 22845 passed, 3333 skipped, 2560 deselected, 7 xfailed, 43119 warnings in 2993.32s (0:49:53) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
