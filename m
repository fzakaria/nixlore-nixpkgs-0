From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rknn-toolkit-lite2: init at 2.5.0
Date: Sun, 11 Oct 2026 09:16:06 +0000
Message-ID: <572744.c6107495383@nixpkgs.nixlore.dev>
In-Reply-To: <572744@nixpkgs.nixlore.dev>
References: <572744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572744#issuecomment-6107495383
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 572744`
Commit: [`1658bfa2fd57b98ff45812d5f9c3c9ec0a73da22`](https://github.com/NixOS/nixpkgs/commit/1658bfa2fd57b98ff45812d5f9c3c9ec0a73da22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1658bfa2fd57b98ff45812d5f9c3c9ec0a73da22..pull/572744/head))
Merge: [`9e104dc39692a32b443b65923ca8614a1c17a7b2`](https://github.com/NixOS/nixpkgs/commit/9e104dc39692a32b443b65923ca8614a1c17a7b2)

Triggered by @tlvince (323761)
Logs: https://github.com/tlvince/nixpkgs-review-gha/actions/runs/38127391135/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/vf9w0inphwa1765fzc8za0fw973rm890-librknnrt-2.3.2
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- librknnrt

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
