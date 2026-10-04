From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: fix missing `cudaPackages.cuda_crt` dependency
Date: Sun, 04 Oct 2026 11:53:27 +0000
Message-ID: <566305.c5979647747@nixpkgs.nixlore.dev>
In-Reply-To: <566305@nixpkgs.nixlore.dev>
References: <566305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566305#issuecomment-5979647747
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566305 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.bitsandbytes`
Commit: `874e644f78951f4247d9ba85bee1bfe47335b43c`

---
### `x86_64-linux`

  ✅ 1 package built:

- python3Packages.bitsandbytes
