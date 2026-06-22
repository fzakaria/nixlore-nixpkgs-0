From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vncdotool: 1.2.0 -> 1.3.0
Date: Mon, 22 Jun 2026 23:58:37 +0000
Message-ID: <512872.rc3456166899@nixpkgs.nixlore.dev>
In-Reply-To: <512872@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872#discussion_r3456166899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vncdo/default.nix b/pkgs/development/python-modules/vncdo/default.nix
> @@ -13,21 +13,21 @@
>  
>  buildPythonPackage rec {
>    pname = "vncdo";

```suggestion
  pname = "vncdotool";
```
