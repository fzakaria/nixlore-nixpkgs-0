From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiortc: init at 1.14.0
Date: Sat, 15 Nov 2025 09:15:00 +0000
Message-ID: <460388.c3536238890@nixpkgs.nixlore.dev>
In-Reply-To: <460388@nixpkgs.nixlore.dev>
References: <460388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460388#issuecomment-3536238890
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 460388` Commit: [`4b4efea6e0e9c247b85616a2c642f0329051bcc0`](https://github.com/NixOS/nixpkgs/commit/4b4efea6e0e9c247b85616a2c642f0329051bcc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b4efea6e0e9c247b85616a2c642f0329051bcc0..pull/460388/head)) Merge: [`7355120b88238a935829b76479fb9a2d17d4405b`](https://github.com/NixOS/nixpkgs/commit/7355120b88238a935829b76479fb9a2d17d4405b)
> 
> Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19387360202
> ### `x86_64-linux`
> ❌ 8 packages failed to build:
> 
>     * python312Packages.aioice
> 
>     * python312Packages.aioice.dist
> 
>     * python312Packages.aiortc
> 
>     * python312Packages.aiortc.dist
> 
>     * python313Packages.aioice
> 
>     * python313Packages.aioice.dist
> 
>     * python313Packages.aiortc
> 
>     * python313Packages.aiortc.dist
> 
> 
> ✅ 4 packages built:
> 
> 
> Error logs: `x86_64-linux`
> python312Packages.aioice
> 
> python313Packages.aioice
> 
> ### `aarch64-linux`
> ❌ 8 packages failed to build:
> 
> 
> ✅ 4 packages built:
> 
> 
> Error logs: `aarch64-linux`
> 
> ### `x86_64-darwin` (sandbox = relaxed)
> ❌ 8 packages failed to build:
> 
> 
> ✅ 4 packages built:
> 
> 
> Error logs: `x86_64-darwin`
> 
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 8 packages failed to build:
> 
> 
> ✅ 4 packages built:
> 
> 
> Error logs: `aarch64-darwin`

Yes, I got those locally, but since I have IPv6 disabled (and some other local hackery) I didn't know how much to trust the test.
