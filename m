From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Mon, 08 Sep 2025 20:44:02 +0000
Message-ID: <440557.rc2331336470@nixpkgs.nixlore.dev>
In-Reply-To: <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev> <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#discussion_r2331336470
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +      Note: The underlying EDHM tool has a custom license with significant restrictions:
> +      - Personal and non-commercial use only
> +      - No modification, redistribution, or reuse without explicit permission
> +      - All rights reserved by original authors (Fred89210 and psychicEgg)
> +
> +      This is a fan-made modification for Elite Dangerous and is not affiliated with
> +      Frontier Developments plc.

Please move the license descriptions to custom license attrsets
