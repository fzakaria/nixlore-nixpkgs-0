From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ml-dtypes: include upstream patch for numpy 2.4.3
Date: Sat, 04 Apr 2026 23:49:43 +0000
Message-ID: <505893.c4187940374@nixpkgs.nixlore.dev>
In-Reply-To: <505893@nixpkgs.nixlore.dev>
References: <505893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505893#issuecomment-4187940374
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505893`
Commit: `973d6242fb7ebec71c0d948436be00f85bdf63cc`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python314Packages.mmcv
- python314Packages.mmcv.dist

  :white_check_mark: 483 packages built:

- adoptopenjdk-icedtea-web
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aitrack
- alpaca
- babeldoc
- babeldoc.dist
- calibre
- calibre-no-speech
- colmap
- colmapWithCuda
- convertx
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- crow-translate
- deface
- deface.dist
- envision
- exo
- exo.dist
- firefox-beta-unwrapped
- firefox-beta-unwrapped.debug
- firefox-beta-unwrapped.symbols
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.debug
- firefox-devedition-unwrapped.symbols
- firefox-unwrapped
- firefox-unwrapped.debug
- firefox-unwrapped.symbols
- firefoxpwa-unwrapped
- fotema
- frigate
- gpt2tc
- hieroglyphic
- hns
- hns.dist
- hyprwhspr-rs
- ieda
- immich-machine-learning
- immich-machine-learning.dist
- kikoplay
- lacus
- lacus.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- librewolf-unwrapped
- librewolf-unwrapped.debug
- livecaptions
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika-cli
- magika.dist (python313Packages.magika.dist)
- markitdown-mcp
- markitdown-mcp.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- monado
- newelle
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.debug
- onnxruntime.dev
- onnxruntime.dist
- open-webui
- open-webui.dist
- openseeface
- opentrack
- owocr
- owocr.dist
- photoprism
- piper-phonemize
- piper-tts
- piper-tts.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.amd-quark
- python313Packages.amd-quark.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.dm-haiku
- python313Packages.dm-haiku.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gpt-2-simple
- python313Packages.gpt-2-simple.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.helium
- python313Packages.helium.dist
- python313Packages.imgcat
- python313Packages.imgcat.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.jax
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.minisbd
- python313Packages.minisbd.dist
- python313Packages.ml-dtypes
- python313Packages.ml-dtypes.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.onnx
- python313Packages.onnx-asr
- python313Packages.onnx-asr.dist
- python313Packages.onnx-ir
- python313Packages.onnx-ir.dist
- python313Packages.onnx.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxruntime.dist
- python313Packages.onnxscript
- python313Packages.onnxscript.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.optimum-onnx
- python313Packages.optimum-onnx.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.orbax-export
- python313Packages.orbax-export.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.pyvers
- python313Packages.pyvers.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.sherpa-onnx
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.tensorflow (python313Packages.tensorflow-bin, python313Packages.tensorflowWithoutCuda)
- python313Packages.tensorflow.dist (python313Packages.tensorflow-bin.dist, python313Packages.tensorflowWithoutCuda.dist)
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.tensorflowWithCuda
- python313Packages.tensorflowWithCuda.dist
- python313Packages.tensorstore
- python313Packages.tensorstore.dist
- python313Packages.tf-keras
- python313Packages.tf-keras.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tflearn
- python313Packages.tflearn.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- ultralytics (python313Packages.ultralytics)
- ultralytics.dist (python313Packages.ultralytics.dist)
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.amd-quark
- python314Packages.amd-quark.dist
- python314Packages.anndata
- python314Packages.anndata.dist
- python314Packages.array-api-compat
- python314Packages.array-api-compat.dist
- python314Packages.augmax
- python314Packages.augmax.dist
- python314Packages.blackjax
- python314Packages.blackjax.dist
- python314Packages.chex
- python314Packages.chex.dist
- python314Packages.chromadb
- python314Packages.chromadb.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.dm-haiku
- python314Packages.dm-haiku.dist
- python314Packages.equinox
- python314Packages.equinox.dist
- python314Packages.fastembed
- python314Packages.fastembed.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.flowmc
- python314Packages.flowmc.dist
- python314Packages.gliner
- python314Packages.gliner.dist
- python314Packages.helium
- python314Packages.helium.dist
- python314Packages.insightface
- python314Packages.insightface.dist
- python314Packages.jax
- python314Packages.jax.dist
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxlib.dist (python314Packages.jaxlib-bin.dist)
- python314Packages.jaxopt
- python314Packages.jaxopt.dist
- python314Packages.jmp
- python314Packages.jmp.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.lancedb
- python314Packages.lancedb.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.lineax
- python314Packages.lineax.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.magika
- python314Packages.magika.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.minisbd
- python314Packages.minisbd.dist
- python314Packages.ml-dtypes
- python314Packages.ml-dtypes.dist
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.nifty8
- python314Packages.nifty8.dist
- python314Packages.onnx
- python314Packages.onnx-asr
- python314Packages.onnx-asr.dist
- python314Packages.onnx-ir
- python314Packages.onnx-ir.dist
- python314Packages.onnx.dist
- python314Packages.onnxconverter-common
- python314Packages.onnxconverter-common.dist
- python314Packages.onnxmltools
- python314Packages.onnxmltools.dist
- python314Packages.onnxruntime
- python314Packages.onnxruntime-tools
- python314Packages.onnxruntime-tools.dist
- python314Packages.onnxruntime.dist
- python314Packages.onnxscript
- python314Packages.onnxscript.dist
- python314Packages.onnxslim
- python314Packages.onnxslim.dist
- python314Packages.optax
- python314Packages.optax.dist
- python314Packages.optax.testsout
- python314Packages.optimistix
- python314Packages.optimistix.dist
- python314Packages.optimum-onnx
- python314Packages.optimum-onnx.dist
- python314Packages.orbax-checkpoint
- python314Packages.orbax-checkpoint.dist
- python314Packages.paramax
- python314Packages.paramax.dist
- python314Packages.piper-phonemize
- python314Packages.piper-phonemize.dist
- python314Packages.pylance
- python314Packages.pylance.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pytorch-pfn-extras
- python314Packages.pytorch-pfn-extras.dist
- python314Packages.pyvers
- python314Packages.pyvers.dist
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rapidocr-onnxruntime.dist
- python314Packages.rapidocr.dist
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.scanpy
- python314Packages.scanpy.dist
- python314Packages.scikit-bio
- python314Packages.scikit-bio.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.sherpa-onnx
- python314Packages.skl2onnx
- python314Packages.skl2onnx.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.tensordict
- python314Packages.tensordict.dist
- python314Packages.tensorstore
- python314Packages.tensorstore.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.treescope
- python314Packages.treescope.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- rabbit-ng
- rabbit-ng.dist
- rapidraw
- rembg
- rembg.dist
- rocmPackages.migraphx
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- seagoat
- seagoat.dist
- sherpa-onnx
- sherpa-onnx.debug
- sherpa-onnx.python
- sitespeed-io
- tests.home-assistant-component-tests.tami4
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.debug (thunderbird-latest-unwrapped.debug, thunderbirdPackages.thunderbird-latest.debug, thunderbirdPackages.thunderbird.debug)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- tts
- tts.dist
- unbook
- unstructured-api
- vcmi
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- voxtype-onnx
- vtk_9_6
- witnessme
- witnessme.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python313Packages.unsloth-zoo
<pre>  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/pc8j0vcfdkbz0p68d4f1i384bldkg7cp-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/__init__.py&quot;, line 284, in &lt;module&gt;
    from .temporary_patches import (
        encode_conversations_with_harmony,
    )
  File &quot;/nix/store/pc8j0vcfdkbz0p68d4f1i384bldkg7cp-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/__init__.py&quot;, line 22, in &lt;module&gt;
    from .gpt_oss import *
  File &quot;/nix/store/pc8j0vcfdkbz0p68d4f1i384bldkg7cp-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/gpt_oss.py&quot;, line 1125, in &lt;module&gt;
    device_memory = torch.cuda.memory.mem_get_info(0)[-1]
                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/memory.py&quot;, line 842, in mem_get_info
    return torch.cuda.cudart().cudaMemGetInfo(device)
           ~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 555, in cudart
    _lazy_init()
    ~~~~~~~~~~^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 471, in _lazy_init
    raise AssertionError(&quot;Torch not compiled with CUDA enabled&quot;)
AssertionError: Torch not compiled with CUDA enabled</pre>

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=30&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
