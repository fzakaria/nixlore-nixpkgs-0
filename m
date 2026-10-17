From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: enable strictDeps / structuredAttrs in various runCommand
Date: Sat, 17 Oct 2026 17:09:39 +0000
Message-ID: <575325.c6237294158@nixpkgs.nixlore.dev>
In-Reply-To: <575325@nixpkgs.nixlore.dev>
References: <575325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575325#issuecomment-6237294158
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575325 --package tests.importCargoLock`
Commit: `3acec4a989da3291fe891bcf686f0818fbc4e3a4`

---
### `x86_64-linux`

  ✅ 10 packages built:

- tests.importCargoLock.basic
- tests.importCargoLock.gitDependencyWorkspaceInheritance
- tests.importCargoLock.gitDependency
- tests.importCargoLock.gitDependencyTag
- tests.importCargoLock.v1
- tests.importCargoLock.gitDependencyRev
- tests.importCargoLock.maturin
- tests.importCargoLock.gitDependencyBranch
- tests.importCargoLock.gitDependencyRevNonWorkspaceNestedCrate
- tests.importCargoLock.basicDynamic
