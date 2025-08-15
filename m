From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.finetuning-scheduler: 2.5.1 -> 2.5.3
Date: Fri, 15 Aug 2025 14:52:16 +0000
Message-ID: <433933.c3191689947@nixpkgs.nixlore.dev>
In-Reply-To: <433933@nixpkgs.nixlore.dev>
References: <433933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433933#issuecomment-3191689947
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 433933`
> 
> Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16986554884
> 
> ### `x86_64-linux`
> ✅ 4 packages built:
> ### `aarch64-linux`
> ✅ 4 packages built:
> ### `x86_64-darwin` (sandbox = true)
> ❌ 4 packages failed to build:
> ### `aarch64-darwin` (sandbox = true)
> ❌ 4 packages failed to build:

Darwin build failing due to `jsonargparse` build failure.
