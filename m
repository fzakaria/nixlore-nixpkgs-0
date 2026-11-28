From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: coerce CGO_ENABLED to int
Date: Sat, 28 Nov 2026 18:49:22 +0000
Message-ID: <588071.c7244079973@nixpkgs.nixlore.dev>
In-Reply-To: <588071@nixpkgs.nixlore.dev>
References: <588071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588071#issuecomment-7244079973
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 588071`
Commit: [`c8e83706249b1c472e738cf132dfa7b4cb084343`](https://github.com/NixOS/nixpkgs/commit/c8e83706249b1c472e738cf132dfa7b4cb084343) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8e83706249b1c472e738cf132dfa7b4cb084343..pull/588071/head))
Merge: [`53a70c9ba3ef19d1b0474249f4043882cb2abb4d`](https://github.com/NixOS/nixpkgs/commit/53a70c9ba3ef19d1b0474249f4043882cb2abb4d)

Triggered by @RossSmyth (18294397)
Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/46175582038/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- pgschema
:white_check_mark: 15 packages built:

- age-plugin-keystore
- clipse
- bifrost
- clipse-x11
- fleet-orbit
- fleet-desktop
- gh-actions-lock
- lima-additional-guestagents
- matrix-alertmanager-receiver
- nix-graph
- pelican-wings
- proxyt
- tailcat
- lima-full
- colima

---
### `aarch64-linux`
:x: 1 package failed to build:

- pgschema
:white_check_mark: 15 packages built:

- age-plugin-keystore
- clipse
- bifrost
- clipse-x11
- fleet-orbit
- gh-actions-lock
- lima-additional-guestagents
- fleet-desktop
- matrix-alertmanager-receiver
- nix-graph
- pelican-wings
- proxyt
- tailcat
- lima-full
- colima

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 12 packages built:

- age-plugin-keystore
- clipse
- clipse-x11
- colima
- gh-actions-lock
- lima-additional-guestagents
- lima-full
- matrix-alertmanager-receiver
- nix-graph
- pgschema
- proxyt
- tailcat
