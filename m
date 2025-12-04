From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geoserver: 2.27.2 -> 2.28.1
Date: Thu, 04 Dec 2025 06:31:01 +0000
Message-ID: <467409.c3610520999@nixpkgs.nixlore.dev>
In-Reply-To: <467409@nixpkgs.nixlore.dev>
References: <467409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467409#issuecomment-3610520999
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467409`
Commit: [`60c783c04b09b57b819619453053bd63efd72e02`](https://github.com/NixOS/nixpkgs/commit/60c783c04b09b57b819619453053bd63efd72e02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60c783c04b09b57b819619453053bd63efd72e02..pull/467409/head))
Merge: [`e941316eaac410ea6abc9061c182832255e7600f`](https://github.com/NixOS/nixpkgs/commit/e941316eaac410ea6abc9061c182832255e7600f)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19919745258

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467409-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/xk7l79q2l5pixkrsrqzgzs31znmpyrcr-geoserver-2.28.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467409-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/1nz58p3ywr7ihbz3d19xpykamv23vmaj-geoserver-2.28.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467409-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/ap77phqhknb66bx9adsmck0mggqygfwh-geoserver-2.28.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467409-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/xbixkkbq9nd3jf5gmpgv02h29fa7afaq-geoserver-2.28.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- geoserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- geoserver

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- geoserver

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- geoserver
