From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 15:15:42 +0000
Message-ID: <476644.c3708171864@nixpkgs.nixlore.dev>
In-Reply-To: <476644@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#issuecomment-3708171864
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 476644` Commit: [`f0d70d894708bc81247d6fe6e216f354e37eb211`](https://github.com/NixOS/nixpkgs/commit/f0d70d894708bc81247d6fe6e216f354e37eb211) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0d70d894708bc81247d6fe6e216f354e37eb211..pull/476644/head)) Merge: [`39c575cf9ded9a6c7933741f615555570ce12279`](https://github.com/NixOS/nixpkgs/commit/39c575cf9ded9a6c7933741f615555570ce12279)
> 
> Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/20694684298
> ### `x86_64-linux`
> ❌ 4 packages failed to build:
> 
>     * python313Packages.fava-dashboards
> 
>     * python313Packages.fava-dashboards.dist
> 
>     * python314Packages.fava-dashboards
> 
>     * python314Packages.fava-dashboards.dist
> 
> 
> ✅ 12 packages built:
> 
> 
> Error logs: `x86_64-linux`
> 
> ### `aarch64-linux`
> ❌ 4 packages failed to build:
> 
> 
> ✅ 12 packages built:
> 
> 
> Error logs: `aarch64-linux`
> 
> ### `x86_64-darwin` (sandbox = true)
> ❌ 4 packages failed to build:
> 
> 
> ✅ 12 packages built:
> 
> 
> Error logs: `x86_64-darwin`
> 
> ### `aarch64-darwin` (sandbox = true)
> ❌ 4 packages failed to build:
> 
> 
> ✅ 12 packages built:
> 
> 
> Error logs: `aarch64-darwin`

There is a https://github.com/andreasgerstmayr/fava-dashboards/releases/tag/v2.0.0b2 which works with new fava version. Should I bump fava-dashboards version as well?
