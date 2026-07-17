From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: 0.82 -> 0.84
Date: Fri, 17 Jul 2026 07:02:58 +0000
Message-ID: <542717.c4999959975@nixpkgs.nixlore.dev>
In-Reply-To: <542717@nixpkgs.nixlore.dev>
References: <542717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542717#issuecomment-4999959975
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 542717`
Commit: [`6bcd1825a979a7726b001c981f55bddacac14d4c`](https://github.com/NixOS/nixpkgs/commit/6bcd1825a979a7726b001c981f55bddacac14d4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bcd1825a979a7726b001c981f55bddacac14d4c..pull/542717/head))
Merge: [`5cb996264c16038d0935a4c876de719ceceafa95`](https://github.com/NixOS/nixpkgs/commit/5cb996264c16038d0935a4c876de719ceceafa95)

Triggered by @fgaz (8182846)
Logs: https://github.com/fgaz/nixpkgs-review-gha/actions/runs/29561582869/attempts/1

---
### `x86_64-linux`
:x: 5 packages failed to build:

- go-away
- openocd
- openocd-adi
- openocd-rp2040
- tinygo
:white_check_mark: 1 package built:

- jimtcl

---
### `aarch64-linux`
:x: 5 packages failed to build:

- go-away
- openocd
- openocd-adi
- openocd-rp2040
- tinygo
:white_check_mark: 1 package built:

- jimtcl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- go-away
- jimtcl
- openocd
- openocd-adi
- openocd-rp2040
- tinygo
