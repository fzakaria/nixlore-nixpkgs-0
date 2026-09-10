From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnx: 1.21.0 -> 1.22.0
Date: Thu, 10 Sep 2026 19:22:35 +0000
Message-ID: <531985.c5624197120@nixpkgs.nixlore.dev>
In-Reply-To: <531985@nixpkgs.nixlore.dev>
References: <531985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531985#issuecomment-5624197120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531985`
Commit: `3318f06243a636ec19bb1eff6858ab5ccd9e8e5a`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 107 packages failed to build:

- adoptopenjdk-icedtea-web
- aider-chat-full
- aider-chat-with-help
- calibre
- calibre-no-speech
- colmapWithCuda
- convertx
- crewai
- docling
- docling-serve
- eyewitness
- firefox-beta-unwrapped
- firefox-devedition-unwrapped
- firefox-esr-unwrapped (firefox-esr-153-unwrapped)
- firefox-unwrapped
- firefoxpwa-unwrapped
- fotema
- frigate
- handy
- icm
- librewolf-unwrapped
- murmure
- open-webui
- paperless-ngx
- piper-tts
- python313Packages.ale-py
- python313Packages.amd-quark
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.clu
- python313Packages.crewai
- python313Packages.daft
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-sonnet
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.edward
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.helium
- python313Packages.keras
- python313Packages.langchain-chroma
- python313Packages.lerobot
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.minari
- python313Packages.mtcnn
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.onnx-asr
- python313Packages.onnxscript
- python313Packages.optuna-dashboard
- python313Packages.pettingzoo
- python313Packages.piper-phonemize
- python313Packages.pytorch-pfn-extras
- python313Packages.retina-face
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.tinygrad
- python313Packages.torchlensmaker
- python313Packages.torchrl
- python313Packages.vmas
- python313Packages.waymax
- python314Packages.amd-quark
- python314Packages.chromadb
- python314Packages.crewai
- python314Packages.daft
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.helium
- python314Packages.langchain-chroma
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.onnx-asr
- python314Packages.onnxscript
- python314Packages.piper-phonemize
- python314Packages.pyopenjtalk-plus
- python314Packages.pytorch-pfn-extras
- python314Packages.tinygrad
- python314Packages.torchlensmaker
- python314Packages.txtai
- rapidraw
- seagoat
- sitespeed-io
- thunderbird-153-unwrapped (thunderbird-esr-unwrapped, thunderbirdPackages.thunderbird-153, thunderbirdPackages.thunderbird-esr)
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- unbook
- voxtype-onnx
- vtk_9_6
- wyoming-piper

  :white_check_mark: 128 packages built:

- adscan
- aitrack
- alpaca
- babeldoc
- colmap
- credsweeper
- crow-translate
- deface
- hieroglyphic
- hns
- hyprwhspr-rs
- ieda
- immich-machine-learning
- kikoplay
- lacus
- libretranslate
- livecaptions
- lms
- maa-assistant-arknights
- maa-cli
- magika
- magika-cli
- markitdown
- markitdown-mcp
- monado
- newelle
- obs-studio-plugins.obs-backgroundremoval
- onnx
- onnxruntime
- openseeface
- opentrack
- owocr
- piper-phonemize
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.chromadb
- python313Packages.credsweeper
- python313Packages.fastembed
- python313Packages.faster-whisper
- python313Packages.gliner
- python313Packages.insightface
- python313Packages.lacuscore
- python313Packages.langchain-huggingface
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.magika
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.minisbd
- python313Packages.mmcv
- python313Packages.onnx
- python313Packages.onnx-ir
- python313Packages.onnxconverter-common
- python313Packages.onnxmltools
- python313Packages.onnxruntime
- python313Packages.onnxruntime-tools
- python313Packages.onnxslim
- python313Packages.optimum-onnx
- python313Packages.pyopenjtalk-plus
- python313Packages.pypasser
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rembg
- python313Packages.sentence-transformers
- python313Packages.sherpa-onnx
- python313Packages.skl2onnx
- python313Packages.speechrecognition
- python313Packages.tami4edgeapi
- python313Packages.tf2onnx
- python313Packages.translatehtml
- python313Packages.txtai
- python313Packages.ultralytics
- python313Packages.unstructured-inference
- python313Packages.whisperx
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.credsweeper
- python314Packages.fastembed
- python314Packages.faster-whisper
- python314Packages.gliner
- python314Packages.insightface
- python314Packages.lacuscore
- python314Packages.langchain-huggingface
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.magika
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.minisbd
- python314Packages.mmcv
- python314Packages.onnx
- python314Packages.onnx-ir
- python314Packages.onnxconverter-common
- python314Packages.onnxmltools
- python314Packages.onnxruntime
- python314Packages.onnxruntime-tools
- python314Packages.onnxslim
- python314Packages.optimum-onnx
- python314Packages.pypasser
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rembg
- python314Packages.sentence-transformers
- python314Packages.sherpa-onnx
- python314Packages.skl2onnx
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python314Packages.translatehtml
- python314Packages.ultralytics
- python314Packages.unstructured-inference
- python314Packages.whisperx
- rabbit-ng
- rclip
- rembg
- rocmPackages.migraphx
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- sherpa-onnx
- tests.home-assistant-components.tami4
- ultralytics
- unstructured-api
- vcmi
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisperx
- wyoming-faster-whisper

