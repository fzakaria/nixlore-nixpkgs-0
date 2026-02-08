From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 0.61 -> 0.62
Date: Sun, 08 Feb 2026 22:51:25 +0000
Message-ID: <487359.c3868484300@nixpkgs.nixlore.dev>
In-Reply-To: <487359@nixpkgs.nixlore.dev>
References: <487359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487359#issuecomment-3868484300
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 487359` Commit: `4e570292fb11af3758cdd321b705dff6cd45ef88`
> 
> ### `x86_64-linux`
> ✅ 4 packages built:
> ### `aarch64-linux`
> ❌ 1 package failed to build:
> * acl2
> 
> ✅ 3 packages built:
> ### `x86_64-darwin`
> ✅ 1 package built:
> ### `aarch64-darwin`
> ❌ 1 package failed to build:
> ✅ 1 package built:
> Error logs: `aarch64-linux`
> acl2
> Error logs: `aarch64-darwin`
> acl2

The failures are most likely from taking too long or using too much memory.
