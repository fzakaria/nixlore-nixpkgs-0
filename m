From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: 2.6.4 -> 2.6.5
Date: Thu, 11 Jun 2026 09:11:38 +0000
Message-ID: <525131.c4678989694@nixpkgs.nixlore.dev>
In-Reply-To: <525131@nixpkgs.nixlore.dev>
References: <525131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525131#issuecomment-4678989694
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525131`
Commit: `e8a84f32879363453bc52c16a8e1025bf26ca8a1`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 1 package failed to build:

- python313Packages.executorch

  :white_check_mark: 49 packages built:

- aider-chat-full
- aider-chat-with-help
- calibre
- convertx
- open-webui
- piper-tts
- python313Packages.daft
- python313Packages.encodec
- python313Packages.fastmri
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.langchain-huggingface
- python313Packages.lightning
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.pyannote-audio
- python313Packages.pytorch-lightning
- python313Packages.sentence-transformers
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.txtai
- whisperx (python313Packages.whisperx)
- python314Packages.encodec
- python314Packages.fastmri
- python314Packages.finetuning-scheduler
- python314Packages.langchain-huggingface
- python314Packages.lightning
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.pyannote-audio
- python314Packages.pytorch-lightning
- python314Packages.sentence-transformers
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.txtai
- python314Packages.whisperx
- tts
- unbook
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- wyoming-piper

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 19 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- open-webui
- python313Packages.daft
- python313Packages.encodec
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.pyannote-audio
- python313Packages.sentence-transformers
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.txtai
- whisperx (python313Packages.whisperx)
- whisper-ctranslate2

  :white_check_mark: 27 packages built:

- calibre
- convertx
- piper-tts
- python313Packages.fastmri
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.lightning
- python313Packages.pytorch-lightning
- python314Packages.encodec
- python314Packages.fastmri
- python314Packages.finetuning-scheduler
- python314Packages.langchain-huggingface
- python314Packages.lightning
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.pyannote-audio
- python314Packages.pytorch-lightning
- python314Packages.sentence-transformers
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.txtai
- python314Packages.whisperx
- unbook
- wyoming-piper

---
### `x86_64-darwin`

  :white_check_mark: 18 packages built:

- python313Packages.encodec
- python313Packages.finetuning-scheduler
- python313Packages.lightning
- python313Packages.pytorch-lightning
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python314Packages.encodec
- python314Packages.finetuning-scheduler
- python314Packages.lightning
- python314Packages.pytorch-lightning
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe

---
### `aarch64-darwin`

  :white_check_mark: 27 packages built:

- python313Packages.encodec
- python313Packages.fastmri
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.lightning
- python313Packages.pyannote-audio
- python313Packages.pytorch-lightning
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- whisperx (python313Packages.whisperx)
- python314Packages.encodec
- python314Packages.fastmri
- python314Packages.finetuning-scheduler
- python314Packages.lightning
- python314Packages.pyannote-audio
- python314Packages.pytorch-lightning
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.whisperx
- tts
- whisper-ctranslate2

---

python313Packages.executorch
<pre>  File &quot;/build/executorch/extension/llm/tokenizers/test/test_python_bindings.py&quot;, line 94, in test_version
    self.assertEqual(pytorch_tokenizers.__version__, &quot;0.1.0&quot;)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 907, in assertEqual
    assertion_func(first, second, msg=msg)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 1273, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
AssertionError: &#x27;1.3.0&#x27; != &#x27;0.1.0&#x27;
- 1.3.0
+ 0.1.0

=========================== short test summary info ============================
FAILED extension/llm/tokenizers/test/test_python_bindings.py::TestPythonBindings::test_version - AssertionError: &#x27;1.3.0&#x27; != &#x27;0.1.0&#x27;
- 1.3.0
+ 0.1.0
==== 1 failed, 1341 passed, 12 skipped, 29 deselected in 883.78s (0:14:43) =====</pre>

---

python313Packages.torchaudio
<pre>test/torchaudio_unittest/transforms/transforms_cpu_test.py::TransformsCPUFloat64Test::test_vad_on_zero_audio_3
test/torchaudio_unittest/transforms/transforms_cpu_test.py::TransformsCPUFloat64Test::test_vad_on_zero_audio_8
  /nix/store/dx9yg7nzhqnpfhlfi1h601j0vdkfxphn-python3.13-torchaudio-2.11.0/lib/python3.13/site-packages/torchaudio/functional/filtering.py:1571: UserWarning: Expected input tensor dimension of 1 for single channel or 2 for multi-channel. Got 3 instead. Batch semantics is not supported. Please refer to https://github.com/pytorch/audio/issues/1348 and https://github.com/pytorch/audio/issues/1468.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/torchaudio_unittest/functional/functional_cpu_test.py::TestFunctionalFloat32::test_lfilter_shape_4 - RuntimeError: illegal immediate parameter (range error)

To execute this test, run the following from the base repo dir:
    python test/torchaudio_unittest/functional/functional_cpu_test.py TestFunctionalFloat32.test_lfilter_shape_4

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/torchaudio_unittest/functional/functional_cpu_test.py::TestFunctionalFloat32::test_lfilter_shape_6 - RuntimeError: illegal immediate parameter (range error)

To execute this test, run the following from the base repo dir:
    python test/torchaudio_unittest/functional/functional_cpu_test.py TestFunctionalFloat32.test_lfilter_shape_6

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
= 2 failed, 2366 passed, 2328 skipped, 122 deselected, 1 xfailed, 1315 warnings in 1256.21s (0:20:56) =</pre>
