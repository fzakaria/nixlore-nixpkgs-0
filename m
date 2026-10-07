From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.9.4 -> 2026.10.0
Date: Wed, 07 Oct 2026 18:48:53 +0000
Message-ID: <571402.rc4210696568@nixpkgs.nixlore.dev>
In-Reply-To: <571402.patch.8e7470dcbb7b@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev> <571402.patch.8e7470dcbb7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402#discussion_r4210696568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zigpy-znp/default.nix b/pkgs/development/python-modules/zigpy-znp/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "zigpy-znp";
> -  version = "1.1.0";
> +  version = "1.1.1";
>    pyproject = true;
>  
>    src = fetchFromGitHub {

hash update missing
