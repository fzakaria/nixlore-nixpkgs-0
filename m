From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyevtk: 1.6.0 -> 1.7.0
Date: Mon, 15 Jun 2026 14:11:44 +0000
Message-ID: <525191.rc3414114306@nixpkgs.nixlore.dev>
In-Reply-To: <525191.patch.8da76fb31618@nixpkgs.nixlore.dev>
References: <525191@nixpkgs.nixlore.dev> <525191.patch.8da76fb31618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525191#discussion_r3414114306
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyevtk/default.nix b/pkgs/development/python-modules/pyevtk/default.nix

```suggestion
    license = lib.licenses.mit;
```
See @Hythera's comment
