From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.12 -> 0.11.17
Date: Tue, 30 Jun 2026 06:20:37 +0000
Message-ID: <536891.c4840475428@nixpkgs.nixlore.dev>
In-Reply-To: <536891@nixpkgs.nixlore.dev>
References: <536891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536891#issuecomment-4840475428
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#536891](https://github.com/NixOS/nixpkgs/pull/536891)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 536891`
Commit: [`416ad80f7520cfbe37eab2ac67366d2c5c14d833`](https://github.com/NixOS/nixpkgs/commit/416ad80f7520cfbe37eab2ac67366d2c5c14d833) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/416ad80f7520cfbe37eab2ac67366d2c5c14d833..pull/536891/head))
Merge: [`b1ef316d5314df0b01428ba2dfdae08dd704be36`](https://github.com/NixOS/nixpkgs/commit/b1ef316d5314df0b01428ba2dfdae08dd704be36)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/28422783749

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-536891-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/cydghp0nzjhqnq2xln10jcxa305b5g4w-readest-0.11.17
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-536891-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://eljamm-untrusted.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  eljamm-untrusted.cachix.org-1:SwaioIF3bHK/3aboi29Xe7hAIVuJZsLEd5AGEXSqbLM=
  ' \
  /nix/store/s8bmyixfm87h9m61rkw4cpln9lvcwh7s-readest-0.11.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- readest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- readest
