From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colorlog: 6.9.0 -> 6.10.1
Date: Mon, 20 Oct 2025 06:39:51 +0000
Message-ID: <453705.c3420762866@nixpkgs.nixlore.dev>
In-Reply-To: <453705@nixpkgs.nixlore.dev>
References: <453705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453705#issuecomment-3420762866
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453705`
Commit: `e916df2d972f270b27903245030653f59d617bde`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :x: 67 packages failed to build:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python312Packages.mindsdb-evaluator
- python312Packages.mindsdb-evaluator.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- supergee

  :white_check_mark: 275 packages built:

- alpaca
- calibre
- coolercontrol.coolercontrol-liqctld
- coolercontrol.coolercontrol-liqctld.dist
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- errbot
- errbot.dist
- exo
- exo.dist
- ffmpeg-normalize
- ffmpeg-normalize.dist
- gcovr
- gcovr.dist
- gnomeExtensions.freon
- home-assistant-component-tests.abode
- home-assistant-component-tests.alexa_devices
- home-assistant-component-tests.comelit
- home-assistant-component-tests.isy994
- home-assistant-component-tests.livisi
- home-assistant-component-tests.lupusec
- home-assistant-component-tests.velbus
- home-assistant-component-tests.vodafone_station
- home-assistant-custom-components.midea_ac_lan
- liquidctl (python313Packages.liquidctl)
- liquidctl.dist (python313Packages.liquidctl.dist)
- liquidctl.man (python313Packages.liquidctl.man)
- mcdreforged (python313Packages.mcdreforged)
- mcdreforged.dist (python313Packages.mcdreforged.dist)
- moodle-dl
- moodle-dl.dist
- music-assistant
- music-assistant.dist
- octoprint
- octoprint.dist
- online-judge-template-generator
- online-judge-template-generator.dist
- online-judge-tools (python313Packages.online-judge-tools)
- online-judge-tools.dist (python313Packages.online-judge-tools.dist)
- online-judge-verify-helper (python313Packages.online-judge-verify-helper)
- online-judge-verify-helper.dist (python313Packages.online-judge-verify-helper.dist)
- owocr
- owocr.dist
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aioamazondevices
- python312Packages.aioamazondevices.dist
- python312Packages.aiocomelit
- python312Packages.aiocomelit.dist
- python312Packages.aiofile
- python312Packages.aiofile.dist
- python312Packages.aiomisc
- python312Packages.aiomisc-pytest
- python312Packages.aiomisc-pytest.dist
- python312Packages.aiomisc.dist
- python312Packages.aiormq
- python312Packages.aiormq.dist
- python312Packages.aiovodafone
- python312Packages.aiovodafone.dist
- python312Packages.caio
- python312Packages.caio.dist
- python312Packages.cement
- python312Packages.cement.dist
- python312Packages.chat-downloader
- python312Packages.chat-downloader.dist
- python312Packages.clldutils
- python312Packages.clldutils.dist
- python312Packages.colorlog
- python312Packages.colorlog.dist
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.dask-gateway-server
- python312Packages.dask-gateway-server.dist
- python312Packages.dataprep-ml
- python312Packages.dataprep-ml.dist
- python312Packages.hikari
- python312Packages.hikari-crescent
- python312Packages.hikari-crescent.dist
- python312Packages.hikari.dist
- python312Packages.jaraco-abode
- python312Packages.jaraco-abode.dist
- python312Packages.liquidctl
- python312Packages.liquidctl.dist
- python312Packages.liquidctl.man
- python312Packages.livisi
- python312Packages.livisi.dist
- python312Packages.lupupy
- python312Packages.lupupy.dist
- python312Packages.mcdreforged
- python312Packages.mcdreforged.dist
- python312Packages.midea-local
- python312Packages.midea-local.dist
- python312Packages.misaki
- python312Packages.misaki.dist
- python312Packages.niquests
- python312Packages.niquests.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.nox
- python312Packages.nox.dist
- python312Packages.online-judge-api-client
- python312Packages.online-judge-api-client.dist
- python312Packages.online-judge-tools
- python312Packages.online-judge-tools.dist
- python312Packages.online-judge-verify-helper
- python312Packages.online-judge-verify-helper.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.paddlex
- python312Packages.paddlex.dist
- python312Packages.phonemizer
- python312Packages.phonemizer.dist
- python312Packages.pyenvisalink
- python312Packages.pyenvisalink.dist
- python312Packages.pyisy
- python312Packages.pyisy.dist
- python312Packages.pypca
- python312Packages.pypca.dist
- python312Packages.pysim
- python312Packages.pysim.dist
- python312Packages.rapidocr
- python312Packages.rapidocr.dist
- python312Packages.riscof
- python312Packages.riscof.dist
- python312Packages.riscv-isac
- python312Packages.riscv-isac.dist
- python312Packages.segments
- python312Packages.segments.dist
- python312Packages.type-infer
- python312Packages.type-infer.dist
- python312Packages.urllib3-future
- python312Packages.urllib3-future.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python312Packages.zenlog
- python312Packages.zenlog.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aioamazondevices
- python313Packages.aioamazondevices.dist
- python313Packages.aiocomelit
- python313Packages.aiocomelit.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc-pytest.dist
- python313Packages.aiomisc.dist
- python313Packages.aiormq
- python313Packages.aiormq.dist
- python313Packages.aiovodafone
- python313Packages.aiovodafone.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.cement
- python313Packages.cement.dist
- python313Packages.chat-downloader
- python313Packages.chat-downloader.dist
- python313Packages.clldutils
- python313Packages.clldutils.dist
- python313Packages.colorlog
- python313Packages.colorlog.dist
- python313Packages.dask-gateway-server
- python313Packages.dask-gateway-server.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.hikari
- python313Packages.hikari-crescent
- python313Packages.hikari-crescent.dist
- python313Packages.hikari.dist
- python313Packages.jaraco-abode
- python313Packages.jaraco-abode.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.livisi
- python313Packages.livisi.dist
- python313Packages.lupupy
- python313Packages.lupupy.dist
- python313Packages.midea-local
- python313Packages.midea-local.dist
- python313Packages.misaki
- python313Packages.misaki.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.online-judge-api-client
- python313Packages.online-judge-api-client.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.paddlex
- python313Packages.paddlex.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pyenvisalink
- python313Packages.pyenvisalink.dist
- python313Packages.pyisy
- python313Packages.pyisy.dist
- python313Packages.pypca
- python313Packages.pypca.dist
- python313Packages.pysim
- python313Packages.pysim.dist
- python313Packages.rapidocr
- python313Packages.rapidocr.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.riscof
- python313Packages.riscof.dist
- python313Packages.riscv-isac
- python313Packages.riscv-isac.dist
- python313Packages.segments
- python313Packages.segments.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.zenlog
- python313Packages.zenlog.dist
- radio-active
- radio-active.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- sbomnix
- sbomnix.dist
- sylkserver
- sylkserver.dist
- tts
- tts.dist
- unbook
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- virtnbdbackup
- virtnbdbackup.dist
- vunnel
- vunnel.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- world-serpant-search
- world-serpant-search.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

beets
<pre>SKIPPED [1] test/test_m3ufile.py:119: win32
SKIPPED [1] test/test_m3ufile.py:71: win32
SKIPPED [76] test/test_plugins.py:511: Requires all dependencies to be installed, which we can&#x27;t guarantee in the local environment.
SKIPPED [1] test/test_ui.py:354: not yet implemented
SKIPPED [1] test/test_ui.py:1351: bash-completion script not found
SKIPPED [1] test/test_util.py:128: fs is case sensitive
SKIPPED [1] test/test_util.py:94: unimplemented: #359
XFAIL test/plugins/test_bpd.py::BPDControlTest::test_implements_control
XFAIL test/plugins/test_bpd.py::BPDQueueTest::test_implements_queue
XFAIL test/plugins/test_bpd.py::BPDPlaylistsTest::test_cmd_playlistadd
XFAIL test/plugins/test_bpd.py::BPDDatabaseTest::test_implements_database
XFAIL test/plugins/test_bpd.py::BPDMountsTest::test_implements_mounts
XFAIL test/plugins/test_bpd.py::BPDStickerTest::test_implements_stickers
XFAIL test/plugins/test_bpd.py::BPDConnectionTest::test_tagtypes_mask
XFAIL test/plugins/test_bpd.py::BPDPartitionTest::test_implements_partitions
XFAIL test/plugins/test_bpd.py::BPDDeviceTest::test_implements_devices
XFAIL test/plugins/test_bpd.py::BPDReflectionTest::test_implements_reflection
XFAIL test/plugins/test_bpd.py::BPDPeersTest::test_implements_peers
FAILED test/plugins/test_bpd.py::BPDPlaybackTest::test_cmd_crossfade - _queue.Empty
= 1 failed, 2016 passed, 115 skipped, 14 deselected, 11 xfailed, 75 warnings in 341.08s (0:05:41) =</pre>

python312Packages.mindsdb-evaluator
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mindsdb_evaluator-0.0.18-py3-none-any.whl
Finished creating a wheel...
/build/mindsdb_evaluator-0.0.18/dist /build/mindsdb_evaluator-0.0.18
Unpacking to: unpacked/mindsdb_evaluator-0.0.18...OK
Repacking wheel as ./mindsdb_evaluator-0.0.18-py3-none-any.whl...OK
/build/mindsdb_evaluator-0.0.18
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mindsdb_evaluator-0.0.18-py3-none-any.whl
  - dataprep-ml==0.0.24 not satisfied by version 25.2.3.0
  - scikit-learn==1.5.2 not satisfied by version 1.7.1</pre>
