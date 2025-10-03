From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch from --replace to --replace-fail
Date: Fri, 03 Oct 2025 16:51:08 +0000
Message-ID: <448078.c3366436210@nixpkgs.nixlore.dev>
In-Reply-To: <448078@nixpkgs.nixlore.dev>
References: <448078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448078#issuecomment-3366436210
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448078`
Commit: [`2b52a0a1ab2399a66a432dd535398ac96423e9c7`](https://github.com/NixOS/nixpkgs/commit/2b52a0a1ab2399a66a432dd535398ac96423e9c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b52a0a1ab2399a66a432dd535398ac96423e9c7..pull/448078/head))
Merge: [`83a6dc2f8f4387a5d29d43633eb8420079e0dcca`](https://github.com/NixOS/nixpkgs/commit/83a6dc2f8f4387a5d29d43633eb8420079e0dcca)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/18226407115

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
