From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20260511 -> 20260926
Date: Mon, 28 Sep 2026 13:24:49 +0000
Message-ID: <567708.c5870770063@nixpkgs.nixlore.dev>
In-Reply-To: <567708@nixpkgs.nixlore.dev>
References: <567708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567708#issuecomment-5870770063
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-shell -p nixpkgs-review --run "nixpkgs-review pr 567708" successful on x64 nixos.
The checkphase does lots of testing, so it should work fine.

```
--------- Report for 'x86_64-linux' ---------
4 packages built:
mbuffer btrbk tests.cross.mbuffer sanoid
```
