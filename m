From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: 1.6.5 -> 1.6.5-unstable-2026-07-16
Date: Mon, 20 Jul 2026 08:25:51 +0000
Message-ID: <543470.c5020206056@nixpkgs.nixlore.dev>
In-Reply-To: <543470@nixpkgs.nixlore.dev>
References: <543470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543470#issuecomment-5020206056
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AWildLeon I can't reproduce the build failure, looking at your logs it seems that the gha builder you got exploded and failed

---

## :white_check_mark: `nixpkgs-review` result for [#543470](https://github.com/NixOS/nixpkgs/pull/543470)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543470`
Commit: [`f8daa56f1a239c80dc77192fb9d57d412a5d0813`](https://github.com/NixOS/nixpkgs/commit/f8daa56f1a239c80dc77192fb9d57d412a5d0813) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8daa56f1a239c80dc77192fb9d57d412a5d0813..pull/543470/head))
Merge: [`6425cb50768e5da31df94831c737e2a2fc7da4cc`](https://github.com/NixOS/nixpkgs/commit/6425cb50768e5da31df94831c737e2a2fc7da4cc)

Logs: https://github.com/uku3lig/nixpkgs-review-gha/actions/runs/29725717228/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- vesktop
