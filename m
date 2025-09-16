From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Tue, 16 Sep 2025 05:53:34 +0000
Message-ID: <436579.c3295605139@nixpkgs.nixlore.dev>
In-Reply-To: <436579@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#issuecomment-3295605139
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436579`
Commit: `a487db775b2d3a7d604ef9cb4629855d884ca12d`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- local-ai

  :x: 24 packages failed to build:

- deface
- deface.dist
- exo
- exo.dist
- firefox-beta-unwrapped
- firefox-beta-unwrapped.debug
- firefox-beta-unwrapped.symbols
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.debug
- firefox-devedition-unwrapped.symbols
- immich-machine-learning
- immich-machine-learning.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist

  :white_check_mark: 255 packages built:

- adoptopenjdk-icedtea-web
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aitrack
- alpaca
- calibre
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- envision
- firefox-unwrapped
- firefox-unwrapped.debug
- firefox-unwrapped.symbols
- firefoxpwa
- frigate
- gpt2tc
- home-assistant-component-tests.tami4
- ieda
- lacus
- lacus.dist
- librewolf-unwrapped
- librewolf-unwrapped.debug
- livecaptions
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- monado
- newelle
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- open-webui
- open-webui.dist
- openseeface
- opentrack
- owocr
- owocr.dist
- piper-phonemize
- piper-tts
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gliner
- python312Packages.gliner.dist
- python312Packages.gpt-2-simple
- python312Packages.gpt-2-simple.dist
- python312Packages.imgcat
- python312Packages.imgcat.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.magika
- python312Packages.magika.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.rapidocr
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.rapidocr.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.tensorflow (python312Packages.tensorflow-bin, python312Packages.tensorflowWithoutCuda)
- python312Packages.tensorflow.dist (python312Packages.tensorflow-bin.dist, python312Packages.tensorflowWithoutCuda.dist)
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python312Packages.tf-keras
- python312Packages.tf-keras.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.tflearn
- python312Packages.tflearn.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gpt-2-simple
- python313Packages.gpt-2-simple.dist
- python313Packages.imgcat
- python313Packages.imgcat.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow (python313Packages.tensorflow-bin, python313Packages.tensorflowWithoutCuda)
- python313Packages.tensorflow.dist (python313Packages.tensorflow-bin.dist, python313Packages.tensorflowWithoutCuda.dist)
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tensorflowWithCuda
- python313Packages.tensorflowWithCuda.dist
- python313Packages.tf-keras
- python313Packages.tf-keras.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tflearn
- python313Packages.tflearn.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rapidraw
- rembg
- rembg.dist
- seagoat
- seagoat.dist
- sitespeed-io
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.debug (thunderbird-latest-unwrapped.debug, thunderbirdPackages.thunderbird-latest.debug, thunderbirdPackages.thunderbird.debug)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- tts
- tts.dist
- unbook
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist
- witnessme
- witnessme.dist
- wivrn
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

---

Error logs: `x86_64-linux`

deface
<pre>    @     0x7ffff7a4b56f  object_vacall
    @     0x7ffff7a4b7db  PyObject_CallMethodObjArgs
    @     0x7ffff7b570ea  PyImport_ImportModuleLevelObject
    @     0x7ffff7bcf374  _PyEval_EvalFrameDefault
    @     0x7ffff7bd54a7  PyEval_EvalCode
    @     0x7ffff7beabaf  builtin_exec
    @     0x7ffff797bca0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7bc31d9  _PyEval_EvalFrameDefault
    @     0x7ffff7a4e8cd  map_next
    @     0x7ffff7a57ca9  _list_extend
    @     0x7ffff7a582cb  list_vectorcall
    @     0x7ffff7bc38eb  _PyEval_EvalFrameDefault
    @     0x7ffff7bd54a7  PyEval_EvalCode
    @     0x7ffff7bdc62a  run_eval_code_obj
    @     0x7ffff7bdc867  run_mod
    @     0x7ffff7be0330  Py_RunMain
    @     0x7ffff742a4d8  __libc_start_call_main
    @     0x7ffff742a59b  __libc_start_main@GLIBC_2.2.5
    @     0x555555555085  _start
/nix/store/zvwrf6ql8qnjgsbil102zg6dmhi93k0c-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   235 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

firefox-beta-unwrapped
<pre>make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/security/manager/pki&#x27;
/build/mozbuild/srcdirs/firefox-143.0-2c9fc0c1e05f/_virtualenvs/build/bin/python -m mozbuild.action.file_generate /build/firefox-143.0/security/manager/ssl/gen_cert_header.py generate content-signature-local.inc .deps/content-signature-local.inc.pp .deps/content-signature-local.inc.stub /build/firefox-143.0/security/manager/ssl/content-signature-local.pem contentSignatureLocalRoots
/nix/store/y32xiymnwl3dr7r8jx0a76jf2bvg0cm4-clang-wrapper-20.1.8/bin/clang++ -o pkixnss.o -c  -I/build/firefox-143.0/objdir/dist/stl_wrappers -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstack-clash-protection -fstrict-flex-arrays=1 -DNDEBUG -DTRIMMED=1 -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X64 -DNSS_USE_64 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DLINUX2_1 -DLINUX -Dlinux -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_POSIX_SOURCE -DSDB_MEASURE_USE_TEMP_DIR -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNSS_DISABLE_DBM -DNSS_DISABLE_LIBPKIX -DNSS_USE_PKCS5_PBKD2_PARAMS2_ONLY -DSOFTOKEN_USE_PKCS5_PBKD2_PARAMS2_ONLY -I/build/firefox-143.0/security/nss/lib/mozpkix -I/build/firefox-143.0/objdir/security/nss/lib/mozpkix/mozpkix_mozpkix -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/build/firefox-143.0/objdir/dist/include/private/nss -I/build/firefox-143.0/objdir/dist/include/nss -I/build/firefox-143.0/objdir/dist/include -DMOZILLA_CLIENT -include /build/firefox-143.0/objdir/mozilla-config.h -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fomit-frame-pointer -funwind-tables -Wall -Wbitfield-enum-conversion -Wempty-body -Wformat-type-confusion -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtautological-constant-in-range-compare -Wtype-limits -Wno-error=tautological-type-limit-compare -Wunreachable-code -Wunreachable-code-return -Wunused-but-set-parameter -Wno-invalid-offsetof -Wclass-varargs -Wempty-init-stmt -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wno-range-loop-analysis -Wenum-compare-conditional -Wenum-float-conversion -Wno-deprecated-anon-enum-enum-conversion -Wno-deprecated-enum-enum-conversion -Wno-deprecated-this-capture -Wcomma -Wimplicit-fallthrough -Wstring-conversion -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wno-error=atomic-alignment -Wno-error=deprecated-builtins -Wformat -Wformat-security -Wno-psabi -Wthread-safety -Wno-error=builtin-macro-redefined -Wno-vla-cxx-extension -Wno-unknown-warning-option -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss -I/build/firefox-143.0/objdir/dist/include/nss -fno-strict-aliasing -ffp-contract=off  -MD -MP -MF .deps/pkixnss.o.pp   /build/firefox-143.0/security/nss/lib/mozpkix/lib/pkixnss.cpp
/nix/store/y32xiymnwl3dr7r8jx0a76jf2bvg0cm4-clang-wrapper-20.1.8/bin/clang++ -o pkixocsp.o -c  -I/build/firefox-143.0/objdir/dist/stl_wrappers -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstack-clash-protection -fstrict-flex-arrays=1 -DNDEBUG -DTRIMMED=1 -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X64 -DNSS_USE_64 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DLINUX2_1 -DLINUX -Dlinux -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_POSIX_SOURCE -DSDB_MEASURE_USE_TEMP_DIR -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNSS_DISABLE_DBM -DNSS_DISABLE_LIBPKIX -DNSS_USE_PKCS5_PBKD2_PARAMS2_ONLY -DSOFTOKEN_USE_PKCS5_PBKD2_PARAMS2_ONLY -I/build/firefox-143.0/security/nss/lib/mozpkix -I/build/firefox-143.0/objdir/security/nss/lib/mozpkix/mozpkix_mozpkix -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/build/firefox-143.0/objdir/dist/include/private/nss -I/build/firefox-143.0/objdir/dist/include/nss -I/build/firefox-143.0/objdir/dist/include -DMOZILLA_CLIENT -include /build/firefox-143.0/objdir/mozilla-config.h -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fomit-frame-pointer -funwind-tables -Wall -Wbitfield-enum-conversion -Wempty-body -Wformat-type-confusion -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtautological-constant-in-range-compare -Wtype-limits -Wno-error=tautological-type-limit-compare -Wunreachable-code -Wunreachable-code-return -Wunused-but-set-parameter -Wno-invalid-offsetof -Wclass-varargs -Wempty-init-stmt -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wno-range-loop-analysis -Wenum-compare-conditional -Wenum-float-conversion -Wno-deprecated-anon-enum-enum-conversion -Wno-deprecated-enum-enum-conversion -Wno-deprecated-this-capture -Wcomma -Wimplicit-fallthrough -Wstring-conversion -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wno-error=atomic-alignment -Wno-error=deprecated-builtins -Wformat -Wformat-security -Wno-psabi -Wthread-safety -Wno-error=builtin-macro-redefined -Wno-vla-cxx-extension -Wno-unknown-warning-option -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss -I/build/firefox-143.0/objdir/dist/include/nss -fno-strict-aliasing -ffp-contract=off  -MD -MP -MF .deps/pkixocsp.o.pp   /build/firefox-143.0/security/nss/lib/mozpkix/lib/pkixocsp.cpp
/nix/store/y32xiymnwl3dr7r8jx0a76jf2bvg0cm4-clang-wrapper-20.1.8/bin/clang++ -o pkixresult.o -c  -I/build/firefox-143.0/objdir/dist/stl_wrappers -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstack-clash-protection -fstrict-flex-arrays=1 -DNDEBUG -DTRIMMED=1 -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X64 -DNSS_USE_64 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DLINUX2_1 -DLINUX -Dlinux -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_POSIX_SOURCE -DSDB_MEASURE_USE_TEMP_DIR -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNSS_DISABLE_DBM -DNSS_DISABLE_LIBPKIX -DNSS_USE_PKCS5_PBKD2_PARAMS2_ONLY -DSOFTOKEN_USE_PKCS5_PBKD2_PARAMS2_ONLY -I/build/firefox-143.0/security/nss/lib/mozpkix -I/build/firefox-143.0/objdir/security/nss/lib/mozpkix/mozpkix_mozpkix -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/build/firefox-143.0/objdir/dist/include/private/nss -I/build/firefox-143.0/objdir/dist/include/nss -I/build/firefox-143.0/objdir/dist/include -DMOZILLA_CLIENT -include /build/firefox-143.0/objdir/mozilla-config.h -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fomit-frame-pointer -funwind-tables -Wall -Wbitfield-enum-conversion -Wempty-body -Wformat-type-confusion -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtautological-constant-in-range-compare -Wtype-limits -Wno-error=tautological-type-limit-compare -Wunreachable-code -Wunreachable-code-return -Wunused-but-set-parameter -Wno-invalid-offsetof -Wclass-varargs -Wempty-init-stmt -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wno-range-loop-analysis -Wenum-compare-conditional -Wenum-float-conversion -Wno-deprecated-anon-enum-enum-conversion -Wno-deprecated-enum-enum-conversion -Wno-deprecated-this-capture -Wcomma -Wimplicit-fallthrough -Wstring-conversion -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wno-error=atomic-alignment -Wno-error=deprecated-builtins -Wformat -Wformat-security -Wno-psabi -Wthread-safety -Wno-error=builtin-macro-redefined -Wno-vla-cxx-extension -Wno-unknown-warning-option -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss -I/build/firefox-143.0/objdir/dist/include/nss -fno-strict-aliasing -ffp-contract=off  -MD -MP -MF .deps/pkixresult.o.pp   /build/firefox-143.0/security/nss/lib/mozpkix/lib/pkixresult.cpp
/nix/store/y32xiymnwl3dr7r8jx0a76jf2bvg0cm4-clang-wrapper-20.1.8/bin/clang++ -o pkixtime.o -c  -I/build/firefox-143.0/objdir/dist/stl_wrappers -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstack-clash-protection -fstrict-flex-arrays=1 -DNDEBUG -DTRIMMED=1 -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X64 -DNSS_USE_64 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DLINUX2_1 -DLINUX -Dlinux -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_POSIX_SOURCE -DSDB_MEASURE_USE_TEMP_DIR -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNSS_DISABLE_DBM -DNSS_DISABLE_LIBPKIX -DNSS_USE_PKCS5_PBKD2_PARAMS2_ONLY -DSOFTOKEN_USE_PKCS5_PBKD2_PARAMS2_ONLY -I/build/firefox-143.0/security/nss/lib/mozpkix -I/build/firefox-143.0/objdir/security/nss/lib/mozpkix/mozpkix_mozpkix -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/build/firefox-143.0/objdir/dist/include/private/nss -I/build/firefox-143.0/objdir/dist/include/nss -I/build/firefox-143.0/objdir/dist/include -DMOZILLA_CLIENT -include /build/firefox-143.0/objdir/mozilla-config.h -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fomit-frame-pointer -funwind-tables -Wall -Wbitfield-enum-conversion -Wempty-body -Wformat-type-confusion -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtautological-constant-in-range-compare -Wtype-limits -Wno-error=tautological-type-limit-compare -Wunreachable-code -Wunreachable-code-return -Wunused-but-set-parameter -Wno-invalid-offsetof -Wclass-varargs -Wempty-init-stmt -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wno-range-loop-analysis -Wenum-compare-conditional -Wenum-float-conversion -Wno-deprecated-anon-enum-enum-conversion -Wno-deprecated-enum-enum-conversion -Wno-deprecated-this-capture -Wcomma -Wimplicit-fallthrough -Wstring-conversion -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wno-error=atomic-alignment -Wno-error=deprecated-builtins -Wformat -Wformat-security -Wno-psabi -Wthread-safety -Wno-error=builtin-macro-redefined -Wno-vla-cxx-extension -Wno-unknown-warning-option -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss -I/build/firefox-143.0/objdir/dist/include/nss -fno-strict-aliasing -ffp-contract=off  -MD -MP -MF .deps/pkixtime.o.pp   /build/firefox-143.0/security/nss/lib/mozpkix/lib/pkixtime.cpp
/nix/store/y32xiymnwl3dr7r8jx0a76jf2bvg0cm4-clang-wrapper-20.1.8/bin/clang++ -o pkixverify.o -c  -I/build/firefox-143.0/objdir/dist/stl_wrappers -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstack-clash-protection -fstrict-flex-arrays=1 -DNDEBUG -DTRIMMED=1 -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X64 -DNSS_USE_64 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DLINUX2_1 -DLINUX -Dlinux -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_POSIX_SOURCE -DSDB_MEASURE_USE_TEMP_DIR -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNSS_DISABLE_DBM -DNSS_DISABLE_LIBPKIX -DNSS_USE_PKCS5_PBKD2_PARAMS2_ONLY -DSOFTOKEN_USE_PKCS5_PBKD2_PARAMS2_ONLY -I/build/firefox-143.0/security/nss/lib/mozpkix -I/build/firefox-143.0/objdir/security/nss/lib/mozpkix/mozpkix_mozpkix -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/build/firefox-143.0/objdir/dist/include/private/nss -I/build/firefox-143.0/objdir/dist/include/nss -I/build/firefox-143.0/objdir/dist/include -DMOZILLA_CLIENT -include /build/firefox-143.0/objdir/mozilla-config.h -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fomit-frame-pointer -funwind-tables -Wall -Wbitfield-enum-conversion -Wempty-body -Wformat-type-confusion -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtautological-constant-in-range-compare -Wtype-limits -Wno-error=tautological-type-limit-compare -Wunreachable-code -Wunreachable-code-return -Wunused-but-set-parameter -Wno-invalid-offsetof -Wclass-varargs -Wempty-init-stmt -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wno-range-loop-analysis -Wenum-compare-conditional -Wenum-float-conversion -Wno-deprecated-anon-enum-enum-conversion -Wno-deprecated-enum-enum-conversion -Wno-deprecated-this-capture -Wcomma -Wimplicit-fallthrough -Wstring-conversion -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wno-error=atomic-alignment -Wno-error=deprecated-builtins -Wformat -Wformat-security -Wno-psabi -Wthread-safety -Wno-error=builtin-macro-redefined -Wno-vla-cxx-extension -Wno-unknown-warning-option -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss -I/build/firefox-143.0/objdir/dist/include/nss -fno-strict-aliasing -ffp-contract=off  -MD -MP -MF .deps/pkixverify.o.pp   /build/firefox-143.0/security/nss/lib/mozpkix/lib/pkixverify.cpp
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/security/nss/lib/mozpkix/mozpkix_mozpkix&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/security/manager/ssl&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/netwerk/url-classifier&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/parser/html&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/netwerk/protocol/http&#x27;
    Finished `release` profile [optimized] target(s) in 29m 46s
toolkit/library/rust/libgkrust.a
:
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/toolkit/library/rust&#x27;
make[2]: Leaving directory &#x27;/build/firefox-143.0/objdir&#x27;
make[1]: *** [/build/firefox-143.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory &#x27;/build/firefox-143.0/objdir&#x27;
make: *** [/build/firefox-143.0/config/rules.mk:359: default] Error 2</pre>

firefox-devedition-unwrapped
<pre>/build/mozbuild/srcdirs/firefox-143.0-2c9fc0c1e05f/_virtualenvs/build/bin/python -m mozbuild.action.file_generate /build/firefox-143.0/security/manager/ssl/gen_cert_header.py generate content-signature-dev.inc .deps/content-signature-dev.inc.pp .deps/content-signature-dev.inc.stub /build/firefox-143.0/security/manager/ssl/content-signature-stage.pem contentSignatureDevRoots
security/manager/ssl/content-signature-local.inc.stub
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/security/sandbox/common&#x27;
/nix/store/y32xiymnwl3dr7r8jx0a76jf2bvg0cm4-clang-wrapper-20.1.8/bin/clang++ -o pkixverify.o -c  -I/build/firefox-143.0/objdir/dist/stl_wrappers -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstack-clash-protection -fstrict-flex-arrays=1 -DNDEBUG -DTRIMMED=1 -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X64 -DNSS_USE_64 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DLINUX2_1 -DLINUX -Dlinux -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_POSIX_SOURCE -DSDB_MEASURE_USE_TEMP_DIR -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNSS_DISABLE_DBM -DNSS_DISABLE_LIBPKIX -DNSS_USE_PKCS5_PBKD2_PARAMS2_ONLY -DSOFTOKEN_USE_PKCS5_PBKD2_PARAMS2_ONLY -I/build/firefox-143.0/security/nss/lib/mozpkix -I/build/firefox-143.0/objdir/security/nss/lib/mozpkix/mozpkix_mozpkix -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/build/firefox-143.0/objdir/dist/include/private/nss -I/build/firefox-143.0/objdir/dist/include/nss -I/build/firefox-143.0/objdir/dist/include -DMOZILLA_CLIENT -include /build/firefox-143.0/objdir/mozilla-config.h -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fomit-frame-pointer -funwind-tables -Wall -Wbitfield-enum-conversion -Wempty-body -Wformat-type-confusion -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtautological-constant-in-range-compare -Wtype-limits -Wno-error=tautological-type-limit-compare -Wunreachable-code -Wunreachable-code-return -Wunused-but-set-parameter -Wno-invalid-offsetof -Wclass-varargs -Wempty-init-stmt -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wno-range-loop-analysis -Wenum-compare-conditional -Wenum-float-conversion -Wno-deprecated-anon-enum-enum-conversion -Wno-deprecated-enum-enum-conversion -Wno-deprecated-this-capture -Wcomma -Wimplicit-fallthrough -Wstring-conversion -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wno-error=atomic-alignment -Wno-error=deprecated-builtins -Wformat -Wformat-security -Wno-psabi -Wthread-safety -Wno-error=builtin-macro-redefined -Wno-vla-cxx-extension -Wno-unknown-warning-option -I/nix/store/bx2fxpni4aiwxv12ny3wrwdfpzxj0lmw-nspr-4.37-dev/include -I/nix/store/pngm4bn3jvga08p925agad34slrjiczl-nss-3.116-dev/include/nss -I/build/firefox-143.0/objdir/dist/include/nss -fno-strict-aliasing -ffp-contract=off  -MD -MP -MF .deps/pkixverify.o.pp   /build/firefox-143.0/security/nss/lib/mozpkix/lib/pkixverify.cpp
/build/mozbuild/srcdirs/firefox-143.0-2c9fc0c1e05f/_virtualenvs/build/bin/python -m mozbuild.action.file_generate /build/firefox-143.0/security/manager/ssl/gen_cert_header.py generate content-signature-local.inc .deps/content-signature-local.inc.pp .deps/content-signature-local.inc.stub /build/firefox-143.0/security/manager/ssl/content-signature-local.pem contentSignatureLocalRoots
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/security/nss/lib/mozpkix/mozpkix_mozpkix&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/parser/prototype&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/security/sandbox/linux/broker&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/security/manager/ssl&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/netwerk/url-classifier&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/netwerk/protocol/http&#x27;
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/parser/html&#x27;
    Finished `release` profile [optimized] target(s) in 29m 41s
toolkit/library/rust/libgkrust.a
:
make[3]: Leaving directory &#x27;/build/firefox-143.0/objdir/toolkit/library/rust&#x27;
make[2]: Leaving directory &#x27;/build/firefox-143.0/objdir&#x27;
make[1]: *** [/build/firefox-143.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory &#x27;/build/firefox-143.0/objdir&#x27;
make: *** [/build/firefox-143.0/config/rules.mk:359: default] Error 2</pre>

python312Packages.insightface
<pre>    @     0x7ffff799b58a  PyImport_ImportModuleLevelObject
    @     0x7ffff7c17a94  _PyEval_EvalFrameDefault
    @     0x7ffff7c1cd37  PyEval_EvalCode
    @     0x7ffff7c26ec5  builtin_exec
    @     0x7ffff7a4c6a0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7c0c63c  _PyEval_EvalFrameDefault
    @     0x7ffff7a9497f  object_vacall
    @     0x7ffff7af3f4b  PyObject_CallMethodObjArgs
    @     0x7ffff799b58a  PyImport_ImportModuleLevelObject
    @     0x7ffff7a4c6a0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7c0c63c  _PyEval_EvalFrameDefault
    @     0x7ffff7a9497f  object_vacall
    @     0x7ffff7af3f4b  PyObject_CallMethodObjArgs
    @     0x7ffff799aafc  PyImport_ImportModuleLevelObject
    @     0x7ffff7c17a94  _PyEval_EvalFrameDefault
    @     0x7ffff7c1cd37  PyEval_EvalCode
    @     0x7ffff7c26ec5  builtin_exec
    @     0x7ffff7a4c6a0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7c0c63c  _PyEval_EvalFrameDefault
/nix/store/yh80hmcai2p624d6i1yskgh70ws7n170-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   424 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python312Packages.tinygrad
<pre>  File &quot;/nix/store/cddw4yc64jsxh3hjl6h58i3ay0s3vzpj-python3.12-pytest-xdist-3.8.0/lib/python3.12/site-packages/xdist/remote.py&quot;, line 427 in &lt;module&gt;
  File &quot;/nix/store/7j2bnn4zq1sg1kjdbna8vj00wa7b096j-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py&quot;, line 1291 in executetask
  File &quot;/nix/store/7j2bnn4zq1sg1kjdbna8vj00wa7b096j-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py&quot;, line 341 in run
  File &quot;/nix/store/7j2bnn4zq1sg1kjdbna8vj00wa7b096j-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py&quot;, line 411 in _perform_spawn
  File &quot;/nix/store/7j2bnn4zq1sg1kjdbna8vj00wa7b096j-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py&quot;, line 389 in integrate_as_primary_thread
  File &quot;/nix/store/7j2bnn4zq1sg1kjdbna8vj00wa7b096j-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py&quot;, line 1273 in serve
  File &quot;/nix/store/7j2bnn4zq1sg1kjdbna8vj00wa7b096j-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py&quot;, line 1806 in serve
  File &quot;&lt;string&gt;&quot;, line 8 in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1 in &lt;module&gt;

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, PIL._imagingmath, google._upb._message (total: 16)
[gw78] node down: Not properly terminated

maximum crashed workers reached: 64
[gw79] node down: Not properly terminated

maximum crashed workers reached: 64

================== xdist: maximum crashed workers reached: 64 ==================
============================ no tests ran in 20.28s ============================</pre>

python312Packages.ultralytics
<pre>  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wd72j1wywnmmq9bz6zr8g4g6m4hkxzwr-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/1a5mxdmzxc50m7pml6dz3cgijy8qndv7-python3.12-pytest-8.4.1/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, PIL._imaging, yaml._yaml, PIL._imagingft, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, google._upb._message (total: 29)
/nix/store/g39sc31im41rn8zmsa76yrpjiqkxg1sw-pytest-check-hook/nix-support/setup-hook: line 23:   918 Aborted                    (core dumped) /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.insightface
<pre>    @     0x7ffff7bcf374  _PyEval_EvalFrameDefault
    @     0x7ffff7bd54a7  PyEval_EvalCode
    @     0x7ffff7beabaf  builtin_exec
    @     0x7ffff797bca0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7bc31d9  _PyEval_EvalFrameDefault
    @     0x7ffff7a4b56f  object_vacall
    @     0x7ffff7a4b7db  PyObject_CallMethodObjArgs
    @     0x7ffff7b570ea  PyImport_ImportModuleLevelObject
    @     0x7ffff797bca0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7bc31d9  _PyEval_EvalFrameDefault
    @     0x7ffff7a4b56f  object_vacall
    @     0x7ffff7a4b7db  PyObject_CallMethodObjArgs
    @     0x7ffff7b567ad  PyImport_ImportModuleLevelObject
    @     0x7ffff7bcf374  _PyEval_EvalFrameDefault
    @     0x7ffff7bd54a7  PyEval_EvalCode
    @     0x7ffff7beabaf  builtin_exec
    @     0x7ffff797bca0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7bc31d9  _PyEval_EvalFrameDefault
    @     0x7ffff7a4e8cd  map_next
/nix/store/zvwrf6ql8qnjgsbil102zg6dmhi93k0c-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   424 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python313Packages.tinygrad
<pre>  File &quot;/nix/store/0iwqc6pzzdqcxb7csa9b2yxfb8zj0azl-python3.13-pytest-xdist-3.8.0/lib/python3.13/site-packages/xdist/remote.py&quot;, line 427 in &lt;module&gt;
  File &quot;/nix/store/bkrxc2lqa41g5jpwgb3dkh56dssig25c-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 1291 in executetask
  File &quot;/nix/store/bkrxc2lqa41g5jpwgb3dkh56dssig25c-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 341 in run
  File &quot;/nix/store/bkrxc2lqa41g5jpwgb3dkh56dssig25c-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 411 in _perform_spawn
  File &quot;/nix/store/bkrxc2lqa41g5jpwgb3dkh56dssig25c-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 389 in integrate_as_primary_thread
  File &quot;/nix/store/bkrxc2lqa41g5jpwgb3dkh56dssig25c-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 1273 in serve
  File &quot;/nix/store/bkrxc2lqa41g5jpwgb3dkh56dssig25c-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py&quot;, line 1806 in serve
  File &quot;&lt;string&gt;&quot;, line 8 in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1 in &lt;module&gt;

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, PIL._imagingmath, google._upb._message (total: 16)
[gw78] node down: Not properly terminated

maximum crashed workers reached: 64
[gw76] node down: Not properly terminated

maximum crashed workers reached: 64

================== xdist: maximum crashed workers reached: 64 ==================
============================ no tests ran in 19.58s ============================</pre>

python313Packages.ultralytics
<pre>  File &quot;/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, PIL._imaging, yaml._yaml, PIL._imagingft, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, google._upb._message (total: 29)
/nix/store/zycbp85r8hvm2mpdaginn4076bxik62x-pytest-check-hook/nix-support/setup-hook: line 23:   919 Aborted                    (core dumped) /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
