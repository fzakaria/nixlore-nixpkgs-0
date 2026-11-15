From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lib,x}pdf: migrate to by-name
Date: Sun, 15 Nov 2026 16:20:18 +0000
Message-ID: <588634.c6897528289@nixpkgs.nixlore.dev>
In-Reply-To: <588634@nixpkgs.nixlore.dev>
References: <588634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588634#issuecomment-6897528289
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 588634`
Commit: [`61c0fdf1a7ab5e2785004857e2e5d58e074fa52f`](https://github.com/NixOS/nixpkgs/commit/61c0fdf1a7ab5e2785004857e2e5d58e074fa52f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61c0fdf1a7ab5e2785004857e2e5d58e074fa52f..pull/588634/head))
Merge: [`3280adb814561ae388011b4ac3340584eb0664a8`](https://github.com/NixOS/nixpkgs/commit/3280adb814561ae388011b4ac3340584eb0664a8)

Triggered by @sikmir (688044)
Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/43732339743/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- scantpaper
:white_check_mark: 6 packages built:

- pdfdiff
- ocrmypdf
- python314Packages.ocrmypdf
- python313Packages.ocrmypdf
- xpdf
- paperless-ngx

---
### `aarch64-linux`
:x: 1 package failed to build:

- scantpaper
:white_check_mark: 6 packages built:

- pdfdiff
- ocrmypdf
- python314Packages.ocrmypdf
- xpdf
- python313Packages.ocrmypdf
- paperless-ngx

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- ocrmypdf
- paperless-ngx
- python313Packages.ocrmypdf
- python314Packages.ocrmypdf
- xpdf