---

Error logs: `x86_64-linux`

calibre-no-speech
<pre>    version, status, reason = self._read_status()
                              ~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/http/client.py&quot;, line 304, in _read_status
    line = str(self.fp.readline(_MAXLINE + 1), &quot;iso-8859-1&quot;)
               ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/socket.py&quot;, line 729, in readinto
    return self._sock.recv_into(b)
           ~~~~~~~~~~~~~~~~~~~~^^^
TimeoutError: timed out

Ran 424 tests in 38.1s
OK: 413  FAIL: 0  ERROR: 1  SKIP: 11

Slowest tests:
    24.7s  calibre.db.tests.legacy.LegacyTest.test_legacy_setters
    22.5s  calibre.db.tests.writing.WritingTest.test_one_one
    18.4s  calibre.db.tests.legacy.LegacyTest.test_legacy_adding_books
    18.2s  calibre.db.tests.fts_api.FTSAPITest.test_fts_pool
    18.1s  calibre.db.tests.writing.WritingTest.test_backup</pre>

fotema
<pre> side data contains quality related information from the encoder.\n @code\n u32le quality factor of the compressed frame. Allowed range is between 1 (good) and FF_LAMBDA_MAX (bad).\n u8    picture type\n u8    error count\n u16   reserved\n u64le[error count] sum of squared differences between encoder in and output\n @endcode&quot;] AV_PKT_DATA_QUALITY_STATS = 8 , # [doc = &quot; This side data contains an integer value representing the stream index\n of a \&quot;fallback\&quot; track.  A fallback track indicates an alternate\n track to use when the current track can not be decoded for some reason.\n e.g. no decoder available for codec.&quot;] AV_PKT_DATA_FALLBACK_TRACK = 9 , # [doc = &quot; This side data corresponds to the AVCPBProperties struct.&quot;] AV_PKT_DATA_CPB_PROPERTIES = 10 , # [doc = &quot; Recommends skipping the specified number of samples\n @code\n u32le number of samples to skip from start of this packet\n u32le number of samples to skip from end of this packet\n u8    reason for start skip\n u8    reason for end   skip (0=padding silence, 1=convergence)\n @endcode&quot;] AV_PKT_DATA_SKIP_SAMPLES = 11 , # [doc = &quot; An AV_PKT_DATA_JP_DUALMONO side data packet indicates that\n the packet may contain \&quot;dual mono\&quot; audio specific to Japanese DTV\n and if it is true, recommends only the selected channel to be used.\n @code\n u8    selected channels (0=main/left, 1=sub/right, 2=both)\n @endcode&quot;] AV_PKT_DATA_JP_DUALMONO = 12 , # [doc = &quot; A list of zero terminated key/value strings. There is no end marker for\n the list, so it is required to rely on the side data size to stop.&quot;] AV_PKT_DATA_STRINGS_METADATA = 13 , # [doc = &quot; Subtitle event position\n @code\n u32le x1\n u32le y1\n u32le x2\n u32le y2\n @endcode&quot;] AV_PKT_DATA_SUBTITLE_POSITION = 14 , # [doc = &quot; Data found in BlockAdditional element of matroska container. There is\n no end marker for the data, so it is required to rely on the side data\n size to recognize the end. 8 byte id (as found in BlockAddId) followed\n by data.&quot;] AV_PKT_DATA_MATROSKA_BLOCKADDITIONAL = 15 , # [doc = &quot; The optional first identifier line of a WebVTT cue.&quot;] AV_PKT_DATA_WEBVTT_IDENTIFIER = 16 , # [doc = &quot; The optional settings (rendering instructions) that immediately\n follow the timestamp specifier of a WebVTT cue.&quot;] AV_PKT_DATA_WEBVTT_SETTINGS = 17 , # [doc = &quot; A list of zero terminated key/value strings. There is no end marker for\n the list, so it is required to rely on the side data size to stop. This\n side data includes updated metadata which appeared in the stream.&quot;] AV_PKT_DATA_METADATA_UPDATE = 18 , # [doc = &quot; MPEGTS stream ID as uint8_t, this is required to pass the stream ID\n information from the demuxer to the corresponding muxer.&quot;] AV_PKT_DATA_MPEGTS_STREAM_ID = 19 , # [doc = &quot; Mastering display metadata (based on SMPTE-2086:2014). This metadata\n should be associated with a video stream and contains data in the form\n of the AVMasteringDisplayMetadata struct.&quot;] AV_PKT_DATA_MASTERING_DISPLAY_METADATA = 20 , # [doc = &quot; This side data should be associated with a video stream and corresponds\n to the AVSphericalMapping structure.&quot;] AV_PKT_DATA_SPHERICAL = 21 , # [doc = &quot; Content light level (based on CTA-861.3). This metadata should be\n associated with a video stream and contains data in the form of the\n AVContentLightMetadata struct.&quot;] AV_PKT_DATA_CONTENT_LIGHT_LEVEL = 22 , # [doc = &quot; ATSC A53 Part 4 Closed Captions. This metadata should be associated with\n a video stream. A53 CC bitstream is stored as uint8_t in AVPacketSideData.data.\n The number of bytes of CC data is AVPacketSideData.size.&quot;] AV_PKT_DATA_A53_CC = 23 , # [doc = &quot; This side data is encryption initialization data.\n The format is not part of ABI, use av_encryption_init_info_* methods to\n access.&quot;] AV_PKT_DATA_ENCRYPTION_INIT_INFO = 24 , # [doc = &quot; This side data contains encryption info for how to decrypt the packet.\n The format is not part of ABI, use av_encryption_info_* methods to access.&quot;] AV_PKT_DATA_ENCRYPTION_INFO = 25 , # [doc = &quot; Active Format Description data consisting of a single byte as specified\n in ETSI TS 101 154 using AVActiveFormatDescription enum.&quot;] AV_PKT_DATA_AFD = 26 , # [doc = &quot; Producer Reference Time data corresponding to the AVProducerReferenceTime struct,\n usually exported by some encoders (on demand through the prft flag set in the\n AVCodecContext export_side_data field).&quot;] AV_PKT_DATA_PRFT = 27 , # [doc = &quot; ICC profile data consisting of an opaque octet buffer following the\n format described by ISO 15076-1.&quot;] AV_PKT_DATA_ICC_PROFILE = 28 , # [doc = &quot; DOVI configuration\n ref:\n dolby-vision-bitstreams-within-the-iso-base-media-file-format-v2.1.2, section 2.2\n dolby-vision-bitstreams-in-mpeg-2-transport-stream-multiplex-v1.2, section 3.3\n Tags are stored in struct AVDOVIDecoderConfigurationRecord.&quot;] AV_PKT_DATA_DOVI_CONF = 29 , # [doc = &quot; Timecode which conforms to SMPTE ST 12-1:2014. The data is an array of 4 uint32_t\n where the first uint32_t describes how many (1-3) of the other timecodes are used.\n The timecode format is described in the documentation of av_timecode_get_smpte_from_framenum()\n function in libavutil/timecode.h.&quot;] AV_PKT_DATA_S12M_TIMECODE = 30 , # [doc = &quot; HDR10+ dynamic metadata associated with a video frame. The metadata is in\n the form of the AVDynamicHDRPlus struct and contains\n information for color volume transform - application 4 of\n SMPTE 2094-40:2016 standard.&quot;] AV_PKT_DATA_DYNAMIC_HDR10_PLUS = 31 , # [doc = &quot; IAMF Mix Gain Parameter Data associated with the audio frame. This metadata\n is in the form of the AVIAMFParamDefinition struct and contains information\n defined in sections 3.6.1 and 3.8.1 of the Immersive Audio Model and\n Formats standard.&quot;] AV_PKT_DATA_IAMF_MIX_GAIN_PARAM = 32 , # [doc = &quot; IAMF Demixing Info Parameter Data associated with the audio frame. This\n metadata is in the form of the AVIAMFParamDefinition struct and contains\n information defined in sections 3.6.1 and 3.8.2 of the Immersive Audio Model\n and Formats standard.&quot;] AV_PKT_DATA_IAMF_DEMIXING_INFO_PARAM = 33 , # [doc = &quot; IAMF Recon Gain Info Parameter Data associated with the audio frame. This\n metadata is in the form of the AVIAMFParamDefinition struct and contains\n information defined in sections 3.6.1 and 3.8.3 of the Immersive Audio Model\n and Formats standard.&quot;] AV_PKT_DATA_IAMF_RECON_GAIN_INFO_PARAM = 34 , # [doc = &quot; Ambient viewing environment metadata, as defined by H.274. This metadata\n should be associated with a video stream and contains data in the form\n of the AVAmbientViewingEnvironment struct.&quot;] AV_PKT_DATA_AMBIENT_VIEWING_ENVIRONMENT = 35 , # [doc = &quot; The number of pixels to discard from the top/bottom/left/right border of the\n decoded frame to obtain the sub-rectangle intended for presentation.\n\n @code\n u32le crop_top\n u32le crop_bottom\n u32le crop_left\n u32le crop_right\n @endcode&quot;] AV_PKT_DATA_FRAME_CROPPING = 36 , # [doc = &quot; Raw LCEVC payload data, as a uint8_t array, with NAL emulation\n bytes intact.&quot;] AV_PKT_DATA_LCEVC = 37 , # [doc = &quot; This side data contains information about the reference display width(s)\n and reference viewing distance(s) as well as information about the\n corresponding reference stereo pair(s), i.e., the pair(s) of views to be\n displayed for the viewer&#x27;s left and right eyes on the reference display\n at the reference viewing distance.\n The payload is the AV3DReferenceDisplaysInfo struct defined in\n libavutil/tdrdi.h.&quot;] AV_PKT_DATA_3D_REFERENCE_DISPLAYS = 38 , # [doc = &quot; Contains the last received RTCP SR (Sender Report) information\n in the form of the AVRTCPSenderReport struct.&quot;] AV_PKT_DATA_RTCP_SR = 39 , # [doc = &quot; Extensible image file format metadata. The payload is a buffer containing\n EXIF metadata, starting with either 49 49 2a 00, or 4d 4d 00 2a.&quot;] AV_PKT_DATA_EXIF = 40 , # [doc = &quot; HDR dynamic metadata associated with a video frame. The payload is an\n AVDynamicHDRSmpte2094App5 type and contains information for color volume\n transform as specified in the SMPTE 2094-50 standard.&quot;] AV_PKT_DATA_DYNAMIC_HDR_SMPTE_2094_APP5 = 41 , # [doc = &quot; Dolby Vision enhancement-layer HEVC decoder configuration.\n Parsed from the @c hvcE box in ISOM-based containers or the\n corresponding BlockAdditionMapping in Matroska. The data is a raw\n HEVCDecoderConfigurationRecord as defined in ISO 14496-15.&quot;] AV_PKT_DATA_HEVC_CONF = ...
    |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 --------------------------------------- not covered                                                                                                                                                                                                                                                                   --------------------- not covered
    = note: the matched value is of type `sys::AVPacketSideDataType`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern, a match arm with multiple or-patterns as shown, or multiple match arms
    |
