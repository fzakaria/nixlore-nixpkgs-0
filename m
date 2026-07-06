From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipcl: 7 -> 11
Date: Mon, 06 Jul 2026 17:36:58 +0000
Message-ID: <535036.rc3530916160@nixpkgs.nixlore.dev>
In-Reply-To: <535036.patch.d35763645887@nixpkgs.nixlore.dev>
References: <535036@nixpkgs.nixlore.dev> <535036.patch.d35763645887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535036#discussion_r3530916160
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipcl/default.nix b/pkgs/development/python-modules/pipcl/default.nix

```suggestion
    license = lib.licenses.agpl3Only;
```
