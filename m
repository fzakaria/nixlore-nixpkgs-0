From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.changefinder: drop
Date: Sun, 26 Jul 2026 11:28:29 +0000
Message-ID: <541974.rc3652376327@nixpkgs.nixlore.dev>
In-Reply-To: <541974.rc3651393365@nixpkgs.nixlore.dev>
References: <541974@nixpkgs.nixlore.dev> <541974.rc3651393365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541974#discussion_r3652376327
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/changefinder/default.nix b/pkgs/development/python-modules/changefinder/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage {
>    pname = "changefinder";
> -  version = "unstable-2024-03-24";
> +  version = "0.1";

yeah it's very questionnable, i was not sure what to use
