From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.slixmpp: 1.17.0 -> 1.18.0
Date: Sat, 28 Nov 2026 23:03:12 +0000
Message-ID: <594621.c7247165677@nixpkgs.nixlore.dev>
In-Reply-To: <594621@nixpkgs.nixlore.dev>
References: <594621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594621#issuecomment-7247165677
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 594621`
Commit: [`ba5e38079df2463e2be68c7b7b98de913aadbce5`](https://github.com/NixOS/nixpkgs/commit/ba5e38079df2463e2be68c7b7b98de913aadbce5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba5e38079df2463e2be68c7b7b98de913aadbce5..pull/594621/head))
Merge: [`9bc3adbe6d5411f7eabbdd9d39069ecd72b501e8`](https://github.com/NixOS/nixpkgs/commit/9bc3adbe6d5411f7eabbdd9d39069ecd72b501e8)

Triggered by @fabaff (116184)
Logs: https://github.com/fabaff/nixpkgs-review-gha/actions/runs/46199095817/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- errbot
- python313Packages.aioharmony
- python314Packages.aioharmony
- tests.home-assistant-components.harmony
:white_check_mark: 8 packages built:

- poezio
- prometheus-xmpp-alerts
- python313Packages.slixmpp
- python313Packages.slixmpp-omemo
- python314Packages.slixmpp
- python314Packages.slixmpp-omemo
- python313Packages.gekitchen
- python314Packages.gekitchen

---
### `aarch64-linux`
:x: 3 packages failed to build:

- python314Packages.aioharmony
- python313Packages.aioharmony
- tests.home-assistant-components.harmony
:white_check_mark: 9 packages built:

- errbot
- poezio
- prometheus-xmpp-alerts
- python313Packages.gekitchen
- python313Packages.slixmpp-omemo
- python314Packages.gekitchen
- python314Packages.slixmpp
- python314Packages.slixmpp-omemo
- python313Packages.slixmpp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.aioharmony
- python314Packages.aioharmony
:white_check_mark: 8 packages built:

- poezio
- prometheus-xmpp-alerts
- python313Packages.gekitchen
- python313Packages.slixmpp
- python313Packages.slixmpp-omemo
- python314Packages.gekitchen
- python314Packages.slixmpp
- python314Packages.slixmpp-omemo
