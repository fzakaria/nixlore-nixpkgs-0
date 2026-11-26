From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] or-tools, openroad: fix build with swig 4.5
Date: Thu, 26 Nov 2026 20:34:56 +0000
Message-ID: <592185.c7202852478@nixpkgs.nixlore.dev>
In-Reply-To: <592185@nixpkgs.nixlore.dev>
References: <592185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592185#issuecomment-7202852478
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 592185`
Commit: [`61b803ad4cf17cda3906943aa3182216c8619c30`](https://github.com/NixOS/nixpkgs/commit/61b803ad4cf17cda3906943aa3182216c8619c30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61b803ad4cf17cda3906943aa3182216c8619c30..pull/592185/head))
Merge: [`0edc536466b842ee817e7b6e901a872f8bc79018`](https://github.com/NixOS/nixpkgs/commit/0edc536466b842ee817e7b6e901a872f8bc79018)

Triggered by @gonsolo (2041764)
Logs: https://github.com/gonsolo/nixpkgs-review-gha/actions/runs/45851922159/attempts/3

---
### `x86_64-linux`
:x: 1 package failed to build:

- librelane
:white_check_mark: 7 packages built:

- or-tools
- openroad
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.ortools
- python314Packages.slothy
- slothy

---
### `aarch64-linux`
:x: 1 package failed to build:

- librelane
:white_check_mark: 7 packages built:

- or-tools
- openroad
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.ortools
- slothy
- python314Packages.slothy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- librelane
:white_check_mark: 7 packages built:

- openroad
- or-tools
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.ortools
- python314Packages.slothy
- slothy
