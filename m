From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.16.1 -> 2.17.1
Date: Sun, 09 Aug 2026 15:51:24 +0000
Message-ID: <550559.c5232391288@nixpkgs.nixlore.dev>
In-Reply-To: <550559@nixpkgs.nixlore.dev>
References: <550559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550559#issuecomment-5232391288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550559 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.transformer-engine --package python313Packages.transformer-engine --package python313Packages.transformer-engine.tests`
Commit: `0dbed1c37f64000d25d2aa4565e940e03a05d444`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.transformer-engine
- python313Packages.transformer-engine.tests.withCusolvermp
- python313Packages.transformer-engine.tests.withMpi
- python313Packages.transformer-engine.tests.withNvshmem
- python313Packages.transformer-engine.tests.withOutNcclEp
