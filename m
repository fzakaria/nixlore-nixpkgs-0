From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-ml-py: 13.590.44 -> 13.590.48
Date: Wed, 28 Jan 2026 18:45:18 +0000
Message-ID: <484778.c3813173706@nixpkgs.nixlore.dev>
In-Reply-To: <484778@nixpkgs.nixlore.dev>
References: <484778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484778#issuecomment-3813173706
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484778 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.nvidia-ml-py.tests.tester-nvmlInit.gpuCheck`
Commit: `e61744a0ca6ab612a69e4166daa0fdbb5834a959`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python313Packages.nvidia-ml-py.tests.tester-nvmlInit.gpuCheck
