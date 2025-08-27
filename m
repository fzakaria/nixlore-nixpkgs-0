From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Wed, 27 Aug 2025 22:33:13 +0000
Message-ID: <431973.c3229943700@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3229943700
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431973 --skip-package-regex python312Packages.*`
Commit: `5f21774f38ce5ff3a9cdcd15f5bed7e697014435`

---
### `x86_64-linux`

  :x: 133 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- contact
- contact.dist
- dbx
- dbx.dist
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- exo
- exo.dist
- frigate
- lacus
- lacus.dist
- open-webui
- open-webui.dist
- opensplatWithCuda
- pianotrans
- pianotrans.dist
- pitivi
- python313Packages.asteroid-filterbanks
- python313Packages.asteroid-filterbanks.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.funsor
- python313Packages.funsor.dist
- python313Packages.geotorch
- python313Packages.geotorch.dist
- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.imagededup
- python313Packages.imagededup.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kornia
- python313Packages.kornia.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.timm
- python313Packages.timm.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchWithCuda
- python313Packages.torchWithCuda.cxxdev
- python313Packages.torchWithCuda.dev
- python313Packages.torchWithCuda.dist
- python313Packages.torchWithCuda.lib
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torcheval
- python313Packages.torcheval.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rclip
- rclip.dist
- supergee
- tocpdf
- tocpdf.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 417 packages built:

- alpaca
- backgroundremover
- backgroundremover.dist
- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- easyocr (python313Packages.easyocr)
- easyocr.dist (python313Packages.easyocr.dist)
- home-assistant-component-tests.tami4
- immich-machine-learning
- immich-machine-learning.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- mlflow-server
- mlflow-server.dist
- mokuro
- mokuro.dist
- newelle
- openai-whisper (python313Packages.openai-whisper)
- openai-whisper.dist (python313Packages.openai-whisper.dist)
- opensplat
- owocr
- owocr.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.apricot-select
- python313Packages.apricot-select.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.bitsandbytes
- python313Packages.bitsandbytes.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.captum
- python313Packages.captum.dist
- python313Packages.clean-fid
- python313Packages.clean-fid.dist
- python313Packages.cleanvision
- python313Packages.cleanvision.dist
- python313Packages.clip
- python313Packages.clip-anytorch
- python313Packages.clip-anytorch.dist
- python313Packages.clip.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python313Packages.cut-cross-entropy
- python313Packages.cut-cross-entropy.dist
- python313Packages.dctorch
- python313Packages.dctorch.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.deepwave
- python313Packages.deepwave.dist
- python313Packages.detectron2
- python313Packages.detectron2.dist
- python313Packages.diffusers
- python313Packages.diffusers.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.einops
- python313Packages.einops.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.facenet-pytorch
- python313Packages.facenet-pytorch.dist
- python313Packages.fairscale
- python313Packages.fairscale.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.fickling
- python313Packages.fickling.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.fvcore
- python313Packages.fvcore.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python313Packages.grad-cam
- python313Packages.grad-cam.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.graphtage
- python313Packages.graphtage.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.ignite
- python313Packages.ignite.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.invisible-watermark
- python313Packages.invisible-watermark.dist
- python313Packages.iopath
- python313Packages.iopath.dist
- python313Packages.julius
- python313Packages.julius.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lightning
- python313Packages.lightning.dist
- python313Packages.linear-operator
- python313Packages.linear-operator.dist
- python313Packages.lion-pytorch
- python313Packages.lion-pytorch.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.monai
- python313Packages.monai.dist
- python313Packages.monotonic-alignment-search
- python313Packages.monotonic-alignment-search.dist
- python313Packages.monty
- python313Packages.monty.dist
- python313Packages.nianet
- python313Packages.nianet.dist
- python313Packages.noisereduce
- python313Packages.noisereduce.dist
- python313Packages.optimum
- python313Packages.optimum.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.outlines-core
- python313Packages.outlines-core.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.pomegranate
- python313Packages.pomegranate.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyro-ppl
- python313Packages.pyro-ppl.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.pytorch-memlab
- python313Packages.pytorch-memlab.dist
- python313Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning.dist
- python313Packages.pytorch-msssim
- python313Packages.pytorch-msssim.dist
- python313Packages.pytorch3d
- python313Packages.pytorch3d.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- python313Packages.resize-right
- python313Packages.resize-right.dist
- python313Packages.rlcard
- python313Packages.rlcard.dist
- python313Packages.roma
- python313Packages.roma.dist
- python313Packages.rotary-embedding-torch
- python313Packages.rotary-embedding-torch.dist
- python313Packages.safetensors
- python313Packages.safetensors.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.shap
- python313Packages.shap.dist
- python313Packages.slicer
- python313Packages.slicer.dist
- python313Packages.snorkel
- python313Packages.snorkel.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.staticvectors
- python313Packages.staticvectors.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorboardx
- python313Packages.tensorboardx.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.torch (python313Packages.torchWithoutCuda, python313Packages.torchWithoutRocm)
- python313Packages.torch-geometric
- python313Packages.torch-geometric.dist
- python313Packages.torch-no-triton
- python313Packages.torch-no-triton.cxxdev
- python313Packages.torch-no-triton.dev
- python313Packages.torch-no-triton.dist
- python313Packages.torch-no-triton.lib
- python313Packages.torch-pitch-shift
- python313Packages.torch-pitch-shift.dist
- python313Packages.torch-tb-profiler
- python313Packages.torch-tb-profiler.dist
- python313Packages.torch.cxxdev (python313Packages.torchWithoutCuda.cxxdev, python313Packages.torchWithoutRocm.cxxdev)
- python313Packages.torch.dev (python313Packages.torchWithoutCuda.dev, python313Packages.torchWithoutRocm.dev)
- python313Packages.torch.dist (python313Packages.torchWithoutCuda.dist, python313Packages.torchWithoutRocm.dist)
- python313Packages.torch.lib (python313Packages.torchWithoutCuda.lib, python313Packages.torchWithoutRocm.lib)
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python313Packages.torchWithVulkan
- python313Packages.torchWithVulkan.cxxdev
- python313Packages.torchWithVulkan.dev
- python313Packages.torchWithVulkan.dist
- python313Packages.torchWithVulkan.lib
- python313Packages.torchaudio
- python313Packages.torchaudio.dist
- python313Packages.torchbench
- python313Packages.torchbench.dist
- python313Packages.torchdiffeq
- python313Packages.torchdiffeq.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.torchmetrics
- python313Packages.torchmetrics.dist
- python313Packages.torchprofile
- python313Packages.torchprofile.dist
- python313Packages.torchsde
- python313Packages.torchsde.dist
- python313Packages.torchsnapshot
- python313Packages.torchsnapshot.dist
- python313Packages.torchsummary
- python313Packages.torchsummary.dist
- python313Packages.torchtnt
- python313Packages.torchtnt-nightly
- python313Packages.torchtnt-nightly.dist
- python313Packages.torchtnt.dist
- python313Packages.torchvision
- python313Packages.torchvision.dist
- python313Packages.trainer
- python313Packages.trainer.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.ttach
- python313Packages.ttach.dist
- python313Packages.ultralytics-thop
- python313Packages.ultralytics-thop.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist
- python313Packages.x-transformers
- python313Packages.x-transformers.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- python313Packages.xformers
- python313Packages.xformers.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- rembg
- rembg.dist
- rlama
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

frigate
<pre>
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_return_api_detect_raw_result
  /build/frigate-0.16.0-source/frigate/test/test_object_detector.py:47: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    detector_config=parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
  /build/frigate-0.16.0-source/frigate/test/test_object_detector.py:22: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    test_cfg = parse_obj_as(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frigate/test/test_http.py::TestHttp::test_recordings - assert []
==== 1 failed, 164 passed, 1 deselected, 1912 warnings in 122.36s (0:02:02) ====</pre>

python313Packages.asteroid-filterbanks
<pre>  /build/source/tests/transforms_test.py:197: FutureWarning: `torch.testing.assert_allclose()` is deprecated since 1.12 and will be removed in a future release. Please use `torch.testing.assert_close()` instead. You can find detailed upgrade instructions in https://github.com/pytorch/pytorch/issues/61844.
    assert_allclose(complex_tensor, tensor_back)

tests/transforms_test.py::test_center_freq_correction[2-40]
tests/transforms_test.py::test_center_freq_correction[2-64]
tests/transforms_test.py::test_center_freq_correction[4-40]
tests/transforms_test.py::test_center_freq_correction[4-64]
tests/transforms_test.py::test_center_freq_correction[None-40]
tests/transforms_test.py::test_center_freq_correction[None-64]
  /build/source/tests/transforms_test.py:218: FutureWarning: `torch.testing.assert_allclose()` is deprecated since 1.12 and will be removed in a future release. Please use `torch.testing.assert_close()` instead. You can find detailed upgrade instructions in https://github.com/pytorch/pytorch/issues/61844.
    assert_allclose(transforms.mag(spec), transforms.mag(new_spec))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/filterbanks_test.py::test_fb_def_and_forward_lowdim[fb_config3-ParamSincFB] - AssertionError: Tensor-likes are not close!

Mismatched elements: 2 / 15961 (0.0%)
Greatest absolute difference: 2.4788081645965576e-05 at index (0, 0, 12391) (up to 1e-05 allowed)
Greatest relative difference: 0.0014987867325544357 at index (0, 0, 10895) (up to 0.0001 allowed)
======== 1 failed, 663 passed, 1494 deselected, 1108 warnings in 14.36s ========</pre>

python313Packages.ax-platform
<pre>  )
) is not an instance of <class 'gpytorch.kernels.scale_kernel.ScaleKernel'>
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_model - AttributeError: 'MultiTaskGP' object has no attribute 'task_covar_module'. Did you mean: 'covar_module'?
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_pass_customized_prior - AttributeError: 'ProductKernel' object has no attribute 'base_kernel'
FAILED ax/models/tests/test_botorch_model.py::LegacyBoTorchGeneratorTest::test_fixed_prior_LegacyBoTorchGenerator - AttributeError: 'ProductKernel' object has no attribute 'base_kernel'
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_discrete_too_many_choices - AttributeError: 'list' object has no attribute 'items'
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_mixed_alternating - AttributeError: 'list' object has no attribute 'items'
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_construct_model - AssertionError: 6 != 4
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_fit_multiple_model_configs - AssertionError: ProductKernel(
  (kernels): ModuleList(
    (0): LinearKernel(
      (raw_variance_constraint): Positive()
    )
    (1): IndexKernel(
      (raw_var_constraint): Positive()
    )
  )
) is not an instance of <class 'gpytorch.kernels.linear_kernel.LinearKernel'>
FAILED ax/utils/testing/tests/test_mock.py::TestMock::test_mixed_optimizer_mocks - AttributeError: 'list' object has no attribute 'items'
== 12 failed, 1348 passed, 99 deselected, 8999 warnings in 718.58s (0:11:58) ===</pre>

python313Packages.docling-jobkit
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

python313Packages.funsor
<pre>@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_torch_save\) --numprocesses=14
ImportError while loading conftest '/build/source/test/conftest.py'.
test/conftest.py:14: in <module>
    funsor.util.set_backend(_BACKEND)
funsor/util.py:246: in set_backend
    import funsor.torch  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^
funsor/torch/__init__.py:15: in <module>
    from . import distributions as _
funsor/torch/distributions.py:112: in <module>
    locals()[dist_name] = make_dist(_get_pyro_dist(dist_name), param_names=param_names)
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
funsor/distribution.py:377: in make_dist
    param_names = tuple(
funsor/distribution.py:380: in <genexpr>
    if name in backend_dist_class.arg_constraints
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   TypeError: argument of type 'property' is not iterable</pre>

python313Packages.geotorch
<pre>@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: geotorch
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.6, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
plugins: hypothesis-6.136.9
collecting ...
collecting 0 items
collected 23 items

test/test_almostorthogonal.py .                                          [  4%]
test/test_glp.py .                                                       [  8%]
test/test_integration.py </pre>

python313Packages.guidance
<pre>  54: _PyObject_MakeTpCall.localalias
  55: _PyEval_EvalFrameDefault
  56: _PyObject_VectorcallDictTstate
  57: slot_tp_call
  58: _PyObject_MakeTpCall.localalias
  59: _PyEval_EvalFrameDefault
  60: _PyObject_VectorcallDictTstate
  61: slot_tp_call
  62: _PyObject_MakeTpCall.localalias
  63: _PyEval_EvalFrameDefault
  64: PyEval_EvalCode
  65: builtin_exec
  66: cfunction_vectorcall_FASTCALL_KEYWORDS
  67: _PyEval_EvalFrameDefault
  68: pymain_run_module
  69: Py_RunMain.localalias
  70: __libc_start_call_main
  71: __libc_start_main_alias_1
  72: _start
= 1 failed, 1549 passed, 1 skipped, 18 deselected, 246 xfailed, 3 warnings in 89.92s (0:01:29) =</pre>

python313Packages.imagededup
<pre>Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/q8gb2zlc6x12zib5x9pnb69n6qw15vas-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_retrieval.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/g7m7k9c2v4070gjz56izzgy5m61qf1yp-pytest-warnings-none.patch
patching file tests/test_cnn.py
Hunk #2 FAILED at 892.
1 out of 2 hunks FAILED -- saving rejects to file tests/test_cnn.py.rej
patching file tests/test_hashing.py
Hunk #2 FAILED at 801.
1 out of 2 hunks FAILED -- saving rejects to file tests/test_hashing.py.rej</pre>

python313Packages.kornia
<pre>adding 'kornia/x/__init__.py'
adding 'kornia/x/callbacks.py'
adding 'kornia/x/trainer.py'
adding 'kornia/x/trainers.py'
adding 'kornia/x/utils.py'
adding 'kornia-0.8.1.dist-info/licenses/LICENSE'
adding 'kornia-0.8.1.dist-info/METADATA'
adding 'kornia-0.8.1.dist-info/WHEEL'
adding 'kornia-0.8.1.dist-info/top_level.txt'
adding 'kornia-0.8.1.dist-info/zip-safe'
adding 'kornia-0.8.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built kornia-0.8.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kornia-0.8.1-py2.py3-none-any.whl
  - kornia-rs>=0.1.9 not satisfied by version 0.1.2</pre>

python313Packages.lm-eval
<pre>adding 'lm_eval/tasks/xwinograd/xwinograd_fr.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_jp.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_pt.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_ru.yaml'
adding 'lm_eval/tasks/xwinograd/xwinograd_zh.yaml'
adding 'lm_eval-0.4.9.1.dist-info/licenses/LICENSE.md'
adding 'lm_eval-0.4.9.1.dist-info/METADATA'
adding 'lm_eval-0.4.9.1.dist-info/WHEEL'
adding 'lm_eval-0.4.9.1.dist-info/entry_points.txt'
adding 'lm_eval-0.4.9.1.dist-info/top_level.txt'
adding 'lm_eval-0.4.9.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built lm_eval-0.4.9.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lm_eval-0.4.9.1-py3-none-any.whl
  - datasets<4.0,>=2.16.0 not satisfied by version 4.0.0</pre>

python313Packages.optuna
<pre>    figure.write_image(BytesIO())

tests/visualization_tests/test_timeline.py::test_get_timeline_plot[trial_states4-1-plot_timeline1]
  /build/source/optuna/visualization/matplotlib/_timeline.py:106: UserWarning: Attempting to set identical low and high xlims makes transformation singular; automatically expanding.
    ax.set_xlim(

tests/visualization_tests/test_visualizations.py::test_visualizations_with_single_objectives[objective_single_dynamic_with_categorical-plot_contour0]
  /build/source/optuna/visualization/_contour.py:193: UserWarning: Contour plot will not be displayed because `x1` and `x2` cannot co-exist in `trial.params`.
    warnings.warn(

tests/visualization_tests/test_visualizations.py::test_visualizations_with_single_objectives[objective_single_dynamic_with_categorical-plot_contour0]
  /build/source/optuna/visualization/_contour.py:193: UserWarning: Contour plot will not be displayed because `x2` and `x1` cannot co-exist in `trial.params`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/study_tests/test_study.py::test_trial_set_and_get_user_attrs[grpc_rdb] - UnboundLocalError: cannot access local variable 'frozen_trial' where it is not associated with a value
FAILED tests/study_tests/test_study.py::test_enqueue_trial_skip_existing_allows_unfixed[new_params0-grpc_journal_file] - UnboundLocalError: cannot access local variable 'frozen_trial' where it is not associated with a value
FAILED tests/study_tests/test_study.py::test_enqueue_trial_with_unfixed_parameters[grpc_journal_file] - UnboundLocalError: cannot access local variable 'frozen_trial' where it is not associated with a value
==== 3 failed, 4823 passed, 128 skipped, 903 warnings in 219.25s (0:03:39) =====</pre>

python313Packages.pandas-stubs
<pre>FAILED tests/test_resampler.py::test_aggregate_series - FutureWarning: The provided callable <function sum at 0x7ffff6331260> is cu...
FAILED tests/test_resampler.py::test_aggregate_series_combinations - FutureWarning: The provided callable <function sum at 0x7ffff6331260> is cu...
FAILED tests/test_resampler.py::test_aggregate_frame_combinations - FutureWarning: The provided callable <function sum at 0x7ffff6331260> is cu...
FAILED tests/test_scalars.py::test_timedelta_construction - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/test_scalars.py::test_timestamp_misc_methods - FutureWarning: 'H' is deprecated and will be removed in a future version, p...
FAILED tests/test_series.py::test_groupby_result - RuntimeError: Expected type '<class 'int'>' but got '<class 'numpy.int64'>'
FAILED tests/test_series.py::test_groupby_result_for_ambiguous_indexes - FutureWarning: The default of observed=False is deprecated and will be chan...
FAILED tests/test_series.py::test_types_groupby_agg - FutureWarning: The provided callable <built-in function sum> is currently u...
FAILED tests/test_series.py::test_types_groupby_aggregate - FutureWarning: The provided callable <built-in function sum> is currently u...
FAILED tests/test_series.py::test_types_window - FutureWarning: The provided callable <built-in function sum> is currently u...
FAILED tests/test_series.py::test_types_agg - FutureWarning: The provided callable <built-in function min> is currently u...
FAILED tests/test_series.py::test_types_aggregate - FutureWarning: The provided callable <built-in function min> is currently u...
FAILED tests/test_series.py::test_series_reindex_like - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/test_timefuncs.py::test_series_dt_accessors - FutureWarning: The behavior of DatetimeProperties.to_pydatetime is deprecat...
FAILED tests/test_timefuncs.py::test_to_timedelta_units - Failed: DID NOT WARN. No warnings of type (<class 'FutureWarning'>,) were e...
FAILED tests/test_windowing.py::test_rolling_aggregate - FutureWarning: The provided callable <function mean at 0x7ffff6332660> is c...
FAILED tests/test_windowing.py::test_rolling_aggregate_series - FutureWarning: The provided callable <function mean at 0x7ffff6332660> is c...
FAILED tests/test_windowing.py::test_expanding_aggregate - FutureWarning: The provided callable <function mean at 0x7ffff6332660> is c...
FAILED tests/test_windowing.py::test_expanding_aggregate_series - FutureWarning: The provided callable <function mean at 0x7ffff6332660> is c...
========= 50 failed, 1014 passed, 14 skipped, 39 deselected in 22.77s ==========</pre>

python313Packages.pgmpy
<pre>adding 'pgmpy/utils/example_models/pigs.bif.gz'
adding 'pgmpy/utils/example_models/sachs.bif.gz'
adding 'pgmpy/utils/example_models/survey.bif.gz'
adding 'pgmpy/utils/example_models/water.bif.gz'
adding 'pgmpy/utils/example_models/win95pts.bif.gz'
adding 'pgmpy-1.0.0.dist-info/licenses/AUTHORS.rst'
adding 'pgmpy-1.0.0.dist-info/licenses/LICENSE'
adding 'pgmpy-1.0.0.dist-info/METADATA'
adding 'pgmpy-1.0.0.dist-info/WHEEL'
adding 'pgmpy-1.0.0.dist-info/top_level.txt'
adding 'pgmpy-1.0.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built pgmpy-1.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pgmpy-1.0.0-py3-none-any.whl
  - pyro-ppl not installed</pre>

python313Packages.pytorch-pfn-extras
<pre>    def state_dict(self) -> Dict[str, Any]:
        self._add_deferred_values()
        state = {}
        try:
            # Save the stats as python scalars in order to avoid
            # different device errors when loading them back
            state = {
>               "_x": float(self._x),
                      ^^^^^^^^^^^^^^
                "_x2": float(self._x2),
                "_n": int(self._n),
            }
E           UserWarning: Converting a tensor with requires_grad=True to a scalar may lead to unexpected behavior.
E           Consider using tensor.detach() first. (Triggered internally at /build/pytorch/torch/csrc/autograd/generated/python_variable_methods.cpp:835.)

pytorch_pfn_extras/reporting.py:360: UserWarning
=========================== short test summary info ============================
FAILED tests/pytorch_pfn_extras_tests/test_reporter.py::test_serialize_tensor_with_grad - UserWarning: Converting a tensor with requires_grad=True to a scalar may lead to unexpected behavior.
Consider using tensor.detach() first. (Triggered internally at /build/pytorch/torch/csrc/autograd/generated/python_variable_methods.cpp:835.)
========= 1 failed, 2018 passed, 65 skipped, 194 deselected in 46.50s ==========</pre>

python313Packages.timm
<pre>                if errno_num != 0:
                    err_msg = os.strerror(errno_num)
                if err_filename is not None:
>                   raise child_exception_type(errno_num, err_msg, err_filename)
E                   torch._inductor.exc.InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
E
E                   Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/subprocess.py:1972: InductorError
=============================== warnings summary ===============================
tests/test_optim.py::test_kron[kron]
  /build/source/timm/optim/kron.py:133: UserWarning: It is highly recommended to have 'opt_einsum' installed for this optimizer.
    warnings.warn("It is highly recommended to have 'opt_einsum' installed for this optimizer.")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_optim.py::test_kron[kron] - torch._inductor.exc.InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
============ 1 failed, 154 passed, 1 warning in 6402.52s (1:46:42) =============</pre>

python313Packages.torchWithCuda
<pre>ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 60209; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 62663; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 62776; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 67371; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 67484; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 78357; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 78470; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 80590; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 80703; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 82998; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 83111; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 85215; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 85328; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 87782; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 87895; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 92490; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000051dc_00000000-6_RowwiseScaledMM.compute_120a.ptx, line 92603; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_120a' as this feature is expected to have substantially reduced performance on some future architectures
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.torchao
<pre>
Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

To execute this test, run the following from the base repo dir:
    python test/dtypes/test_floatx.py TestFloatxTensorCoreAQTTensorImpl.test_to_scaled_tc_floatx_compile_ebits_2_mbits_2_device_cpu

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/dtypes/test_floatx.py::TestFloatxTensorCoreAQTTensorImpl::test_to_scaled_tc_floatx_compile_ebits_3_mbits_2_device_cpu - torch._inductor.exc.InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

To execute this test, run the following from the base repo dir:
    python test/dtypes/test_floatx.py TestFloatxTensorCoreAQTTensorImpl.test_to_scaled_tc_floatx_compile_ebits_3_mbits_2_device_cpu

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
ERROR test/kernel/test_fused_kernels.py
ERROR test/kernel/test_galore_downproj.py
= 49 failed, 620 passed, 2270 skipped, 295 warnings, 2 errors in 219.01s (0:03:39) =</pre>

python313Packages.torcheval
<pre>  /nix/store/342c8djh7c3ifsvdjvj509w56lmwx1sc-python3.13-scikit-learn-1.7.1/lib/python3.13/site-packages/sklearn/metrics/_classification.py:1731: UndefinedMetricWarning: Recall is ill-defined and being set to 0.0 in labels with no true samples. Use `zero_division` parameter to control this behavior.
    _warn_prf(average, modifier, f"{metric.capitalize()} is", result.shape[0])

tests/metrics/classification/test_binned_auprc.py::TestBinaryBinnedAUPRC::test_binned_auprc_class_valid_input
tests/metrics/classification/test_binned_auprc.py::TestBinaryBinnedAUPRC::test_with_randomized_binary_data_getter_single_task
  /build/source/torcheval/metrics/classification/binned_auprc.py:167: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return torch.tensor(result, device=self.device).nan_to_num(nan=0.0)

tests/metrics/classification/test_binned_precision_recall_curve.py::TestMulticlassBinnedPrecisionRecallCurve::test_multiclass_binned_precision_recall_curve_class_base
tests/metrics/classification/test_binned_precision_recall_curve.py::TestMulticlassBinnedPrecisionRecallCurve::test_multiclass_binned_precision_recall_curve_class_invalid_input
  /build/source/torcheval/metrics/classification/binned_precision_recall_curve.py:198: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    else torch.tensor(threshold, device=self.device)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_update_input_shape_different - AssertionError: The values for attribute 'dtype' do not match: torch.float64 != torch.float32.
FAILED tests/metrics/functional/classification/test_auroc.py::TestBinaryAUROC::test_auroc_base - AssertionError: The values for attribute 'dtype' do not match: torch.float64 != torch.float32.
FAILED tests/metrics/window/test_auroc.py::TestWindowedBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute 'dtype' do not match: torch.float64 != torch.float32.
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute 'dtype' do not match: torch.float64 != torch.float32.
====== 4 failed, 429 passed, 10 skipped, 87 warnings in 502.35s (0:08:22) ======</pre>

python313Packages.ultralytics
<pre>WARNING ⚠️ Dataset 'coco8-seg.yaml' images not found, missing path '/nix/store/di3w3m99m898s377ykfjf1pxczh7pj17-python3.13-ultralytics-8.3.174/datasets/coco8-seg/images/val'
============================= slowest 30 durations =============================
1.94s call     tests/test_python.py::test_model_forward
1.15s call     tests/test_python.py::test_utils_benchmarks
0.24s call     tests/test_python.py::test_model_profile
0.02s call     tests/test_python.py::test_nn_modules_conv
0.02s call     tests/test_python.py::test_grayscale[pose-model0-coco8-pose.yaml]
0.01s call     tests/test_python.py::test_nn_modules_block
0.01s call     tests/test_python.py::test_classify_transforms_train[None-0.0-False]
0.01s call     tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.01s call     tests/test_python.py::test_classify_transforms_train[autoaugment-0.0-True]
0.01s call     tests/test_python.py::test_classify_transforms_train[randaugment-0.5-True]

(20 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_python.py::test_grayscale[pose-model0-coco8-pose.yaml] - ConnectionError: ❌  Download failure for https://ultralytics.com/assets/coco8-pose.zip. Environment is not online.
FAILED tests/test_python.py::test_grayscale[obb-model1-dota8.yaml] - ConnectionError: ❌  Download failure for https://ultralytics.com/assets/dota8.zip. Environment is not online.
FAILED tests/test_python.py::test_grayscale[detect-model2-coco8.yaml] - ConnectionError: ❌  Download failure for https://ultralytics.com/assets/coco8.zip. Environment is not online.
FAILED tests/test_python.py::test_grayscale[segment-model4-coco8-seg.yaml] - ConnectionError: ❌  Download failure for https://ultralytics.com/assets/coco8-seg.zip. Environment is not online.
=========== 4 failed, 16 passed, 11 skipped, 40 deselected in 4.58s ============</pre>

vectorcode
<pre> - Adding src/vectorcode/subcommands/query/__init__.py -> vectorcode/subcommands/query/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/__init__.py -> vectorcode/subcommands/query/reranker/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/base.py -> vectorcode/subcommands/query/reranker/base.py
 - Adding src/vectorcode/subcommands/query/reranker/cross_encoder.py -> vectorcode/subcommands/query/reranker/cross_encoder.py
 - Adding src/vectorcode/subcommands/query/reranker/naive.py -> vectorcode/subcommands/query/reranker/naive.py
 - Adding src/vectorcode/subcommands/update.py -> vectorcode/subcommands/update.py
 - Adding src/vectorcode/subcommands/vectorise.py -> vectorcode/subcommands/vectorise.py
 - Adding vectorcode-0.7.7.dist-info/RECORD -> vectorcode-0.7.7.dist-info/RECORD
Successfully built vectorcode-0.7.7-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/vectorcode-0.7.7...OK
Repacking wheel as ./vectorcode-0.7.7-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for vectorcode-0.7.7-py3-none-any.whl
  - wheel<0.46.0 not satisfied by version 0.46.1</pre>
