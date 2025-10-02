From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch from --replace to --replace-fail
Date: Thu, 02 Oct 2025 22:42:28 +0000
Message-ID: <448078.c3363476880@nixpkgs.nixlore.dev>
In-Reply-To: <448078@nixpkgs.nixlore.dev>
References: <448078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448078#issuecomment-3363476880
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448078`
Commit: [`a49795855fe6dca3533dcf6cace6da2dbfcbcd8b`](https://github.com/NixOS/nixpkgs/commit/a49795855fe6dca3533dcf6cace6da2dbfcbcd8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a49795855fe6dca3533dcf6cace6da2dbfcbcd8b..pull/448078/head))
Merge: [`0382f8b4e2817db4d4de500f078af263811f11fd`](https://github.com/NixOS/nixpkgs/commit/0382f8b4e2817db4d4de500f078af263811f11fd)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/18205902738

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- phylophlan
- phylophlan.dist

  :white_check_mark: 19 packages built:

- ardour_7
- bitwig-studio (bitwig-studio5)
- bitwig-studio4
- bitwig-studio5-unwrapped
- blackfire
- blast
- carla
- codecserver
- digiham
- lmms
- miniaudicle
- openwebrx
- openwebrx.dist
- python312Packages.pydigiham
- python312Packages.pydigiham.dist
- python313Packages.pydigiham
- python313Packages.pydigiham.dist
- tuxtype
- zrythm

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- ardour_7
- blackfire
- blast
- carla
- codecserver
- digiham
- miniaudicle
- openwebrx
- openwebrx.dist
- python312Packages.pydigiham
- python312Packages.pydigiham.dist
- python313Packages.pydigiham
- python313Packages.pydigiham.dist
- tuxtype
- zrythm

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- blackfire

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- blackfire
