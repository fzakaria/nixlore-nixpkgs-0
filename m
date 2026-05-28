From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.einops: 0.8.1 -> 0.8.2
Date: Thu, 28 May 2026 18:31:12 +0000
Message-ID: <525257.c4567088764@nixpkgs.nixlore.dev>
In-Reply-To: <525257@nixpkgs.nixlore.dev>
References: <525257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525257#issuecomment-4567088764
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525257`
Commit: `be9c2b24ff759f4c8ae8c1b0acf3d13ab8ec7ca2`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 73 packages built:

- minari (python313Packages.minari)
- open-webui
- pocket-tts (python313Packages.pocket-tts)
- python313Packages.ale-py
- python313Packages.amd-aiter
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.augmax
- python313Packages.bambi
- python313Packages.brax
- python313Packages.clu
- python313Packages.compressai
- python313Packages.corner
- python313Packages.dm-sonnet
- python313Packages.einops
- python313Packages.emmiai-noether
- python313Packages.encodec
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.hyper-connections
- python313Packages.k-diffusion
- python313Packages.lerobot
- python313Packages.llm-sentence-transformers
- python313Packages.local-attention
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.pettingzoo
- python313Packages.pyannote-audio
- python313Packages.pymc
- python313Packages.rotary-embedding-torch
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tensorflow-datasets
- python313Packages.tianshou
- python313Packages.torch-einops-utils
- python313Packages.torchio
- python313Packages.torchtitan
- python313Packages.unsloth
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- whisperx (python313Packages.whisperx)
- python313Packages.x-transformers
- python313Packages.xarray-einstats
- python313Packages.xformers
- python314Packages.amd-aiter
- python314Packages.arviz
- python314Packages.arviz-plots
- python314Packages.augmax
- python314Packages.compressai
- python314Packages.corner
- python314Packages.einops
- python314Packages.emmiai-noether
- python314Packages.encodec
- python314Packages.hyper-connections
- python314Packages.k-diffusion
- python314Packages.llm-sentence-transformers
- python314Packages.local-attention
- python314Packages.pocket-tts
- python314Packages.pyannote-audio
- python314Packages.rotary-embedding-torch
- python314Packages.torch-einops-utils
- python314Packages.torchio
- python314Packages.torchtitan
- python314Packages.whisperx
- python314Packages.x-transformers
- python314Packages.xarray-einstats
- python314Packages.xformers
- tts
- whisper-ctranslate2

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 62 packages built:

- minari (python313Packages.minari)
- open-webui
- pocket-tts (python313Packages.pocket-tts)
- python313Packages.ale-py
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.augmax
- python313Packages.bambi
- python313Packages.brax
- python313Packages.compressai
- python313Packages.corner
- python313Packages.einops
- python313Packages.emmiai-noether
- python313Packages.encodec
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.hyper-connections
- python313Packages.lerobot
- python313Packages.llm-sentence-transformers
- python313Packages.local-attention
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.pettingzoo
- python313Packages.pyannote-audio
- python313Packages.pymc
- python313Packages.rotary-embedding-torch
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tianshou
- python313Packages.torch-einops-utils
- python313Packages.torchtitan
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- whisperx (python313Packages.whisperx)
- python313Packages.x-transformers
- python313Packages.xarray-einstats
- python313Packages.xformers
- python314Packages.arviz
- python314Packages.arviz-plots
- python314Packages.augmax
- python314Packages.compressai
- python314Packages.corner
- python314Packages.einops
- python314Packages.emmiai-noether
- python314Packages.encodec
- python314Packages.hyper-connections
- python314Packages.llm-sentence-transformers
- python314Packages.local-attention
- python314Packages.pocket-tts
- python314Packages.pyannote-audio
- python314Packages.rotary-embedding-torch
- python314Packages.torch-einops-utils
- python314Packages.torchtitan
- python314Packages.whisperx
- python314Packages.x-transformers
- python314Packages.xarray-einstats
- python314Packages.xformers
- whisper-ctranslate2

---
### `x86_64-darwin`

  :white_check_mark: 18 packages built:

- pocket-tts (python313Packages.pocket-tts)
- python313Packages.einops
- python313Packages.emmiai-noether
- python313Packages.encodec
- python313Packages.hyper-connections
- python313Packages.local-attention
- python313Packages.rotary-embedding-torch
- python313Packages.torch-einops-utils
- python313Packages.x-transformers
- python314Packages.einops
- python314Packages.emmiai-noether
- python314Packages.encodec
- python314Packages.hyper-connections
- python314Packages.local-attention
- python314Packages.pocket-tts
- python314Packages.rotary-embedding-torch
- python314Packages.torch-einops-utils
- python314Packages.x-transformers

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.torchtitan
- python314Packages.torchtitan

  :white_check_mark: 38 packages built:

- pocket-tts (python313Packages.pocket-tts)
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.augmax
- python313Packages.compressai
- python313Packages.corner
- python313Packages.einops
- python313Packages.emmiai-noether
- python313Packages.encodec
- python313Packages.hyper-connections
- python313Packages.k-diffusion
- python313Packages.local-attention
- python313Packages.pyannote-audio
- python313Packages.rotary-embedding-torch
- python313Packages.torch-einops-utils
- whisperx (python313Packages.whisperx)
- python313Packages.x-transformers
- python313Packages.xarray-einstats
- python314Packages.arviz
- python314Packages.arviz-plots
- python314Packages.augmax
- python314Packages.compressai
- python314Packages.corner
- python314Packages.einops
- python314Packages.emmiai-noether
- python314Packages.encodec
- python314Packages.hyper-connections
- python314Packages.k-diffusion
- python314Packages.local-attention
- python314Packages.pocket-tts
- python314Packages.pyannote-audio
- python314Packages.rotary-embedding-torch
- python314Packages.torch-einops-utils
- python314Packages.whisperx
- python314Packages.x-transformers
- python314Packages.xarray-einstats
- tts
- whisper-ctranslate2

---

python313Packages.torchtitan
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/03w280cqv3l5papi3smxf768abxs7r0q-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/__init__.py&quot;, line 10, in &lt;module&gt;
    import torchtitan.components.quantization  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/03w280cqv3l5papi3smxf768abxs7r0q-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/components/quantization/__init__.py&quot;, line 61, in &lt;module&gt;
    import torchtitan.components.quantization.float8  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/03w280cqv3l5papi3smxf768abxs7r0q-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/components/quantization/float8.py&quot;, line 18, in &lt;module&gt;
    from torchtitan.models.moe.utils import set_token_group_alignment_size_m
  File &quot;/nix/store/03w280cqv3l5papi3smxf768abxs7r0q-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/__init__.py&quot;, line 7, in &lt;module&gt;
    from .moe import build_moe, FeedForward, MoE, MoEArgs
  File &quot;/nix/store/03w280cqv3l5papi3smxf768abxs7r0q-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/moe.py&quot;, line 18, in &lt;module&gt;
    from .utils import indices_padding_wrapper
  File &quot;/nix/store/03w280cqv3l5papi3smxf768abxs7r0q-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/utils.py&quot;, line 13, in &lt;module&gt;
    from .kernels import generate_permute_indices
  File &quot;/nix/store/03w280cqv3l5papi3smxf768abxs7r0q-python3.13-torchtitan-0.2.2/lib/python3.13/site-packages/torchtitan/models/moe/kernels.py&quot;, line 8, in &lt;module&gt;
    import triton
ModuleNotFoundError: No module named &#x27;triton&#x27;</pre>

python314Packages.torchtitan
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/yx7agg98sr5b3ljgf52xwc770i8jshgz-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/__init__.py&quot;, line 10, in &lt;module&gt;
    import torchtitan.components.quantization  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/yx7agg98sr5b3ljgf52xwc770i8jshgz-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/components/quantization/__init__.py&quot;, line 61, in &lt;module&gt;
    import torchtitan.components.quantization.float8  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/yx7agg98sr5b3ljgf52xwc770i8jshgz-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/components/quantization/float8.py&quot;, line 18, in &lt;module&gt;
    from torchtitan.models.moe.utils import set_token_group_alignment_size_m
  File &quot;/nix/store/yx7agg98sr5b3ljgf52xwc770i8jshgz-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/__init__.py&quot;, line 7, in &lt;module&gt;
    from .moe import build_moe, FeedForward, MoE, MoEArgs
  File &quot;/nix/store/yx7agg98sr5b3ljgf52xwc770i8jshgz-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/moe.py&quot;, line 18, in &lt;module&gt;
    from .utils import indices_padding_wrapper
  File &quot;/nix/store/yx7agg98sr5b3ljgf52xwc770i8jshgz-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/utils.py&quot;, line 13, in &lt;module&gt;
    from .kernels import generate_permute_indices
  File &quot;/nix/store/yx7agg98sr5b3ljgf52xwc770i8jshgz-python3.14-torchtitan-0.2.2/lib/python3.14/site-packages/torchtitan/models/moe/kernels.py&quot;, line 8, in &lt;module&gt;
    import triton
ModuleNotFoundError: No module named &#x27;triton&#x27;</pre>
