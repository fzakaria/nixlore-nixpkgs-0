From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby-agent: migrate to pnpm 11 and fetcherVersion 4
Date: Fri, 12 Jun 2026 15:13:05 +0000
Message-ID: <531047.c4692556530@nixpkgs.nixlore.dev>
In-Reply-To: <531047@nixpkgs.nixlore.dev>
References: <531047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531047#issuecomment-4692556530
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to ever have been built on darwin
Looks like an issue with filesystem

---

## `nixpkgs-review` result for [#531047](https://github.com/NixOS/nixpkgs/pull/531047)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531047`
Commit: [`d9f2553da8dc567f0ca9593199e41c31eef84565`](https://github.com/NixOS/nixpkgs/commit/d9f2553da8dc567f0ca9593199e41c31eef84565) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9f2553da8dc567f0ca9593199e41c31eef84565..pull/531047/head))
Merge: [`e0dad4fb90e69dc02065bf685548727c55726cad`](https://github.com/NixOS/nixpkgs/commit/e0dad4fb90e69dc02065bf685548727c55726cad)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/27423362170/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tabby-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tabby-agent

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tabby-agent

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tabby-agent
