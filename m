From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: 3.2.1 -> 3.2.2
Date: Sat, 08 Aug 2026 09:26:01 +0000
Message-ID: <550390.rc3740415357@nixpkgs.nixlore.dev>
In-Reply-To: <550390.rc3740350901@nixpkgs.nixlore.dev>
References: <550390@nixpkgs.nixlore.dev> <550390.rc3740350901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550390#discussion_r3740415357
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equibop/node-modules.nix b/pkgs/by-name/eq/equibop/node-modules.nix
> @@ -50,8 +50,8 @@ stdenvNoCC.mkDerivation {
>  
>    outputHash =
>      {
> -      x86_64-linux = "sha256-dLATw5Mb9grQnI/JTdlRdNP2JETELeqY8aXqb5dCXOA=";
> -      aarch64-linux = "sha256-Zrk0aTHw7nrN6lKFa/ap7Hz1OJwnY4jtCLw2KWWqyJQ=";
> +      x86_64-linux = "sha256-TKFL47b+Xh8ChlSyXdhRY+zmPAnkHJss2vNblBvOSmw=";
> +      aarch64-linux = "sha256-TKFL47b+Xh8ChlSyXdhRY+zmPAnkHJss2vNblBvOSmw=";

Thank you :)

Cross building seems to screw me over and yeild an incorrect hash
