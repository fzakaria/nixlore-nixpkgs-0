From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Sun, 05 Apr 2026 09:50:43 +0000
Message-ID: <505852.rc3036660060@nixpkgs.nixlore.dev>
In-Reply-To: <505852.rc3036535367@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.rc3036535367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3036660060
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
> @@ -23,6 +23,28 @@
>        };
>      };
>    };
> +  "kicad9" = {
> +    kicadVersion = {
> +      version = "9.0.8";
> +      src = {
> +        rev = "1b361e77008b6a38253c4d90d7c749f4aef0f07f";

ah, this is a good point. I'm travelling today but I should be able to get to that in the next few days.