152 ~             AV_PKT_DATA_EXIF =&gt; Type::EXIF,
153 ~             sys::AVPacketSideDataType::AV_PKT_DATA_DYNAMIC_HDR_SMPTE_2094_APP5 | sys::AVPacketSideDataType::AV_PKT_DATA_HEVC_CONF =&gt; todo!(),
    |

   Compiling zbus v5.13.2
Some errors have detailed explanations: E0004, E0425, E0609.
For more information about an error, try `rustc --explain E0004`.
error: could not compile `ffmpeg-next` (lib) due to 14 previous errors
warning: build failed, waiting for other jobs to finish...
[3/4] Merging translations for data/app.fotema.Fotema.desktop
FAILED: [code=101] src/fotema
/nix/store/3qgy8q2j64v2m9jy3a5jmssacbblhd4r-coreutils-9.11/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/dv55qwamlq68hdiprg1v104ymwh1c27r-cargo-1.97.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/fotema src/fotema
ninja: build stopped: subcommand failed.</pre>

python313Packages.daft
<pre>Plugin: 140737302485984, Hook: pytest_sessionfinish
OSError: cannot send (already closed?)
For more information see https://pluggy.readthedocs.io/en/stable/api_reference.html#pluggy.PluggyTeardownRaisedWarning
  config.hook.pytest_sessionfinish(
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py:365: PluggyTeardownRaisedWarning: A plugin raised an exception during an old-style hookwrapper teardown.
Plugin: 140737302485984, Hook: pytest_sessionfinish
OSError: cannot send (already closed?)
For more information see https://pluggy.readthedocs.io/en/stable/api_reference.html#pluggy.PluggyTeardownRaisedWarning
  config.hook.pytest_sessionfinish(
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py:365: PluggyTeardownRaisedWarning: A plugin raised an exception during an old-style hookwrapper teardown.
Plugin: 140737302617056, Hook: pytest_sessionfinish
OSError: cannot send (already closed?)
For more information see https://pluggy.readthedocs.io/en/stable/api_reference.html#pluggy.PluggyTeardownRaisedWarning
  config.hook.pytest_sessionfinish(
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py:365: PluggyTeardownRaisedWarning: A plugin raised an exception during an old-style hookwrapper teardown.
Plugin: 140737302485984, Hook: pytest_sessionfinish
OSError: cannot send (already closed?)
For more information see https://pluggy.readthedocs.io/en/stable/api_reference.html#pluggy.PluggyTeardownRaisedWarning
  config.hook.pytest_sessionfinish(
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages</pre>

python313Packages.docling-slim
<pre>
tests/test_rapid_ocr_model.py: 6 warnings
tests/test_rapid_ocr_lang.py: 9 warnings
  /build/source/docling/models/stages/ocr/rapid_ocr_model.py:437: DeprecationWarning: deprecated
    if self.options.rec_font_path is not None:

tests/test_backend_msword.py::test_heading_levels
tests/test_backend_msword.py::test_add_header_footer
tests/test_backend_msword.py::test_handle_pictures
tests/test_backend_msword.py::test_text_after_drawingml_images
tests/test_backend_msword.py::test_checkbox_detection_and_parsing
tests/test_backend_msword.py::test_textbox_conversion
tests/test_backend_msword.py::test_add_header_footer_first_page_and_regular
  /build/source/docling/backend/msword_backend.py:3042: UserWarning: Skipping external image reference: https://example.com/image.png
    image_data = self._get_image_from_relationship(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_latex/test_basic.py::test_e2e_latex_conversions - AssertionError: Markdown export mismatch for tests/data/latex/sources/2310....
= 1 failed, 1230 passed, 49 skipped, 1 xfailed, 1 xpassed, 9438 warnings in 278.05s (0:04:38) =</pre>

python313Packages.piper-phonemize
<pre>stripping (with command strip and flags -S -p) in /nix/store/s9zmvwd8h99k2q6d8p9im2vvi04q1krg-python3.13-piper-phonemize-2023.11.14-4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/4phqagfiv75wn78sm0m5lf7sc3pbi89x-python3.13-piper-phonemize-2023.11.14-4-dist
checking for references to /build/ in /nix/store/4phqagfiv75wn78sm0m5lf7sc3pbi89x-python3.13-piper-phonemize-2023.11.14-4-dist...
patching script interpreter paths in /nix/store/4phqagfiv75wn78sm0m5lf7sc3pbi89x-python3.13-piper-phonemize-2023.11.14-4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: piper_phonemize
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;piper-phonemize&#x27; derivation has version &#x27;2023.11.14-4&#x27; but .dist-info/METADATA specifies version &#x27;1.2.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.pytorch-pfn-extras
<pre>    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124: in pytest_generate_tests
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:1316: in parametrize
    argnames, parametersets = ParameterSet._for_parametrize(
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/mark/structures.py:202: in _for_parametrize
    warnings.warn(
E   pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
E   Test: tests/pytorch_pfn_extras_tests/dataset_tests/tabular_tests/test_transform.py::test_transform, argvalues type: generator
E   Please convert to a list or tuple.
E   See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
=========================== short test summary info ============================
ERROR tests/pytorch_pfn_extras_tests/dataset_tests/tabular_tests/test_concat.py - pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to param...
ERROR tests/pytorch_pfn_extras_tests/dataset_tests/tabular_tests/test_join.py - pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to param...
ERROR tests/pytorch_pfn_extras_tests/dataset_tests/tabular_tests/test_slice.py - pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to param...
ERROR tests/pytorch_pfn_extras_tests/dataset_tests/tabular_tests/test_tabular_dataset.py::TestTabularDataset - pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to param...
ERROR tests/pytorch_pfn_extras_tests/dataset_tests/tabular_tests/test_transform.py - pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to param...
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
====================== 194 deselected, 5 errors in 5.28s =======================</pre>

python313Packages.tinygrad
<pre>FAILED test/backend/test_multitensor.py::TestMultiTensor::test_backward_sum - sqlite3.OperationalError: database is locked
FAILED test/backend/test_dtype_alu.py::TestDTypeALU::test_uint32 - OperationalError(&#x27;database is locked&#x27;) [single exception in FlakyFailure]
FAILED test/backend/test_dtype.py::TestInt16DType::test_casts_to - sqlite3.OperationalError: database is locked
FAILED test/backend/test_dtype.py::TestImplicitFunctionTypeChange::test_functions - sqlite3.OperationalError: database is locked
FAILED test/backend/test_dtype_alu.py::TestDTypeALU::test_emulated_float16_unary - OperationalError(&#x27;database is locked&#x27;) [single exception in FlakyFailure]
FAILED test/unit/test_call.py::TestCall::test_call_plus - sqlite3.OperationalError: database is locked
FAILED test/backend/test_multitensor.py::TestMultiTensor::test_simple_reduce - OperationalError(&#x27;database is locked&#x27;) [single exception in FlakyFailure]
FAILED test/unit/test_disk_tensor.py::TestDiskTensor::test_assign_slice_from_const - sqlite3.OperationalError: database is locked
FAILED test/unit/test_disk_tensor.py::TestDiskTensor::test_bf16_disk_write_read - sqlite3.OperationalError: database is locked
FAILED test/backend/test_jit.py::TestJit::test_approx_jit_timeout - hypothesis.errors.FlakyFailure: Inconsistent results from replaying a test case!
  last: INTERESTING from OperationalError at /build/source/tinygrad/helpers.py:424
  this: INTERESTING from DeadlineExceeded at /nix/store/hlh9j2dpbasbpfnj8pphgmjbnkcgm5g4-python3.13-hypothesis-6.156.1/lib/python3.13/site-packages/hypothesis/core.py:1041 (2 sub-exceptions)
FAILED test/backend/test_ops.py::TestOps::test_simple_cummax - sqlite3.OperationalError: database is locked
FAILED test/backend/test_multitensor.py::TestShrinkMultiTensorShardedAxis::test_ops - OperationalError(&#x27;database is locked&#x27;) [single exception in FlakyFailure]
ERROR test/backend/test_softmax_fusion.py::TestSoftmaxFusion::test_softmax - sqlite3.OperationalError: database is locked
ERROR test/backend/test_softmax_fusion.py::TestSoftmaxFusion::test_softmax_bw - sqlite3.OperationalError: database is locked
ERROR test/device/test_hcq.py::TestHCQ::test_copy_long - sqlite3.OperationalError: database is locked
ERROR test/device/test_hcq.py::TestHCQ::test_exec_2_kernels_100_times - sqlite3.OperationalError: database is locked
ERROR test/device/test_hcq.py::TestHCQ::test_exec_one_kernel - sqlite3.OperationalError: database is locked
= 447 failed, 3881 passed, 753 skipped, 40 xfailed, 774 warnings, 5 errors in 738.79s (0:12:18) =</pre>

python314Packages.docling-slim
<pre>tests/test_rapid_ocr_model.py: 6 warnings
tests/test_rapid_ocr_lang.py: 9 warnings
  /build/source/docling/models/stages/ocr/rapid_ocr_model.py:437: DeprecationWarning: deprecated
    if self.options.rec_font_path is not None:

tests/test_backend_msword.py::test_add_header_footer
tests/test_backend_msword.py::test_textbox_conversion
tests/test_backend_msword.py::test_add_header_footer_first_page_and_regular
tests/test_backend_msword.py::test_heading_levels
tests/test_backend_msword.py::test_text_after_drawingml_images
tests/test_backend_msword.py::test_checkbox_detection_and_parsing
tests/test_backend_msword.py::test_handle_pictures
  /build/source/docling/backend/msword_backend.py:3042: UserWarning: Skipping external image reference: https://example.com/image.png
    image_data = self._get_image_from_relationship(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_service_client_sdk_unit.py::test_convert_all_returns_iterator_and_yields_before_batch_completion - _queue.Empty
FAILED tests/test_latex/test_basic.py::test_e2e_latex_conversions - AssertionError: Markdown export mismatch for tests/data/latex/sources/2310....
= 2 failed, 1229 passed, 49 skipped, 1 xfailed, 1 xpassed, 9438 warnings in 499.36s (0:08:19) =</pre>

python314Packages.piper-phonemize
<pre>stripping (with command strip and flags -S -p) in /nix/store/69bkcr9q6j2m01arsm9s9ircfaqd86wz-python3.14-piper-phonemize-2023.11.14-4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/kw60380md8l1s0ric02k3ayf8i915dw4-python3.14-piper-phonemize-2023.11.14-4-dist
checking for references to /build/ in /nix/store/kw60380md8l1s0ric02k3ayf8i915dw4-python3.14-piper-phonemize-2023.11.14-4-dist...
patching script interpreter paths in /nix/store/kw60380md8l1s0ric02k3ayf8i915dw4-python3.14-piper-phonemize-2023.11.14-4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: piper_phonemize
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;piper-phonemize&#x27; derivation has version &#x27;2023.11.14-4&#x27; but .dist-info/METADATA specifies version &#x27;1.2.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.pytorch-pfn-extras
<pre>  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at PyObject_Vectorcall+0x39 [0x7ffff790ec49]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x55d [0x7ffff7aac4dd]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2be0a7 [0x7ffff7abe0a7]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x10e8ee [0x7ffff790e8ee]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1ee94e [0x7ffff79ee94e]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xbc [0x7ffff790e4cc]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x48d7 [0x7ffff7ab0857]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2be0a7 [0x7ffff7abe0a7]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x10e8ee [0x7ffff790e8ee]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1ee94e [0x7ffff79ee94e]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at PyObject_Call+0x65 [0x7ffff7910f35]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x4f89 [0x7ffff7ab0f09]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2be0a7 [0x7ffff7abe0a7]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x10e8ee [0x7ffff790e8ee]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1ee94e [0x7ffff79ee94e]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xbc [0x7ffff790e4cc]
  &lt;truncated rest of calls&gt;

Extension modules: google._upb._message, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, yaml._yaml (total: 24)
/nix/store/08l53laxz5d5qqdcvvzjaky80d7jxc0r-pytest-check-hook/nix-support/setup-hook: line 23:   675 Segmentation fault         (core dumped) /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

rapidraw
<pre>    = help: maybe it is overwritten before being read?
    = note: `#[warn(unused_assignments)]` (part of `#[warn(unused)]`) on by default

   Compiling wgpu-core-deps-windows-linux-android v29.0.3
warning: `RapidRAW` (build script) generated 2 warnings
   Compiling pango v0.18.3
   Compiling gdk-pixbuf v0.18.5
   Compiling soup3 v0.5.0
   Compiling gdk v0.18.2
   Compiling gdkx11 v0.18.2
   Compiling image-hdr v0.6.0
   Compiling webkit2gtk v2.0.2
   Compiling tao v0.35.2
   Compiling muda v0.19.1
   Compiling tauri-plugin-single-instance v2.4.2
error: could not compile `RapidRAW` (lib)

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name rapidraw_lib --edition=2024 src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type staticlib --crate-type cdylib --crate-type rlib --emit=dep-info,link -C opt-level=3 -C codegen-units=1 --warn=unexpected_cfgs --check-cfg &#x27;cfg(feature, values(&quot;cargo-clippy&quot;))&#x27; --cfg &#x27;feature=&quot;default&quot;&#x27; --cfg &#x27;feature=&quot;tethering&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;default&quot;, &quot;tethering&quot;))&#x27; -C metadata=88adcc501e692584 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anyhow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libanyhow-4e1ac27b5b60544c.rlib --extern base64=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbase64-13691c4ce99007ef.rlib --extern blake3=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libblake3-83abbb3ae592f5ba.rlib --extern bytemuck=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbytemuck-1bc0a2e88d1723b9.rlib --extern chrono=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libchrono-7d76855f768c7804.rlib --extern fern=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfern-66c1d591316ccac2.rlib --extern filetime=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfiletime-0abb156f97ac5e34.rlib --extern futures=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures-e6eedaac1ece1b6c.rlib --extern futures_util=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures_util-34cf4550cde4f193.rlib --extern fuzzy_matcher=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfuzzy_matcher-946a73bbe9745686.rlib --extern glam=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libglam-386f0a2db3ef4f63.rlib --extern gphoto2=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libgphoto2-8e48ab5ffc7dde33.rlib --extern gtk=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libgtk-04029540f9270478.rlib --extern half=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libhalf-4b72a8e4dab6f7be.rlib --extern hex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libhex-1e87184ea2c19e3a.rlib --extern image=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libimage-0d0f774c21623595.rlib --extern image_hdr=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libimage_hdr-675eee18a31ba9ef.rlib --extern image_hasher=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libimage_hasher-616b76f3df5df41d.rlib --extern imageproc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libimageproc-24485538650c3fae.rlib --extern imgref=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libimgref-1420d9f4467a88ec.rlib --extern jxl_encoder=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libjxl_encoder-9359bb113eb44b3b.rlib --extern jxl_oxide=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libjxl_oxide-dc05eeb6a0827df9.rlib --extern exif=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libexif-76f9d6fd224e942f.rlib --extern libc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibc-d0f02f321f78385c.rlib --extern little_exif=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblittle_exif-a09bc0af323d84e0.rlib --extern log=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblog-aacf72ef1ad2c28f.rlib --extern memmap2=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libmemmap2-3bcc5881c49b155e.rlib --extern mimalloc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libmimalloc-c41257b0d0200c33.rlib --extern mozjpeg_rs=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libmozjpeg_rs-36e1c3c9d6e0cf36.rlib --extern nalgebra=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnalgebra-e28881d093095dc1.rlib --extern ndarray=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libndarray-9d3531d143eb8478.rlib --extern once_cell=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libonce_cell-666542cb53b648c6.rlib --extern ort=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libort-337149f6c67b08d8.rlib --extern os_info=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libos_info-f1fb824dc2fc1b26.rlib --extern pollster=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpollster-cce1c3625bfe77b3.rlib --extern quick_xml=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libquick_xml-52f1debf752f0237.rlib --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-c1903463c3784079.rlib --extern rawler=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librawler-efc890d7610c59fc.rlib --extern rayon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librayon-9e72b077f911fbfe.rlib --extern regex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libregex-8458abe28a9e27bc.rlib --extern reqwest=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libreqwest-91f9450b4374458f.rlib --extern rgb=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librgb-2765eef3ecf11864.rlib --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-762d4fae57ba68bb.rlib --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-02ea4b3592bcad7b.rlib --extern sha2=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsha2-64d9151d2d34180a.rlib --extern sysinfo=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsysinfo-38994ba84ba125f0.rlib --extern tauri=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtauri-0ba472f84793000a.rlib --extern tauri_plugin_dialog=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtauri_plugin_dialog-865284b7d2680835.rlib --extern tauri_plugin_fs=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtauri_plugin_fs-f254a18bea934fbd.rlib --extern tauri_plugin_os=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtauri_plugin_os-04eaebc2c28ec047.rlib --extern tauri_plugin_process=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtauri_plugin_process-c193da9fc14bd86a.rlib --extern tauri_plugin_shell=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtauri_plugin_shell-3646320d8723e0a3.rlib --extern tauri_plugin_single_instance=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtauri_plugin_single_instance-5cb65823d31f2775.rlib --extern tempfile=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtempfile-a045a47afa3306f5.rlib --extern tokenizers=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtokenizers-90c41b5e32f93648.rlib --extern tokio=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtokio-d8c0905e23d4df3f.rlib --extern trash=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtrash-aee2fe97ff40a823.rlib --extern uuid=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libuuid-4661007695988946.rlib --extern walkdir=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwalkdir-1a3777010c644e24.rlib --extern webkit2gtk=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwebkit2gtk-4e245c2f100c6e38.rlib --extern webkit2gtk_nvidia_quirk=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwebkit2gtk_nvidia_quirk-c8d30f8e2bdccc92.rlib --extern webp=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwebp-c3ccbc53b1b26f8a.rlib --extern wgpu=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwgpu-2f833e93356c34c2.rlib -Cforce-frame-pointers=yes -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-35b768e1cebf3c37/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-35b768e1cebf3c37/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/libmimalloc-sys-1c83f9c0347c478c/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/aws-lc-sys-0d9245f4ced43fc1/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-e58e6b7c13b7f735/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/libwebp-sys-3f531b982491d377/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/libwebp-sys-3f531b982491d377/out -L native=/nix/store/z8fjmsmzy3nnra8jyxncaa4drckgfmac-libgphoto2-2.5.34/lib -L native=/nix/store/z8fjmsmzy3nnra8jyxncaa4drckgfmac-libgphoto2-2.5.34/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/iw5kcyxqr3c4w4m2d2yaqxkkis07awr3-at-spi2-core-2.60.6/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/imkw2kilahmpk5c2n0img67wq8ij717v-cairo-1.18.4/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/imkw2kilahmpk5c2n0img67wq8ij717v-cairo-1.18.4/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/9mlc8y3ykj14p4nwadw93g4s8zgw4skn-gdk-pixbuf-2.44.7/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/s17x7bnrq6yxyq7bczn6z0vqscz3dj42-zlib-1.3.2-static/lib -L native=/nix/store/l3p6y554mkxi4vipnnp8809kxj0g1lyv-zlib-1.3.2/lib -L native=/nix/store/9mlc8y3ykj14p4nwadw93g4s8zgw4skn-gdk-pixbuf-2.44.7/lib -L native=/nix/store/imkw2kilahmpk5c2n0img67wq8ij717v-cairo-1.18.4/lib -L native=/nix/store/65582sxlfkllmxwp1l4dwbsfzymzyxry-pango-1.57.1/lib -L native=/nix/store/bn8sa8p2ss2y03iwsyy5w6nlzmfd9avg-harfbuzz-13.2.1/lib -L native=/nix/store/fl089m700c7zxqwgly18jyx0fs4lgbbj-gtk+3-3.24.52/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/65582sxlfkllmxwp1l4dwbsfzymzyxry-pango-1.57.1/lib -L native=/nix/store/bn8sa8p2ss2y03iwsyy5w6nlzmfd9avg-harfbuzz-13.2.1/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/s17x7bnrq6yxyq7bczn6z0vqscz3dj42-zlib-1.3.2-static/lib -L native=/nix/store/l3p6y554mkxi4vipnnp8809kxj0g1lyv-zlib-1.3.2/lib -L native=/nix/store/9mlc8y3ykj14p4nwadw93g4s8zgw4skn-gdk-pixbuf-2.44.7/lib -L native=/nix/store/imkw2kilahmpk5c2n0img67wq8ij717v-cairo-1.18.4/lib -L native=/nix/store/65582sxlfkllmxwp1l4dwbsfzymzyxry-pango-1.57.1/lib -L native=/nix/store/bn8sa8p2ss2y03iwsyy5w6nlzmfd9avg-harfbuzz-13.2.1/lib -L native=/nix/store/fl089m700c7zxqwgly18jyx0fs4lgbbj-gtk+3-3.24.52/lib -L native=/nix/store/iw5kcyxqr3c4w4m2d2yaqxkkis07awr3-at-spi2-core-2.60.6/lib -L native=/nix/store/ffsz4bq4s686mgc6za5fcvgsk83n7jbg-onnxruntime-1.27.1/lib -L native=/nix/store/ffsz4bq4s686mgc6za5fcvgsk83n7jbg-onnxruntime-1.27.1/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/f8dxgv2x140iwmzisq03lbgl74jvhqc7-webkitgtk-2.52.6+abi=4.1/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/l9mf9scx79cnqg6xf9r8yjily48hfd64-libsoup-3.6.6/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/s17x7bnrq6yxyq7bczn6z0vqscz3dj42-zlib-1.3.2-static/lib -L native=/nix/store/l3p6y554mkxi4vipnnp8809kxj0g1lyv-zlib-1.3.2/lib -L native=/nix/store/9mlc8y3ykj14p4nwadw93g4s8zgw4skn-gdk-pixbuf-2.44.7/lib -L native=/nix/store/imkw2kilahmpk5c2n0img67wq8ij717v-cairo-1.18.4/lib -L native=/nix/store/65582sxlfkllmxwp1l4dwbsfzymzyxry-pango-1.57.1/lib -L native=/nix/store/bn8sa8p2ss2y03iwsyy5w6nlzmfd9avg-harfbuzz-13.2.1/lib -L native=/nix/store/fl089m700c7zxqwgly18jyx0fs4lgbbj-gtk+3-3.24.52/lib -L native=/nix/store/iw5kcyxqr3c4w4m2d2yaqxkkis07awr3-at-spi2-core-2.60.6/lib -L native=/nix/store/f8dxgv2x140iwmzisq03lbgl74jvhqc7-webkitgtk-2.52.6+abi=4.1/lib -L native=/nix/store/l9mf9scx79cnqg6xf9r8yjily48hfd64-libsoup-3.6.6/lib -L native=/nix/store/yn8y98bfwgr9jxcrl1x32h04mshpn9wc-dbus-1.16.2-lib/lib -L native=/nix/store/a3hr0l5skscvbkcr7kz3nhi4linz1p71-glib-2.88.3/lib -L native=/nix/store/s17x7bnrq6yxyq7bczn6z0vqscz3dj42-zlib-1.3.2-static/lib -L native=/nix/store/l3p6y554mkxi4vipnnp8809kxj0g1lyv-zlib-1.3.2/lib -L native=/nix/store/9mlc8y3ykj14p4nwadw93g4s8zgw4skn-gdk-pixbuf-2.44.7/lib -L native=/nix/store/imkw2kilahmpk5c2n0img67wq8ij717v-cairo-1.18.4/lib -L native=/nix/store/65582sxlfkllmxwp1l4dwbsfzymzyxry-pango-1.57.1/lib -L native=/nix/store/bn8sa8p2ss2y03iwsyy5w6nlzmfd9avg-harfbuzz-13.2.1/lib -L native=/nix/store/fl089m700c7zxqwgly18jyx0fs4lgbbj-gtk+3-3.24.52/lib --cfg desktop --check-cfg &#x27;cfg(desktop)&#x27; --check-cfg &#x27;cfg(mobile)&#x27; --check-cfg &#x27;cfg(dev)&#x27;` (signal: 9, SIGKILL: kill)
       Error failed to build app: failed to build app</pre>

vtk_9_6
<pre>
  Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
  work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
  usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
  usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
  sdrOsl, usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
  usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
  usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
  geomUtil, glf, hgi, hgiGL, hgiInterop, hd, hdar, hdGp, hdsi, hdSt, hdx,
  hdStorm, hdEmbree, hioOpenEXR, hioAvif, usdImaging, usdImagingGL,
  usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils, usdviewq,
  sdrGlslfx

Call Stack (most recent call first):
  /nix/store/lis3yvv1hkn71ixli5908vq05vyafszj-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
