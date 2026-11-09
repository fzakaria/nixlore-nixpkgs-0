From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piper-phonemize: fix build with GCC 16
Date: Mon, 09 Nov 2026 12:36:21 +0000
Message-ID: <585423.c6740214415@nixpkgs.nixlore.dev>
In-Reply-To: <585423@nixpkgs.nixlore.dev>
References: <585423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585423#issuecomment-6740214415
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 585423`
Commit: [`45618c669f9f584c1bbaae8056095b255d77ced4`](https://github.com/NixOS/nixpkgs/commit/45618c669f9f584c1bbaae8056095b255d77ced4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45618c669f9f584c1bbaae8056095b255d77ced4..pull/585423/head))
Merge: [`e58176d6cf800739caec95467fbcdcfa7a1a1bb8`](https://github.com/NixOS/nixpkgs/commit/e58176d6cf800739caec95467fbcdcfa7a1a1bb8)

Triggered by @MiniHarinn (52773156)
Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/42617389964/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python314Packages.piper-phonemize
- python313Packages.piper-phonemize
:white_check_mark: 1 package built:

- piper-phonemize

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python314Packages.piper-phonemize
- python313Packages.piper-phonemize
:white_check_mark: 1 package built:

- piper-phonemize

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.piper-phonemize
- python314Packages.piper-phonemize
:white_check_mark: 1 package built:

- piper-phonemize
