From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Mon, 18 May 2026 16:16:50 +0000
Message-ID: <521373.rc3260410043@nixpkgs.nixlore.dev>
In-Reply-To: <521373.patch.6b54753cb103@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev> <521373.patch.6b54753cb103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#discussion_r3260410043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "uvicorn";
> -  version = "0.40.0";
> +  version = "0.46.0";

No hash change?
