From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gumbo: 0.13.2 -> 0.14.1
Date: Thu, 01 Oct 2026 19:34:36 +0000
Message-ID: <558440.c5939068988@nixpkgs.nixlore.dev>
In-Reply-To: <558440@nixpkgs.nixlore.dev>
References: <558440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558440#issuecomment-5939068988
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 558440 -p cbconvert -p cbconvert-gui -p rcu -p scantpaper -p xyce-parallel -p yosys-bluespec`
Commit: [`93e6d68225751966e32d232c5f837a3c23988e4e`](https://github.com/NixOS/nixpkgs/commit/93e6d68225751966e32d232c5f837a3c23988e4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93e6d68225751966e32d232c5f837a3c23988e4e..pull/558440/head))
Merge: [`83fbb4468eca798639531ad382548cedf2793f9f`](https://github.com/NixOS/nixpkgs/commit/83fbb4468eca798639531ad382548cedf2793f9f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/36898615986/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- rcu
- xyce-parallel

  :white_check_mark: 4 packages built:

- cbconvert
- cbconvert-gui
- scantpaper
- yosys-bluespec

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rcu

  :white_check_mark: 4 packages built:

- cbconvert
- cbconvert-gui
- scantpaper
- yosys-bluespec

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yosys-bluespec
