From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urllib3-future: 2.25.905 -> 2.25.906
Date: Mon, 09 Nov 2026 20:58:37 +0000
Message-ID: <585654.c6751298940@nixpkgs.nixlore.dev>
In-Reply-To: <585654@nixpkgs.nixlore.dev>
References: <585654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585654#issuecomment-6751298940
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 585654`
Commit: [`2d68548fe2a3e3572a54f2fd5dc491560d5d22dd`](https://github.com/NixOS/nixpkgs/commit/2d68548fe2a3e3572a54f2fd5dc491560d5d22dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d68548fe2a3e3572a54f2fd5dc491560d5d22dd..pull/585654/head))
Merge: [`9c32cb56b8d93bb48b9b318d904c23c8772c0e33`](https://github.com/NixOS/nixpkgs/commit/9c32cb56b8d93bb48b9b318d904c23c8772c0e33)

Triggered by @gaelj (8884632)
Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/42694766663/attempts/1

---
### `x86_64-linux`
:white_check_mark: 12 packages built:

- clockenstein
- gtg
- open-web-calendar
- calendar-cli
- errands
- python313Packages.urllib3-future
- python314Packages.caldav
- python314Packages.niquests
- python314Packages.urllib3-future
- python313Packages.niquests
- python313Packages.caldav
- tests.home-assistant-components.caldav

---
### `aarch64-linux`
:white_check_mark: 12 packages built:

- calendar-cli
- clockenstein
- open-web-calendar
- gtg
- errands
- python313Packages.urllib3-future
- python314Packages.caldav
- python314Packages.niquests
- python314Packages.urllib3-future
- python313Packages.niquests
- python313Packages.caldav
- tests.home-assistant-components.caldav

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- calendar-cli
- python313Packages.caldav
- python314Packages.caldav
:white_check_mark: 4 packages built:

- python313Packages.niquests
- python313Packages.urllib3-future
- python314Packages.niquests
- python314Packages.urllib3-future
