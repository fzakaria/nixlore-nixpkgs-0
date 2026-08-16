From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.17.1 -> 2.18
Date: Sun, 16 Aug 2026 18:26:32 +0000
Message-ID: <552773.c5308993654@nixpkgs.nixlore.dev>
In-Reply-To: <552773@nixpkgs.nixlore.dev>
References: <552773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552773#issuecomment-5308993654
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552773 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.transformer-engine.tests --package python314Packages.transformer-engine --package python313Packages.transformer-engine --package python314Packages.transformer-engine.tests`
Commit: `a4aff3c0db6939dbb2cf6ea4cf1b15a7d4bc708b`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.transformer-engine
- python313Packages.transformer-engine.tests.withCusolvermp
- python313Packages.transformer-engine.tests.withMpi
- python313Packages.transformer-engine.tests.withNvshmem
- python313Packages.transformer-engine.tests.withOutNcclEp
