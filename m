From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshwifty: update to 0.4.1 and fix updateScript
Date: Wed, 08 Oct 2025 11:07:41 +0000
Message-ID: <449841.c3381006571@nixpkgs.nixlore.dev>
In-Reply-To: <449841@nixpkgs.nixlore.dev>
References: <449841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449841#issuecomment-3381006571
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 449841` Commit: [`7f323074788d1f032c5df456d2188d343ebae5a3`](https://github.com/NixOS/nixpkgs/commit/7f323074788d1f032c5df456d2188d343ebae5a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f323074788d1f032c5df456d2188d343ebae5a3..pull/449841/head)) Merge: [`f4c5a7a17b744c28f3bdd7308e4bae996b2f9092`](https://github.com/NixOS/nixpkgs/commit/f4c5a7a17b744c28f3bdd7308e4bae996b2f9092)
> 
> Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18341461579
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
>     * sshwifty
> 
> 
> ### `aarch64-linux`
> ❌ 1 package failed to build:
> 
>     * sshwifty

Yes, as stated above it needs Go 1.25.2 merged in master to build successfully
