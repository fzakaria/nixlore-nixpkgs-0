From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accelerate: speed up tests by using pytest-xdist
Date: Sat, 22 Aug 2026 12:57:06 +0000
Message-ID: <554580.c5380531418@nixpkgs.nixlore.dev>
In-Reply-To: <554580@nixpkgs.nixlore.dev>
References: <554580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554580#issuecomment-5380531418
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554580`
Commit: `15064da12cecbc7f0afe85cb90bf1453580839d9`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 39 packages failed to build:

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
- python313Packages.torchrl
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.txtai
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python313Packages.vllm
- vllm

  :white_check_mark: 46 packages built:

- aider-chat-full
- aider-chat-with-help
- docling
- docling-serve
- heretic
- libretranslate
- obliteratus
- open-webui
- paperless-ngx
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

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 43 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- docling
- docling-serve
- heretic
- libretranslate
- obliteratus
- open-webui
- paperless-ngx
- python313Packages.deepspeed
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

  :white_check_mark: 31 packages built:

- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.compressed-tensors
- python313Packages.daft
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

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 6 packages failed to build:

- python313Packages.daft
- python313Packages.deepspeed
- python313Packages.smolagents
- python314Packages.daft
- python314Packages.deepspeed
- python314Packages.smolagents

  :white_check_mark: 68 packages built:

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

python313Packages.accelerate
<pre>tests/test_state_checkpointing.py: 24 warnings
  /nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=742) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_modeling_utils.py: 14 warnings
  /nix/store/xnlm0z4kx8v23jr0wgxj723f3jxskszd-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/jit/_script.py:365: DeprecationWarning: `torch.jit.script_method` is deprecated. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

tests/test_state_checkpointing.py: 24 warnings
  /nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=777) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_state_checkpointing.py: 24 warnings
  /nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=781) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cli.py::ToFSDP2Tester::test_fsdp2_overwrite - ValueError: Config file is empty
========== 1 failed, 225 passed, 243 skipped, 218 warnings in 19.39s ===========</pre>

---

python313Packages.deepspeed
<pre>ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
= 9 failed, 1060 passed, 1627 skipped, 2 xfailed, 564 warnings, 36 errors in 1082.04s (0:18:02) =</pre>

python314Packages.accelerate
<pre>
tests/test_modeling_utils.py::ModelingUtilsTester::test_infer_auto_device_map_with_buffer_check
tests/test_modeling_utils.py::ModelingUtilsTester::test_infer_auto_device_map_with_fallback_allocation_and_buffers
tests/test_modeling_utils.py::ModelingUtilsTester::test_check_device_map_invalid_keys
tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/lmzskyyh2f8v3ip8hihj36lmhbs3r36i-python3.14-mpmath-1.4.1/lib/python3.14/site-packages/mpmath/math2.py:4: DeprecationWarning: the math2 module is deprecated, use libfp instead
    warnings.warn(&quot;the math2 module is deprecated, use libfp instead&quot;,

tests/test_modeling_utils.py: 14 warnings
  /nix/store/c15xhd1avq66j3r5pzq80s4b84j0cy0g-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/jit/_script.py:359: DeprecationWarning: `torch.jit.script_method` is not supported in Python 3.14+ and may break. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/c15xhd1avq66j3r5pzq80s4b84j0cy0g-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/nested/__init__.py:256: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /build/pytorch/aten/src/ATen/NestedTensorImpl.cpp:178.)
    return _nested.nested_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cli.py::ToFSDP2Tester::test_fsdp2_overwrite - ValueError: Config file is empty
=========== 1 failed, 202 passed, 241 skipped, 24 warnings in 22.24s ===========</pre>

---

python313Packages.deepspeed
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
unpacking source archive /nix/store/wg3156pnh8gwak7m55skgxk5yv6aczni-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/version.txt&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
