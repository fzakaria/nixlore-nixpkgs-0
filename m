From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.triton: 3.7.1 -> 3.8.0; python3Packages.torch: 2.13.0 -> 2.14.1
Date: Thu, 22 Oct 2026 15:51:44 +0000
Message-ID: <559522.c6345054756@nixpkgs.nixlore.dev>
In-Reply-To: <559522@nixpkgs.nixlore.dev>
References: <559522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559522#issuecomment-6345054756
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559522 --package python3Packages.torch.tests --package python313Packages.torch`
Commit: `64c3bdc00ff718bd4a3e45f720b8c878a0689314`

---
### `x86_64-linux`

  ✅ 6 tests built:

- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.torchaudio
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.tester-compileCpu

  ✅ 1 package built:

- python313Packages.torch

---
### `aarch64-linux`

  ✅ 6 tests built:

- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.torchaudio

  ✅ 1 package built:

- python313Packages.torch

---
### `aarch64-darwin`

  ✅ 6 tests built:

- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.torchaudio
- python3Packages.torch.tests.mnist-example

  ✅ 1 package built:

- python313Packages.torch
