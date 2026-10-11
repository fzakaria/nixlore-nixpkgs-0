From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Sun, 11 Oct 2026 22:00:55 +0000
Message-ID: <526691.c6114291907@nixpkgs.nixlore.dev>
In-Reply-To: <526691@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#issuecomment-6114291907
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526691 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `14d324a45458be1c23bd87692e217f59de4939fe`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- python313Packages.vllm
- vllm
- python314Packages.vllm
- python313Packages.kserve
- python314Packages.kserve
- python313Packages.torchrl

  ✅ 2 packages built:

- python314Packages.flashinfer-python
- python313Packages.flashinfer-python
