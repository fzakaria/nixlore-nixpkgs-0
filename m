From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.triton: 3.8.0 -> 3.9.0; python3Packages.torch: 2.14.1 -> 2.15.0
Date: Thu, 12 Nov 2026 09:23:47 +0000
Message-ID: <584207.c6819780473@nixpkgs.nixlore.dev>
In-Reply-To: <584207@nixpkgs.nixlore.dev>
References: <584207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584207#issuecomment-6819780473
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584207 --package python313Packages.torch --package python3Packages.torch.tests`
Commit: `e93e123201e043e6dacf425969e816d429e2a347`

---
### `x86_64-linux`

  ✅ 7 tests built:

- python3Packages.torch.tests.cpp-extension
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.torchaudio

  ✅ 1 package built:

- python313Packages.torch
