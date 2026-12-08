From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atomgit-cli: 0.7.4 -> 0.7.5
Date: Tue, 08 Dec 2026 04:14:26 +0000
Message-ID: <598167.c7505666489@nixpkgs.nixlore.dev>
In-Reply-To: <598167@nixpkgs.nixlore.dev>
References: <598167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598167#issuecomment-7505666489
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing! I’ll merge the version bump and open a follow-up PR to fix the Darwin sandbox issue.

> ## ❌ `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))
> 
> Command: `nixpkgs-review pr 598167` Commit: [`a6e61a93de6a1d235d48b63a825360b3d41a4083`](https://github.com/NixOS/nixpkgs/commit/a6e61a93de6a1d235d48b63a825360b3d41a4083) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6e61a93de6a1d235d48b63a825360b3d41a4083..pull/598167/head)) Merge: [`021f6b8e4f9af32ce0d2a86d45213bc379aa0535`](https://github.com/NixOS/nixpkgs/commit/021f6b8e4f9af32ce0d2a86d45213bc379aa0535)
> 
> Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47612767231/attempts/1
> ### `aarch64-darwin` (sandbox = true)
> ❌ 1 package failed to build:
