From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts-mod-vault: fix desktopItem naming
Date: Mon, 17 Nov 2025 13:34:30 +0000
Message-ID: <462354.rc2534098689@nixpkgs.nixlore.dev>
In-Reply-To: <462354.patch.df3dd36053eb@nixpkgs.nixlore.dev>
References: <462354@nixpkgs.nixlore.dev> <462354.patch.df3dd36053eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462354#discussion_r2534098689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
> @@ -7,12 +7,12 @@
> [...]
> -  pname = "tts-mod-vault";
> +  pname = "tts_mod_vault";
>    version = "1.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "markomijic";
> -    repo = "TTS-Mod-Vault";
> +    repo = "tts_mod_vault";

if the link below is wrong, this also does not work.
