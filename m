From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Mon, 03 Aug 2026 20:10:15 +0000
Message-ID: <548583.c5171191994@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#issuecomment-5171191994
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548583`
Commit: [`9f81afe65ec23831c684889c43d9e77fe82c8139`](https://github.com/NixOS/nixpkgs/commit/9f81afe65ec23831c684889c43d9e77fe82c8139) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f81afe65ec23831c684889c43d9e77fe82c8139..pull/548583/head))
Merge: [`a4b0d77710dafd8b77dc92654d8aa524edde35e0`](https://github.com/NixOS/nixpkgs/commit/a4b0d77710dafd8b77dc92654d8aa524edde35e0)

Triggered by @BatteredBunny (52951851)
Logs: https://github.com/BatteredBunny/nixpkgs-review-gha/actions/runs/30834389313/attempts/1

---
### `x86_64-linux`
:white_check_mark: 12 packages built:

- flowblade
- hikounomizu
- kdePackages.kdenlive
- kdePackages.mlt (qt6Packages.mlt)
- krita
- krita-plugin-gmic
- krita-unwrapped
- mlt
- python313Packages.mlt
- python314Packages.mlt
- shotcut
- synfigstudio

---
### `aarch64-linux`
:white_check_mark: 12 packages built:

- flowblade
- hikounomizu
- kdePackages.kdenlive
- kdePackages.mlt (qt6Packages.mlt)
- krita
- krita-plugin-gmic
- krita-unwrapped
- mlt
- python313Packages.mlt
- python314Packages.mlt
- shotcut
- synfigstudio

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- hikounomizu
- synfigstudio
:white_check_mark: 5 packages built:

- kdePackages.mlt (qt6Packages.mlt)
- mlt
- python313Packages.mlt
- python314Packages.mlt
- shotcut
