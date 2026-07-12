From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Sun, 12 Jul 2026 14:09:05 +0000
Message-ID: <541022.c4951475375@nixpkgs.nixlore.dev>
In-Reply-To: <541022@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#issuecomment-4951475375
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541022`
Commit: [`9048654c6c1af7c8729d55a8c70d36b500453141`](https://github.com/NixOS/nixpkgs/commit/9048654c6c1af7c8729d55a8c70d36b500453141) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9048654c6c1af7c8729d55a8c70d36b500453141..pull/541022/head))
Merge: [`b1c992be6833c4e1db790cf91a8e4892c0ba81c0`](https://github.com/NixOS/nixpkgs/commit/b1c992be6833c4e1db790cf91a8e4892c0ba81c0)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/29192148881/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- diffoscope
:white_check_mark: 7 packages built:

- androguard
- apkleaks
- fdroidserver
- jadx
- python313Packages.mwclient
- python314Packages.mwclient
- quark-engine

---
### `aarch64-linux`
:x: 1 package failed to build:

- diffoscope
:white_check_mark: 7 packages built:

- androguard
- apkleaks
- fdroidserver
- jadx
- python313Packages.mwclient
- python314Packages.mwclient
- quark-engine

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- apkleaks
- diffoscope
- jadx
- quark-engine
:white_check_mark: 4 packages built:

- androguard
- fdroidserver
- python313Packages.mwclient
- python314Packages.mwclient
