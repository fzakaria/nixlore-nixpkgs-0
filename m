From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.10.0 -> 2.11.0
Date: Fri, 27 Mar 2026 21:20:38 +0000
Message-ID: <502810.c4145341942@nixpkgs.nixlore.dev>
In-Reply-To: <502810@nixpkgs.nixlore.dev>
References: <502810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502810#issuecomment-4145341942
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502810 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.torch.tests.tester-cudaAvailable.gpuCheck --package python314Packages.torchaudio.gpuCheck --package python313Packages.torch.tests.tester-compileCpu.gpuCheck --package python313Packages.torch.tests.tester-compileCuda.gpuCheck --package python314Packages.torch.tests.tester-compileCpu.gpuCheck --package python314Packages.torch.tests.tester-cudaAvailable.gpuCheck --package python3Packages.torchaudio.gpuCheck --package python314Packages.torch.tests.tester-compileCuda.gpuCheck`
Commit: `fa76b01583b65d0e1c5135516c0514b4950e3d9e`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.torch.tests.tester-compileCpu.gpuCheck
- python313Packages.torch.tests.tester-compileCuda.gpuCheck
- python313Packages.torch.tests.tester-cudaAvailable.gpuCheck
- python314Packages.torchaudio.gpuCheck
- python314Packages.torchaudio.gpuCheck.dist (python314Packages.torchaudio.gpuCheck.dist.dist)
- python3Packages.torchaudio.gpuCheck
- python3Packages.torchaudio.gpuCheck.dist (python3Packages.torchaudio.gpuCheck.dist.dist)
