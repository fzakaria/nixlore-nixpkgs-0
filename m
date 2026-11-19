From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-bin-17: update for CVE-2026-114938
Date: Thu, 19 Nov 2026 11:56:18 +0000
Message-ID: <590084.c7008380132@nixpkgs.nixlore.dev>
In-Reply-To: <590084@nixpkgs.nixlore.dev>
References: <590084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590084#issuecomment-7008380132
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590084`
Commit: `71de255a08fc4858763179a8140bbf6c3ed750e2`

---
### `aarch64-darwin`

  ❌ 7 packages failed to build:

- temurin-bin-25 (javaPackages.compiler.temurin-bin.jdk-25)
- temurin-bin (javaPackages.compiler.temurin-bin.jdk-21, temurin-bin-21)
- temurin-jre-bin-25 (javaPackages.compiler.temurin-bin.jre-25)
- bluemap
- temurin-jre-bin (javaPackages.compiler.temurin-bin.jre-21, temurin-jre-bin-21)
- pkl
- hk
