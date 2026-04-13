From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: fix build on darwin
Date: Mon, 13 Apr 2026 14:12:09 +0000
Message-ID: <509438.c4237037577@nixpkgs.nixlore.dev>
In-Reply-To: <509438@nixpkgs.nixlore.dev>
References: <509438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509438#issuecomment-4237037577
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 509438` Commit: `28db2bb9b3ded6cebb0ffc49b4a2c994419eeac1`
> ### `aarch64-darwin`
> ❌ 32 packages failed to build:
> 
> 
> ✅ 513 packages built:
> 
> 
> Error logs: `aarch64-darwin`

Note the `aarch64-darwin` build also succeeded in https://github.com/NixOS/nixpkgs/pull/505056#issuecomment-4157285175 without the test exclusion from this PR.
