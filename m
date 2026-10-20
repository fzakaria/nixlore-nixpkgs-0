From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: switch default ABI to C++20
Date: Tue, 20 Oct 2026 13:01:01 +0000
Message-ID: <573511.c6291442058@nixpkgs.nixlore.dev>
In-Reply-To: <573511@nixpkgs.nixlore.dev>
References: <573511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573511#issuecomment-6291442058
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573511`
Commit: `9f748688b8052bb28aab1e8f3416b06bd3b701ee`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 8 packages failed to build:

- python314Packages.quango
- tango-cpp
- tango-database
- python314Packages.pytango
- python314Packages.pluto
- python313Packages.pytango
- python313Packages.pluto
- python313Packages.quango

  ✅ 3 packages built:

- azure-sdk-for-cpp.core-tracing-opentelemetry
- nixpkgs-manual
- opentelemetry-cpp
