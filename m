From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.usb-devices: 0.4.5 -> 0.5.0
Date: Sat, 20 Jun 2026 01:01:14 +0000
Message-ID: <524760.rc3445114485@nixpkgs.nixlore.dev>
In-Reply-To: <524760.patch.c96ed3e10129@nixpkgs.nixlore.dev>
References: <524760@nixpkgs.nixlore.dev> <524760.patch.c96ed3e10129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524760#discussion_r3445114485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/usb-devices/default.nix b/pkgs/development/python-modules/usb-devices/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "usb-devices";
> -  version = "0.4.5";
> +  version = "0.5.0";

```suggestion
  version = "0.5.1";
```
