From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins: fix various plugin builds
Date: Sat, 14 Nov 2026 06:25:46 +0000
Message-ID: <587974.c6873088314@nixpkgs.nixlore.dev>
In-Reply-To: <587974@nixpkgs.nixlore.dev>
References: <587974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587974#issuecomment-6873088314
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 587974`
Commit: [`d1f0e48b932f0ea24551ee371522b73eb0856f7c`](https://github.com/NixOS/nixpkgs/commit/d1f0e48b932f0ea24551ee371522b73eb0856f7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1f0e48b932f0ea24551ee371522b73eb0856f7c..pull/587974/head))
Merge: [`8d1715634c594bcf3b2813dc7fd9837a83a75db6`](https://github.com/NixOS/nixpkgs/commit/8d1715634c594bcf3b2813dc7fd9837a83a75db6)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/43563849125/attempts/2

---
### `x86_64-linux`
:x: 3 packages failed to build:

- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-noise
:white_check_mark: 1 package built:

- obs-studio-plugins.obs-source-switcher

---
### `aarch64-linux`
:x: 3 packages failed to build:

- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-dvd-screensaver
:white_check_mark: 1 package built:

- obs-studio-plugins.obs-source-switcher

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
