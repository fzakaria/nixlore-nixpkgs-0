From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.av: 17.0.1 -> 19.0.1
Date: Fri, 09 Oct 2026 03:37:35 +0000
Message-ID: <571616.c6073764535@nixpkgs.nixlore.dev>
In-Reply-To: <571616@nixpkgs.nixlore.dev>
References: <571616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571616#issuecomment-6073764535
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571616 --skip-package serenityos-emoji-font`
Commit: `8db596ac045cb16fc763317279384f53f0adad9d`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- checkov
- python313Packages.paddleocr
- tartube

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.wgpu-py
- python314Packages.wgpu-py

  ❌ 29 packages failed to build:

- ome_zarr
- python313Packages.amd-quark
- python313Packages.imagecorruptions
- python313Packages.iplotx
- python313Packages.lerobot
- python313Packages.niaarm
- python313Packages.multiscale-spatial-image
- python313Packages.ome-zarr
- python313Packages.ngff-zarr
- python313Packages.rendercanvas
- python313Packages.sendspin
- python313Packages.sunpy
- python313Packages.textacy
- python313Packages.stytra
- python314Packages.amd-quark
- python314Packages.imagecorruptions
- python313Packages.torchrl
- python314Packages.iplotx
- python314Packages.lerobot
- python314Packages.multiscale-spatial-image
- python314Packages.niaarm
- python314Packages.ome-zarr
- python314Packages.rendercanvas
- python314Packages.sendspin
- python314Packages.sunpy
- python314Packages.ngff-zarr
- python314Packages.stytra
- python314Packages.textacy
- smoked-salmon

  ✅ 435 packages built:

- auto-editor
- adscan
- backgroundremover
- apkleaks
- babeldoc
- aider-chat-full
- copyparty
- copyparty-full-buggy
- copyparty-most
- cve-bin-tool
- das
- datalab
- deeptools
- deface
- aider-chat-with-help
- contact
- docling
- easyocr
- dvr-scan
- flatten-references-graph
- docling-serve
- heretic
- comfyui
- hns
- git-sim
- hp2p
- convertx
- lacus
- ledfx
- alpaca
- libretranslate
- manim-slides
- markitdown
- markitdown-mcp
- meshtastic
- home-assistant-custom-components.yandex-station
- minari
- multiqc
- manim
- jadx
- napari
- newelle
- frigate
- home-assistant-custom-components.frigate
- openmotor
- open-webui
- obliteratus
- prowler
- python313Packages.aiortc
- mobsf
- python313Packages.aiosendspin-mpris
- python313Packages.aiosendspin
- music-assistant
- python313Packages.ale-py
- python313Packages.aplpy
- owocr
- python313Packages.argos-translate-files
- python313Packages.av
- python313Packages.argostranslate
- python313Packages.albumentationsx
- python313Packages.baselines
- python313Packages.bambi
- python313Packages.bsuite
- python313Packages.bumps
- python313Packages.catboost
- python313Packages.arviz
- python313Packages.cltk
- python313Packages.ax-platform
- python313Packages.color-matcher
- python313Packages.compressai
- python313Packages.corner
- python313Packages.cython_3_3
- python313Packages.codecarbon
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.dask-image
- python313Packages.datalab-platform
- python313Packages.dm-sonnet
- python313Packages.daft
- python313Packages.docling
- python313Packages.docling-mcp
- python313Packages.docling-jobkit
- python313Packages.docling-slim
- python313Packages.dremel3dpy
- python313Packages.easyocr
- python313Packages.brax
- python313Packages.energyflow
- python313Packages.env-canada
- python313Packages.docling-serve
- python313Packages.explorerscript
- python313Packages.fastai
- python313Packages.faster-whisper
- python313Packages.experiment-utilities
- python313Packages.fastmri
- python313Packages.evosax
- python313Packages.glymur
- python313Packages.gdsfactory
- python313Packages.gym
- python313Packages.gymnasium
- python313Packages.halide
- python313Packages.handout
- python313Packages.gradio
- python313Packages.heretic-llm
- python313Packages.igraph
- python313Packages.imageio
- python313Packages.hvplot
- python313Packages.clu
- python313Packages.insightface
- python313Packages.itables
- python313Packages.intake
- python313Packages.kmapper
- python313Packages.k-diffusion
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.leidenalg
- python313Packages.langchain-fireworks
- python313Packages.fireworks-ai
- python313Packages.lime
- python313Packages.lida
- paperless-ngx
- python313Packages.libretranslate
- python313Packages.llama-index
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-cloud
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-core
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.llama-index-readers-docling
- python313Packages.arviz-plots
- python313Packages.manim
- python313Packages.lacuscore
- python313Packages.moviepy
- python313Packages.mjviser
- python313Packages.mung
- python313Packages.muscima
- python313Packages.markitdown
- python313Packages.napari-svg
- python313Packages.neurokit2
- python313Packages.napari
- python313Packages.meshtastic
- python313Packages.niworkflows
- python313Packages.omrdatasettools
- python313Packages.open-clip-torch
- python313Packages.optuna-dashboard
- python313Packages.pettingzoo
- python313Packages.optuna
- python313Packages.pims
- python313Packages.plotly
- python313Packages.plotpy
- python313Packages.psd-tools
- python313Packages.plopp
- python313Packages.pvextractor
- python313Packages.pyannote-pipeline
- python313Packages.pymc
- python313Packages.pymoo
- python313Packages.pyannote-audio
- python313Packages.nutpie
- python313Packages.pysbd
- python313Packages.pytorch-bench
- python313Packages.rawpy
- python313Packages.pyrender
- python313Packages.rembg
- python313Packages.pypasser
- python313Packages.reproject
- python313Packages.rerun-sdk
- python313Packages.scenedetect
- python313Packages.llama-index-cli
- python313Packages.scikit-image
- python313Packages.sasmodels
- python313Packages.scikit-tda
- python313Packages.scippneutron
- python313Packages.shimmy
- python313Packages.reflex
- python313Packages.sigima
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.skytemple-ssb-debugger
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.speechrecognition
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.sphinx-gallery
- python313Packages.spectral-cube
- python313Packages.synergy
- python313Packages.tami4edgeapi
- python313Packages.tcia-utils
- python313Packages.syne-tune
- python313Packages.minari
- python313Packages.sentence-transformers
- python313Packages.smolagents
- python313Packages.tensorflow-datasets
- python313Packages.translatehtml
- python313Packages.torchtitan
- python313Packages.txtai
- python313Packages.vegafusion
- python313Packages.viser
- python313Packages.vmas
- python313Packages.wandb
- python313Packages.webdataset
- python313Packages.uiprotect
- python313Packages.wgpu
- python314Packages.aiortc
- python314Packages.aiosendspin
- python314Packages.albumentationsx
- python314Packages.aiosendspin-mpris
- python313Packages.whisperx
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.aplpy
- python314Packages.arviz
- python314Packages.av
- python314Packages.arviz-plots
- python314Packages.bsuite
- python314Packages.bumps
- python314Packages.catboost
- python314Packages.ale-py
- python314Packages.brax
- python314Packages.color-matcher
- python314Packages.compressai
- python314Packages.corner
- python314Packages.cython_3_3
- python314Packages.codecarbon
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.dask-image
- python313Packages.tianshou
- python313Packages.textnets
- python314Packages.daft
- python314Packages.docling-mcp
- python314Packages.datalab-platform
- python314Packages.docling-slim
- python314Packages.dremel3dpy
- python314Packages.easyocr
- python314Packages.docling-serve
- python314Packages.evosax
- python314Packages.env-canada
- python314Packages.experiment-utilities
- python314Packages.explorerscript
- python314Packages.faster-whisper
- python314Packages.fastmri
- python314Packages.fireworks-ai
- python314Packages.glymur
- python314Packages.fastai
- python314Packages.gym
- python314Packages.gymnasium
- python314Packages.halide
- python314Packages.cltk
- python314Packages.handout
- python314Packages.hvplot
- python314Packages.igraph
- python314Packages.imageio
- python314Packages.insightface
- python314Packages.intake
- python314Packages.itables
- python314Packages.gradio
- python314Packages.kmapper
- python314Packages.lacuscore
- python314Packages.kokoro
- python314Packages.k-diffusion
- python314Packages.heretic-llm
- python314Packages.leidenalg
- python314Packages.langchain-fireworks
- python314Packages.langchain-huggingface
- python314Packages.lime
- python314Packages.llama-index
- python314Packages.docling-jobkit
- python314Packages.llama-index-cli
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.lida
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.libretranslate
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.docling
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.manifest-ml
- python314Packages.manim
- python314Packages.llm-sentence-transformers
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.minari
- python314Packages.moviepy
- python314Packages.markitdown
- python314Packages.mung
- python314Packages.muscima
- python314Packages.llama-index-core
- python314Packages.napari-svg
- python314Packages.neurokit2
- python314Packages.napari
- python314Packages.omrdatasettools
- python314Packages.meshtastic
- python314Packages.optuna
- python314Packages.open-clip-torch
- python314Packages.pims
- python314Packages.pettingzoo
- python314Packages.plotly
- python314Packages.plotpy
- python314Packages.mjviser
- python314Packages.psd-tools
- python314Packages.llama-index-vector-stores-google
- python314Packages.plopp
- python314Packages.niworkflows
- python314Packages.pymc
- python314Packages.pypasser
- python314Packages.pyannote-pipeline
- python314Packages.pysbd
- python314Packages.pvextractor
- python314Packages.rawpy
- python314Packages.pymoo
- python314Packages.pyannote-audio
- python314Packages.rembg
- python314Packages.pytorch-bench
- python314Packages.reproject
- python314Packages.pyrender
- python314Packages.scikit-image
- python314Packages.scenedetect
- python314Packages.rerun-sdk
- python314Packages.sasmodels
- python314Packages.scikit-tda
- python314Packages.reflex
- python314Packages.scippneutron
- python314Packages.shimmy
- python314Packages.skrl
- python314Packages.sigima
- python314Packages.skytemple-dtef
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.skytemple-files
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.speechrecognition
- python314Packages.skytemple-ssb-debugger
- python314Packages.sentence-transformers
- python314Packages.spectral-cube
- python314Packages.stable-baselines3
- python314Packages.synergy
- python314Packages.tami4edgeapi
- python314Packages.tcia-utils
- python314Packages.sphinx-gallery
- python314Packages.textnets
- python314Packages.tianshou
- python314Packages.translatehtml
- python314Packages.torchtitan
- python314Packages.uiprotect
- python314Packages.vegafusion
- python314Packages.smolagents
- python314Packages.wandb
- python314Packages.webdataset
- python314Packages.wgpu
- python314Packages.txtai
- rclip
- rembg
- python314Packages.whisperx
- python314Packages.viser
- skytemple
- sphinx-gallery
- sptk
- sasview
- python314Packages.vmas
- tartube-yt-dlp
- strictdoc
- streamcontroller
- tests.home-assistant-components.default_config
- tests.home-assistant-components.alexa
- tests.home-assistant-components.generic
- tests.home-assistant-components.environment_canada
- tests.home-assistant-components.mastodon
- tests.home-assistant-components.reolink
- tests.home-assistant-components.stream
- tests.home-assistant-components.nest
- tests.home-assistant-components.tplink
- tests.home-assistant-components.unifi_discovery
- tests.home-assistant-components.unifiprotect
- theharvester
- tests.home-assistant-components.dremel_3d_printer
- unifi-protect-backup
- tests.home-assistant-components.camera
- waypaper
- rimsort
- whisper-ctranslate2
- wyoming-faster-whisper
- whisperx
- quark-engine
- tests.home-assistant-components.tami4
- vectorcode
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

python313Packages.imagecorruptions
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/mrgd7svxrd0vskwa9rj2c5y7v2mxa0zi-python3.13-imagecorruptions-1.1.2/lib/python3.13/site-packages/imagecorruptions/__init__.py&quot;, line 3, in &lt;module&gt;
    from .corruptions import *
  File &quot;/nix/store/mrgd7svxrd0vskwa9rj2c5y7v2mxa0zi-python3.13-imagecorruptions-1.1.2/lib/python3.13/site-packages/imagecorruptions/corruptions.py&quot;, line 17, in &lt;module&gt;
    from pkg_resources import resource_filename
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python313Packages.iplotx
<pre>            norm: An optional matplotlib Normalize instance. If None, the values are normalized.
            internal: An optional DataFrame, required if &quot;values&quot; is a string.
        &quot;&quot;&quot;
        values = style[key]
        cmap = style[&quot;cmap&quot;]

&gt;       cmap = mpl.cm._ensure_cmap(cmap)
               ^^^^^^^^^^^^^^^^^^^
E       AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;

iplotx/utils/matplotlib.py:187: AttributeError
=========================== short test summary info ============================
FAILED tests/test_igraph_3d.py::test_undirected - AttributeError: &#x27;Vertex3DCollection&#x27; object has no attribute &#x27;_depthshade_m...
FAILED tests/test_igraph_3d.py::test_directed - AttributeError: &#x27;Vertex3DCollection&#x27; object has no attribute &#x27;_depthshade_m...
FAILED tests/test_matplotlib_utils.py::test_build_cmap_fun - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_networkx.py::test_simple_graph - matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS...
FAILED tests/test_simple_tree_provider.py::test_edges_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_simple_tree_provider.py::test_leafedges_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_vertex.py::VertexCollectionCmapTest::test_init_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
============ 7 failed, 150 passed, 7 skipped, 9 deselected in 6.00s ============</pre>

python313Packages.lerobot
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;/nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/assertion/rewrite.py&quot;, line 188, in exec_module
    exec(co, module.__dict__)
    ~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/fixtures/dataset_factories.py&quot;, line 30, in &lt;module&gt;
    from lerobot.datasets.dataset_metadata import CODEBASE_VERSION, LeRobotDatasetMetadata
  File &quot;/nix/store/yswndyzj9xcbcx1nwpxy12fmm7a135h3-python3.13-lerobot-0.6.0/lib/python3.13/site-packages/lerobot/datasets/__init__.py&quot;, line 23, in &lt;module&gt;
    from .aggregate import aggregate_datasets
  File &quot;/nix/store/yswndyzj9xcbcx1nwpxy12fmm7a135h3-python3.13-lerobot-0.6.0/lib/python3.13/site-packages/lerobot/datasets/aggregate.py&quot;, line 30, in &lt;module&gt;
    from .dataset_metadata import LeRobotDatasetMetadata
  File &quot;/nix/store/yswndyzj9xcbcx1nwpxy12fmm7a135h3-python3.13-lerobot-0.6.0/lib/python3.13/site-packages/lerobot/datasets/dataset_metadata.py&quot;, line 35, in &lt;module&gt;
    from .depth_utils import MM_PER_METRE
  File &quot;/nix/store/yswndyzj9xcbcx1nwpxy12fmm7a135h3-python3.13-lerobot-0.6.0/lib/python3.13/site-packages/lerobot/datasets/depth_utils.py&quot;, line 41, in &lt;module&gt;
    from .pyav_utils import write_u16_plane
  File &quot;/nix/store/yswndyzj9xcbcx1nwpxy12fmm7a135h3-python3.13-lerobot-0.6.0/lib/python3.13/site-packages/lerobot/datasets/pyav_utils.py&quot;, line 73, in &lt;module&gt;
    def _get_codec_options_by_name(vcodec: str) -&gt; dict[str, av.option.Option]:
                                                             ^^^^^^^^^
AttributeError: module &#x27;av&#x27; has no attribute &#x27;option&#x27;</pre>

python313Packages.niaarm
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built niaarm-0.3.14-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/niaarm-0.3.14...OK
Repacking wheel as ./niaarm-0.3.14-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for niaarm-0.3.14-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.1.1 not satisfied by version 3.0.4</pre>

python313Packages.rendercanvas
<pre>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
=========================== short test summary info ============================
ERROR examples/tests/test_examples.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_asyncs.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backend_glfw.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backend_offsceen.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backend_qt.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backend_wx.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backends.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_base.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_context.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_encoders.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_events.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_meta.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_size.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_sniffio.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_utils.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/wdw36zp9yjsg38yrfp8k63h6ygw77v75-python3.13-wgpu-0.32.0/lib/python3.13/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
!!!!!!!!!!!!!!!!!!! Interrupted: 15 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 15 errors in 3.22s ==============================</pre>

python313Packages.sendspin
<pre>adding &#x27;sendspin/tui/__init__.py&#x27;
adding &#x27;sendspin/tui/app.py&#x27;
adding &#x27;sendspin/tui/artwork.py&#x27;
adding &#x27;sendspin/tui/keyboard.py&#x27;
adding &#x27;sendspin/tui/ui.py&#x27;
adding &#x27;sendspin/tui/visualizer.py&#x27;
adding &#x27;sendspin-7.5.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;sendspin-7.5.0.dist-info/METADATA&#x27;
adding &#x27;sendspin-7.5.0.dist-info/WHEEL&#x27;
adding &#x27;sendspin-7.5.0.dist-info/entry_points.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/top_level.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built sendspin-7.5.0-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sendspin-7.5.0-cp313-cp313-linux_x86_64.whl
  - aiosendspin~=6.0.1 not satisfied by version 9.1.1</pre>

python313Packages.sunpy
<pre>../../nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR sunpy/net/hek/tests/test_utils.py - astropy.utils.exceptions.AstropyWarning: leap-second auto-update failed due to the following exception: CacheMissingWarning(&#x27;/build/.home/.cache/astropy/download/url does not exist&#x27;)
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=========== 5 skipped, 117 deselected, 4 warnings, 1 error in 8.94s ============</pre>

python313Packages.stytra
<pre>    from stytra.gui.protocol_control import ProtocolControlToolbar
stytra/gui/protocol_control.py:9: in &lt;module&gt;
    from stytra.gui.buttons import IconButton, ToggleIconButton
stytra/gui/buttons.py:4: in &lt;module&gt;
    import pkg_resources
E   ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
=============================== warnings summary ===============================
../../nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/09gx6dvrkrg4i3wmnssk8c5qfzb3h5nr-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: collect_ignore

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR stytra/tests/test_kalman.py
ERROR stytra/tests/test_namedtuplequeue.py
ERROR stytra/tests/test_online_bout_detection.py
ERROR stytra/tests/test_pipeline.py
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 4 errors in 3.09s =========================</pre>

python314Packages.imagecorruptions
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/vwq8zymv2y5lsb3bv45rv30xjajg7nn4-python3.14-imagecorruptions-1.1.2/lib/python3.14/site-packages/imagecorruptions/__init__.py&quot;, line 3, in &lt;module&gt;
    from .corruptions import *
  File &quot;/nix/store/vwq8zymv2y5lsb3bv45rv30xjajg7nn4-python3.14-imagecorruptions-1.1.2/lib/python3.14/site-packages/imagecorruptions/corruptions.py&quot;, line 17, in &lt;module&gt;
    from pkg_resources import resource_filename
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TensorDictPrimerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TimeMaxPoolConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TokenizerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnaryTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnityMLAgentsEnvConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnsqueezeTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VC1TransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VIPRewardTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VIPTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[ValueModelConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecGymEnvTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecNormConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[VecNormV2Config] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[WriterConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/test_inference_server.py::TestRayTransport::test_ray_remote_actor - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_cpu_affinity[1-True] - TimeoutError: Timed out while waiting for environment workers to pause.
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiAsyncCollector--1] - RuntimeError: RB is empty
= 5 failed, 24706 passed, 3401 skipped, 70 xfailed, 43366 warnings, 20 rerun in 2341.53s (0:39:01) =</pre>

python314Packages.iplotx
<pre>            norm: An optional matplotlib Normalize instance. If None, the values are normalized.
            internal: An optional DataFrame, required if &quot;values&quot; is a string.
        &quot;&quot;&quot;
        values = style[key]
        cmap = style[&quot;cmap&quot;]

&gt;       cmap = mpl.cm._ensure_cmap(cmap)
               ^^^^^^^^^^^^^^^^^^^
E       AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;

iplotx/utils/matplotlib.py:187: AttributeError
=========================== short test summary info ============================
FAILED tests/test_igraph_3d.py::test_undirected - AttributeError: &#x27;Vertex3DCollection&#x27; object has no attribute &#x27;_depthshade_m...
FAILED tests/test_igraph_3d.py::test_directed - AttributeError: &#x27;Vertex3DCollection&#x27; object has no attribute &#x27;_depthshade_m...
FAILED tests/test_matplotlib_utils.py::test_build_cmap_fun - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_networkx.py::test_simple_graph - matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS...
FAILED tests/test_simple_tree_provider.py::test_edges_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_simple_tree_provider.py::test_leafedges_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_vertex.py::VertexCollectionCmapTest::test_init_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
============ 7 failed, 150 passed, 7 skipped, 9 deselected in 5.49s ============</pre>

python314Packages.lerobot
<pre>ERROR tests/datasets/test_dataset_tools.py::test_modify_features_preserves_file_structure - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_single_task_for_all - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_episode_specific - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_default_with_overrides - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_no_task_specified - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_invalid_episode_indices - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_updates_info_json - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_preserves_other_metadata - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_task_index_correct - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_in_place - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_dataset_tools.py::test_modify_tasks_keeps_original_when_not_overridden - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_datasets.py::test_add_frame_image_wrong_shape - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_datasets.py::test_add_frame_image_wrong_range - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_datasets.py::test_add_frame_image - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_datasets.py::test_add_frame_image_h_w_c - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_datasets.py::test_add_frame_image_uint8 - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_datasets.py::test_add_frame_image_pil - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_datasets.py::test_set_image_transforms_applies_transparently - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
ERROR tests/datasets/test_datasets.py::test_set_image_transforms_supports_lerobot_image_transforms - AttributeError: &#x27;av.codec.codec.Codec&#x27; object has no attribute &#x27;descriptor&#x27;
= 179 failed, 1580 passed, 313 skipped, 120 deselected, 41 warnings, 55 errors in 168.72s (0:02:48) =</pre>

python314Packages.rendercanvas
<pre>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
=========================== short test summary info ============================
ERROR examples/tests/test_examples.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_asyncs.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backend_glfw.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backend_offsceen.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backend_qt.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backend_wx.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_backends.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_base.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_context.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_encoders.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_events.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_meta.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_size.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_sniffio.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
ERROR tests/test_utils.py - AttributeError: function/symbol &#x27;wgpuBufferReadMappedRange&#x27; not found in library &#x27;/nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so&#x27;: /nix/store/4n3l7y8391z9vn6dymlhcsy190yzs7dy-python3.14-wgpu-0.32.0/lib/python3.14/site-packages/wgpu/resources/libwgpu_native-release.so: undefined symbol: wgpuBufferReadMappedRange
!!!!!!!!!!!!!!!!!!! Interrupted: 15 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 15 errors in 2.72s ==============================</pre>

python314Packages.sendspin
<pre>adding &#x27;sendspin/tui/__init__.py&#x27;
adding &#x27;sendspin/tui/app.py&#x27;
adding &#x27;sendspin/tui/artwork.py&#x27;
adding &#x27;sendspin/tui/keyboard.py&#x27;
adding &#x27;sendspin/tui/ui.py&#x27;
adding &#x27;sendspin/tui/visualizer.py&#x27;
adding &#x27;sendspin-7.5.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;sendspin-7.5.0.dist-info/METADATA&#x27;
adding &#x27;sendspin-7.5.0.dist-info/WHEEL&#x27;
adding &#x27;sendspin-7.5.0.dist-info/entry_points.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/top_level.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built sendspin-7.5.0-cp314-cp314-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sendspin-7.5.0-cp314-cp314-linux_x86_64.whl
  - aiosendspin~=6.0.1 not satisfied by version 9.1.1</pre>

python314Packages.sunpy
<pre>../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR sunpy/net/hek/tests/test_utils.py - astropy.utils.exceptions.AstropyWarning: leap-second auto-update failed due to the following exception: CacheMissingWarning(&#x27;/build/.home/.cache/astropy/download/url does not exist&#x27;)
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=========== 5 skipped, 117 deselected, 4 warnings, 1 error in 7.15s ============</pre>

python314Packages.stytra
<pre>    from stytra.gui.protocol_control import ProtocolControlToolbar
stytra/gui/protocol_control.py:9: in &lt;module&gt;
    from stytra.gui.buttons import IconButton, ToggleIconButton
stytra/gui/buttons.py:4: in &lt;module&gt;
    import pkg_resources
E   ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
=============================== warnings summary ===============================
../../nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/v0axk356l7kzmgfdwprgrys2a02l9amk-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: collect_ignore

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR stytra/tests/test_kalman.py
ERROR stytra/tests/test_namedtuplequeue.py
ERROR stytra/tests/test_online_bout_detection.py
ERROR stytra/tests/test_pipeline.py
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 4 errors in 2.78s =========================</pre>
