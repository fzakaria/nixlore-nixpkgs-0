From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kushview-element: init at 1.2.0
Date: Tue, 20 Oct 2026 12:01:05 +0000
Message-ID: <576361.c6290362283@nixpkgs.nixlore.dev>
In-Reply-To: <576361@nixpkgs.nixlore.dev>
References: <576361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576361#issuecomment-6290362283
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 576361`
Commit: [`ae820976eda066861983c096081532b95c52d788`](https://github.com/NixOS/nixpkgs/commit/ae820976eda066861983c096081532b95c52d788) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae820976eda066861983c096081532b95c52d788..pull/576361/head))
Merge: [`6f017065794b6002b9c5fbebca2f876b667c1c20`](https://github.com/NixOS/nixpkgs/commit/6f017065794b6002b9c5fbebca2f876b667c1c20)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/39417424540/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/271mx4m6lilpb4gaz6fksfan2mx4x6qh-kushview-element-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/zyjwiw3bk6b10n7qw96zzmhxiqiw9bfz-kushview-element-1.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- kushview-element

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- kushview-element

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
