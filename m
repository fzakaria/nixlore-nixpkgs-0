From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.oslo-concurrency: 7.1.0 -> 7.2.0
Date: Mon, 01 Sep 2025 00:37:59 +0000
Message-ID: <438776.rc2312699611@nixpkgs.nixlore.dev>
In-Reply-To: <438776.patch.76bd03fb33b3@nixpkgs.nixlore.dev>
References: <438776@nixpkgs.nixlore.dev> <438776.patch.76bd03fb33b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438776#discussion_r2312699611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-concurrency/default.nix b/pkgs/development/python-modules/oslo-concurrency/default.nix
> @@ -19,13 +19,13 @@
>  
>  buildPythonPackage rec {
>    pname = "oslo-concurrency";
> -  version = "7.1.0";
> +  version = "7.2.0";
>    pyproject = true;
>  
>    src = fetchPypi {

Let's change that to GitHub
