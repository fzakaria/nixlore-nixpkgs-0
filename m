From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Sun, 12 Oct 2025 12:42:01 +0000
Message-ID: <448901.c3394330315@nixpkgs.nixlore.dev>
In-Reply-To: <448901@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#issuecomment-3394330315
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448901`
Commit: [`a75588c6c505e6dc71b40154286f13601218ab0d`](https://github.com/NixOS/nixpkgs/commit/a75588c6c505e6dc71b40154286f13601218ab0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a75588c6c505e6dc71b40154286f13601218ab0d..pull/448901/head))
Merge: [`6eacc92ec373d6fae664253ee6296c9d5ba12213`](https://github.com/NixOS/nixpkgs/commit/6eacc92ec373d6fae664253ee6296c9d5ba12213)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/18443794715

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448901-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/qki5md78nvvi0hmywxwq7f2rwyl3fr2i-atuin-desktop-0.1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448901-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/lk5a4jlfmgvm4q0951w48a6i3xiqmmsm-atuin-desktop-0.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
