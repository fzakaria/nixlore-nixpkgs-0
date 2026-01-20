From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slowapi: disable fewer tests
Date: Tue, 20 Jan 2026 12:25:49 +0000
Message-ID: <481857.c3772637842@nixpkgs.nixlore.dev>
In-Reply-To: <481857@nixpkgs.nixlore.dev>
References: <481857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481857#issuecomment-3772637842
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481857`
Commit: `a82514b182dacc35f39661b52f00051c35a8b169`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.gitingest
- python314Packages.gitingest.dist
- python314Packages.slowapi
- python314Packages.slowapi.dist

  :white_check_mark: 9 packages built:

- dnsrecon
- dnsrecon.dist
- frigate
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- python313Packages.slowapi
- python313Packages.slowapi.dist
- theharvester
- theharvester.dist
