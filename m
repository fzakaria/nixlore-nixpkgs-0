From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.librosa: 0.11.0 -> 1.0.0
Date: Thu, 13 Aug 2026 10:08:27 +0000
Message-ID: <551547.c5278916846@nixpkgs.nixlore.dev>
In-Reply-To: <551547@nixpkgs.nixlore.dev>
References: <551547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551547#issuecomment-5278916846
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551547`
Commit: `74fed2a2c9222ba04a563de08819ad0d1334bd6e`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.daft
- python313Packages.torchrl
- python314Packages.daft

  :white_check_mark: 76 packages built:

- aider-chat-full
- aider-chat-with-help
- beets
- calibre
- comfyui
- convertx
- exo
- frigate
- music-assistant
- open-webui
- paperless-ngx
- pianotrans
- piper-tts
- pitivi
- python313Packages.beat-this
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.clu
- python313Packages.dm-sonnet
- python313Packages.encodec
- python313Packages.executorch
- python313Packages.kserve
- python313Packages.langchain-huggingface
- python313Packages.librosa
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.mlcroissant
- python313Packages.nnaudio
- python313Packages.piano-transcription-inference
- python313Packages.pyannote-audio
- python313Packages.sentence-transformers
- python313Packages.silero-vad
- python313Packages.speechbrain
- python313Packages.tensorflow-datasets
- python313Packages.tinygrad
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.torchlibrosa
- python313Packages.txtai
- python313Packages.vllm
- python313Packages.whisperx
- python314Packages.beat-this
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.encodec
- python314Packages.langchain-huggingface
- python314Packages.librosa
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.nnaudio
- python314Packages.piano-transcription-inference
- python314Packages.pyannote-audio
- python314Packages.sentence-transformers
- python314Packages.silero-vad
- python314Packages.speechbrain
- python314Packages.tinygrad
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.torchlibrosa
- python314Packages.txtai
- python314Packages.whisperx
- redlist
- supergee
- unbook
- vectorcode
- vimPlugins.vectorcode-nvim
- vllm
- whisper-ctranslate2
- whisperx
- wyoming-piper

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- music-assistant
- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 68 packages built:

- aider-chat-full
- aider-chat-with-help
- beets
- calibre
- comfyui
- convertx
- exo
- frigate
- open-webui
- paperless-ngx
- pianotrans
- piper-tts
- pitivi
- python313Packages.beat-this
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.daft
- python313Packages.encodec
- python313Packages.langchain-huggingface
- python313Packages.librosa
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.mlcroissant
- python313Packages.nnaudio
- python313Packages.piano-transcription-inference
- python313Packages.pyannote-audio
- python313Packages.sentence-transformers
- python313Packages.silero-vad
- python313Packages.speechbrain
- python313Packages.tinygrad
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.torchlibrosa
- python313Packages.txtai
- python313Packages.whisperx
- python314Packages.beat-this
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.daft
- python314Packages.encodec
- python314Packages.langchain-huggingface
- python314Packages.librosa
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.nnaudio
- python314Packages.piano-transcription-inference
- python314Packages.pyannote-audio
- python314Packages.sentence-transformers
- python314Packages.silero-vad
- python314Packages.speechbrain
- python314Packages.tinygrad
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.torchlibrosa
- python314Packages.txtai
- python314Packages.whisperx
- redlist
- supergee
- unbook
- whisper-ctranslate2
- whisperx
- wyoming-piper

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  :white_check_mark: 55 packages built:

- aider-chat-full
- aider-chat-with-help
- beets
- exo
- open-webui
- paperless-ngx
- pianotrans
- python313Packages.beat-this
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.encodec
- python313Packages.langchain-huggingface
- python313Packages.librosa
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.mlcroissant
- python313Packages.piano-transcription-inference
- python313Packages.pyannote-audio
- python313Packages.sentence-transformers
- python313Packages.silero-vad
- python313Packages.speechbrain
- python313Packages.tinygrad
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.torchlibrosa
- python313Packages.whisperx
- python314Packages.beat-this
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.encodec
- python314Packages.langchain-huggingface
- python314Packages.librosa
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.piano-transcription-inference
- python314Packages.pyannote-audio
- python314Packages.sentence-transformers
- python314Packages.silero-vad
- python314Packages.speechbrain
- python314Packages.tinygrad
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.torchlibrosa
- python314Packages.whisperx
- redlist
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisperx

---

Error logs: `x86_64-linux`

python313Packages.daft
<pre>  ]
  Total non-selected idle workers: 2
  Total non-selected idle workers USS bytes: 0.08GB
  To see more information about memory usage on this node, use `ray logs raylet.out -ip 127.0.0.1`
  Top 10 memory users: PID	MEM(GB)	COMMAND
  23847	1.96	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -m pytest --ignore-glob=t...
  23850	0.65	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -u -c import sys;exec(eva...
  23871	0.65	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -u -c import sys;exec(eva...
  24082	0.62	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -u -c import sys;exec(eva...
  23985	0.62	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -u -c import sys;exec(eva...
  24122	0.62	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -u -c import sys;exec(eva...
  23970	0.61	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -u -c import sys;exec(eva...
  23998	0.60	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -u -c import sys;exec(eva...
  24048	0.60	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -u -c import sys;exec(eva...
  24069	0.60	/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13 -u -c import sys;exec(eva...
  Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-observability/user-guides/debug-apps/debug-memory.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero. Since 2.56, Ray updated the oom killing policy to enabling killing multiple workers and selecting workers based on the time since the task start executing. To revert to the legacy policy of determining worker to oom kill based on owner group size or only selecting a single worker to kill at a time, set the environment variable `RAY_worker_killing_policy_by_group` to true before starting Ray. If the idle workers have a non-trivial memory footprint at the time of OOM (check OOM log for non-selected idle workers), consider setting the environment variable `RAY_idle_worker_killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.

