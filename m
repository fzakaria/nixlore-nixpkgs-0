From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxytunnel: init at 1.12.3
Date: Fri, 20 Mar 2026 22:19:16 +0000
Message-ID: <501526.c4101235022@nixpkgs.nixlore.dev>
In-Reply-To: <501526@nixpkgs.nixlore.dev>
References: <501526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501526#issuecomment-4101235022
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501526`
Commit: [`b0d2f0b30a2a4223c25ad53579864bc0113e7079`](https://github.com/NixOS/nixpkgs/commit/b0d2f0b30a2a4223c25ad53579864bc0113e7079) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0d2f0b30a2a4223c25ad53579864bc0113e7079..pull/501526/head))
Merge: [`d7ff111cc13ac56e8e940ca7b0b8539444e5b6ce`](https://github.com/NixOS/nixpkgs/commit/d7ff111cc13ac56e8e940ca7b0b8539444e5b6ce)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/23364700136

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501526-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/s4i8xwfar04gqiikz7lk6ni8vvm8v3yc-proxytunnel-1.12.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501526-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/yrigl6y5kxjgk1b1w6ngxhh2dd4z7shp-proxytunnel-1.12.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501526-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/z937ij16afm5inssm0d0g71ap7gvyndc-proxytunnel-1.12.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501526-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/fihp4m222140znbk2p2w616wn7savysw-proxytunnel-1.12.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proxytunnel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proxytunnel

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- proxytunnel

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- proxytunnel
