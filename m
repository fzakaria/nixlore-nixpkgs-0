From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{cachix-api,cachix,hnix-store-core}: use ram instead of memory
Date: Wed, 21 Oct 2026 08:09:20 +0000
Message-ID: <576428.r5596720594@nixpkgs.nixlore.dev>
In-Reply-To: <576428@nixpkgs.nixlore.dev>
References: <576428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576428#pullrequestreview-5596720594
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576428`
Commit: `36232bdf2f076ba60dce61f7e1912b9b2c3dcde3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- hci
- hercules-ci-agent

  :white_check_mark: 10 packages built:

- cachix
- devenv
- haskellPackages.cachix
- haskellPackages.cachix-api
- haskellPackages.hnix-store-core_0_8_0_0
- haskellPackages.hnix-store-json
- haskellPackages.hnix-store-readonly
- haskellPackages.hnix-store-remote_0_7_0_0
- haskellPackages.hnix-store-tests
- omnix

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