assert 1 == 0
 +  where 1 = CompletedProcess(args=[&#x27;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13&#x27;, &#x27;-c&#x27;, &#x27;\nimport r..._killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.\n&#x27;).returncode
=== 2 failed, 58832 passed, 2620 skipped, 8522 warnings in 125.25s (0:02:05) ===</pre>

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
= 1 failed, 22862 passed, 3316 skipped, 2560 deselected, 7 xfailed, 43119 warnings in 3288.60s (0:54:48) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.daft
<pre>  ]
  Total non-selected idle workers: 2
  Total non-selected idle workers USS bytes: 0.09GB
  To see more information about memory usage on this node, use `ray logs raylet.out -ip 127.0.0.1`
  Top 10 memory users: PID	MEM(GB)	COMMAND
  23847	2.01	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -m pytest --ignore-glob=te...
  23850	0.78	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23931	0.71	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23901	0.67	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23956	0.66	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23946	0.66	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  24094	0.66	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23856	0.65	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  24142	0.65	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  23853	0.65	/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 -u -c import sys;exec(eval...
  Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-observability/user-guides/debug-apps/debug-memory.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero. Since 2.56, Ray updated the oom killing policy to enabling killing multiple workers and selecting workers based on the time since the task start executing. To revert to the legacy policy of determining worker to oom kill based on owner group size or only selecting a single worker to kill at a time, set the environment variable `RAY_worker_killing_policy_by_group` to true before starting Ray. If the idle workers have a non-trivial memory footprint at the time of OOM (check OOM log for non-selected idle workers), consider setting the environment variable `RAY_idle_worker_killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.

assert 1 == 0
 +  where 1 = CompletedProcess(args=[&#x27;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14&#x27;, &#x27;-c&#x27;, &#x27;\nimport ra..._killing_memory_threshold_bytes` to a lower value to consider idle workers with lower memory footprint for killing.\n&#x27;).returncode
=== 1 failed, 58833 passed, 2620 skipped, 8522 warnings in 138.88s (0:02:18) ===</pre>

---

Error logs: `aarch64-linux`

music-assistant
<pre>  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    beat_this_model.model = torch.ao.quantization.quantize_dynamic(  # type: ignore[no-untyped-call]

tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid
  /nix/store/c15xhd1avq66j3r5pzq80s4b84j0cy0g-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/ao/quantization/quantize.py:570: DeprecationWarning: torch.ao.quantization is deprecated and will be removed in 2.10.
  For migrations of users:
  1. Eager mode quantization (torch.ao.quantization.quantize, torch.ao.quantization.quantize_dynamic), please migrate to use torchao eager mode quantize_ API instead
  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    convert(model, mapping, inplace=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
47 snapshots passed.
=========================== short test summary info ============================
ERROR tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid - RuntimeError: failed to initialize QNNPACK
= 3216 passed, 7 skipped, 6 deselected, 3 warnings, 1 error in 228.49s (0:03:48) =</pre>

python313Packages.vllm
<pre>copying vllm/model_executor/models/nvlm_d.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/glm4_moe_mtp.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/extract_hidden_states.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/moss_audio.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/laguna.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/conformer_encoder.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/hunyuan_vision.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/keye.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/nano_nemotron_vl.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/deepseek_vl2.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/ovis2_5.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/bert_with_rope.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/step3p5_mtp.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/glmasr.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/medusa.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/param2moe.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/glm4_moe.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/llava_next_video.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/qwen2_vl.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models
copying vllm/model_executor/models/audioflamingo3.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/model_executor/models</pre>

vllm
<pre>copying vllm/entrypoints/openai/responses/api_router.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/responses
copying vllm/entrypoints/openai/responses/protocol.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/responses
copying vllm/entrypoints/openai/responses/harmony.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/responses
creating build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/models
copying vllm/entrypoints/openai/models/protocol.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/models
copying vllm/entrypoints/openai/models/serving.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/models
copying vllm/entrypoints/openai/models/api_router.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/models
copying vllm/entrypoints/openai/models/__init__.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/models
creating build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/chat_completion
copying vllm/entrypoints/openai/chat_completion/api_router.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/chat_completion
copying vllm/entrypoints/openai/chat_completion/serving.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/chat_completion
copying vllm/entrypoints/openai/chat_completion/__init__.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/chat_completion
copying vllm/entrypoints/openai/chat_completion/protocol.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/chat_completion
copying vllm/entrypoints/openai/chat_completion/batch_serving.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/chat_completion
creating build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/completion
copying vllm/entrypoints/openai/completion/__init__.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/completion
copying vllm/entrypoints/openai/completion/api_router.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/completion
copying vllm/entrypoints/openai/completion/serving.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/completion
copying vllm/entrypoints/openai/completion/protocol.py -&gt; build/lib.linux-aarch64-cpython-313/vllm/entrypoints/openai/completion
creating build/lib.li</pre>
