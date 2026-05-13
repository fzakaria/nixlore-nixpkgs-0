From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.14 -> 2.15
Date: Wed, 13 May 2026 17:52:33 +0000
Message-ID: <519564.c4443830281@nixpkgs.nixlore.dev>
In-Reply-To: <519564@nixpkgs.nixlore.dev>
References: <519564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519564#issuecomment-4443830281
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519564 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.transformer-engine --package python314Packages.transformer-engine.tests --package python3Packages.transformer-engine.tests --package python3Packages.transformer-engine`
Commit: `5a9a35ff4863d2672e8ef2812257b400c5d54ed4`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python3Packages.transformer-engine
- python3Packages.transformer-engine.dist (python3Packages.transformer-engine.dist.dist)
- python3Packages.transformer-engine.tests.withCusolvermp
- python3Packages.transformer-engine.tests.withCusolvermp.dist (python3Packages.transformer-engine.tests.withCusolvermp.dist.dist)
- python3Packages.transformer-engine.tests.withMpi
- python3Packages.transformer-engine.tests.withMpi.dist (python3Packages.transformer-engine.tests.withMpi.dist.dist)
- python3Packages.transformer-engine.tests.withNvshmem
- python3Packages.transformer-engine.tests.withNvshmem.dist (python3Packages.transformer-engine.tests.withNvshmem.dist.dist)
