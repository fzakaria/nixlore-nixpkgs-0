From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: 2.6.4 -> 2.6.5
Date: Fri, 12 Jun 2026 07:57:44 +0000
Message-ID: <525131.c4688915128@nixpkgs.nixlore.dev>
In-Reply-To: <525131@nixpkgs.nixlore.dev>
References: <525131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525131#issuecomment-4688915128
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525131`
Commit: `22182e936fb585febe84817bfb1736a3aac3376d`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 52 packages built:

- aider-chat-full
- aider-chat-with-help
- calibre
- convertx
- open-webui
- piper-tts
- python313Packages.daft
- python313Packages.encodec
- python313Packages.executorch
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
- python313Packages.torchmd-net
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
- python314Packages.torchmd-net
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

  :white_check_mark: 29 packages built:

- calibre
- convertx
- piper-tts
- python313Packages.fastmri
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.lightning
- python313Packages.pytorch-lightning
- python313Packages.torchmd-net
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
- python314Packages.torchmd-net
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

  :white_check_mark: 29 packages built:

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
- python313Packages.torchmd-net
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
- python314Packages.torchmd-net
- python314Packages.whisperx
- tts
- whisper-ctranslate2

---

python313Packages.torchaudio
<pre>test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat32::test_Spectrogram_return_complex
test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat64::test_Spectrogram_return_complex
  /nix/store/6nv2zgwz573v1ma15qk2xxypwpb2gfqi-python3.13-torchaudio-2.11.0/lib/python3.13/site-packages/torchaudio/transforms/_transforms.py:95: UserWarning: `return_complex` argument is now deprecated and is not effective.`torchaudio.transforms.Spectrogram(power=None)` always returns a tensor with complex dtype. Please remove the argument in the function call.
    warnings.warn(

test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat32::test_InverseSpectrogram
test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat64::test_InverseSpectrogram
  /nix/store/jkfslywsj825ccrpswmvrivvrp6lhk3p-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/jit/_recursive.py:442: UserWarning: &#x27;power&#x27; was found in ScriptModule constants, but was not actually set in __init__. Consider removing it.
    concrete_type_builder = infer_concrete_type_builder(nn_module)

test/torchaudio_unittest/transforms/transforms_cpu_test.py::TransformsCPUFloat32Test::test_vad_on_zero_audio_3
test/torchaudio_unittest/transforms/transforms_cpu_test.py::TransformsCPUFloat32Test::test_vad_on_zero_audio_8
test/torchaudio_unittest/transforms/transforms_cpu_test.py::TransformsCPUFloat64Test::test_vad_on_zero_audio_3
test/torchaudio_unittest/transforms/transforms_cpu_test.py::TransformsCPUFloat64Test::test_vad_on_zero_audio_8
  /nix/store/6nv2zgwz573v1ma15qk2xxypwpb2gfqi-python3.13-torchaudio-2.11.0/lib/python3.13/site-packages/torchaudio/functional/filtering.py:1571: UserWarning: Expected input tensor dimension of 1 for single channel or 2 for multi-channel. Got 3 instead. Batch semantics is not supported. Please refer to https://github.com/pytorch/audio/issues/1348 and https://github.com/pytorch/audio/issues/1468.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
= 2364 passed, 2324 skipped, 130 deselected, 1 xfailed, 1315 warnings in 1224.95s (0:20:24) =
/nix/store/kha5bgkvhg5m6v5z27g42hzr47s65gps-pytest-check-hook/nix-support/setup-hook: line 23:   586 Bus error                  (core dumped) /nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
