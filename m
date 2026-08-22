From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.apfs: 0.3.20 -> 0.3.21-unstable-2025-08-15
Date: Sat, 22 Aug 2026 07:47:41 +0000
Message-ID: <555282.rc3835544940@nixpkgs.nixlore.dev>
In-Reply-To: <555282.patch.244e0ab6a7b5@nixpkgs.nixlore.dev>
References: <555282@nixpkgs.nixlore.dev> <555282.patch.244e0ab6a7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555282#discussion_r3835544940
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apfs/default.nix b/pkgs/os-specific/linux/apfs/default.nix
> @@ -8,7 +8,7 @@
>  }:
>  
>  let
> -  tag = "0.3.20";
> +  tag = "0.3.21-unstable-2025-08-22";

```suggestion
  tag = "0.3.21-unstable-2025-08-15";
```
The commit seems to be from the fifteenth.
