From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ical: 14.3.0 -> 14.3.1
Date: Fri, 23 Oct 2026 19:54:21 +0000
Message-ID: <577678.c6373500288@nixpkgs.nixlore.dev>
In-Reply-To: <577678@nixpkgs.nixlore.dev>
References: <577678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577678#issuecomment-6373500288
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`49eb906`](https://github.com/Defelo/nixpkgs-review-gha/commit/49eb906bd8207a0a80613f963fbd9cc908518754))

Command: `nixpkgs-review pr 577678`
Commit: [`2f88718f028cb94f3ebba623f2297ce46b00993c`](https://github.com/NixOS/nixpkgs/commit/2f88718f028cb94f3ebba623f2297ce46b00993c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f88718f028cb94f3ebba623f2297ce46b00993c..pull/577678/head))
Merge: [`a196767e5ad0183fbe8e9a0798d2f7f9edb4bbd3`](https://github.com/NixOS/nixpkgs/commit/a196767e5ad0183fbe8e9a0798d2f7f9edb4bbd3)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/40013615679/attempts/1

---
### `x86_64-linux`
:white_check_mark: 14 packages built:

- python313Packages.ical
- python313Packages.aioautomower
- python313Packages.gcal-sync
- python313Packages.pyrainbird
- python314Packages.ical
- python314Packages.gcal-sync
- python314Packages.aioautomower
- python314Packages.pyrainbird
- tests.home-assistant-components.husqvarna_automower
- tests.home-assistant-components.local_todo
- tests.home-assistant-components.rainbird
- tests.home-assistant-components.remote_calendar
- tests.home-assistant-components.local_calendar
- tests.home-assistant-components.google

---
### `aarch64-linux`
:white_check_mark: 14 packages built:

- python313Packages.ical
- python313Packages.gcal-sync
- python313Packages.aioautomower
- python313Packages.pyrainbird
- python314Packages.ical
- python314Packages.gcal-sync
- python314Packages.aioautomower
- python314Packages.pyrainbird
- tests.home-assistant-components.google
- tests.home-assistant-components.local_todo
- tests.home-assistant-components.husqvarna_automower
- tests.home-assistant-components.remote_calendar
- tests.home-assistant-components.local_calendar
- tests.home-assistant-components.rainbird

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.aioautomower
- python314Packages.aioautomower
:white_check_mark: 6 packages built:

- python313Packages.gcal-sync
- python313Packages.ical
- python313Packages.pyrainbird
- python314Packages.gcal-sync
- python314Packages.ical
- python314Packages.pyrainbird
