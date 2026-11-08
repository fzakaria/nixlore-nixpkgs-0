From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] python3Packages.openusd: 25.05.01 -> 26.11.1
Date: Sun, 08 Nov 2026 17:07:52 +0000
Message-ID: <584455.c6724455972@nixpkgs.nixlore.dev>
In-Reply-To: <584455@nixpkgs.nixlore.dev>
References: <584455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584455#issuecomment-6724455972
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584455`
Commit: `e5cf50ee4190e3d201ca898897b9fb0ffe2944c9`

---
### `x86_64-linux`

  ✅ 10 packages built:

- blender
- blendfarm
- exhibit
- f3d
- openusd
- python313Packages.f3d
- python313Packages.openusd
- python314Packages.f3d
- python314Packages.openusd
- vtk_9_6

---
Run with `--max-jobs 1 --cores 2`. On aarch64-linux, b6cdd316 (same tree except for the order of blender's `postPatch` fragments) built 9 packages; blendfarm failed only because of a NuGet mutex error in the unsandboxed review environment, and it builds here.

This review was run and this comment posted by Claude Code (claude-opus-5-5) on my behalf.
