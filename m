From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbird: 0.77.1 -> 0.78.1, netbird-dashboard: 2.91.1 -> 2.92.0
Date: Fri, 04 Sep 2026 08:09:03 +0000
Message-ID: <559770.c5537623873@nixpkgs.nixlore.dev>
In-Reply-To: <559770@nixpkgs.nixlore.dev>
References: <559770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559770#issuecomment-5537623873
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 559770`
Commit: [`f2777250997051cb2e641929c147e0709a6775c2`](https://github.com/NixOS/nixpkgs/commit/f2777250997051cb2e641929c147e0709a6775c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2777250997051cb2e641929c147e0709a6775c2..pull/559770/head))
Merge: [`e22970932b9bab5490a682218861528c826bb04a`](https://github.com/NixOS/nixpkgs/commit/e22970932b9bab5490a682218861528c826bb04a)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/33850907144/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 9 packages built:

- netbird
- netbird-combined
- netbird-dashboard
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-ui
- netbird-upload

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 9 packages built:

- netbird
- netbird-combined
- netbird-dashboard
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-ui
- netbird-upload

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- netbird-dashboard

  :white_check_mark: 7 packages built:

- netbird
- netbird-combined
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-upload
