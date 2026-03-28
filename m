From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20251110.0 -> 20260406.0
Date: Sat, 28 Mar 2026 16:57:00 +0000
Message-ID: <503624.rc3005047162@nixpkgs.nixlore.dev>
In-Reply-To: <503624.rc3004519896@nixpkgs.nixlore.dev>
References: <503624@nixpkgs.nixlore.dev> <503624.rc3004519896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503624#discussion_r3005047162
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -31,7 +31,7 @@ buildGoModule {
>        --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
>    '';
>  
> -  vendorHash = "sha256-Ey4M3NK/+AVkr7r0aA+kAfNk1yVfnDn3Izy7u74HFkE=";
> +  vendorHash = "sha256-WAsNzQBhR133f/nY5nHS7nocmEMJLj4ucSyiTWMOer8=";

Thanks!
