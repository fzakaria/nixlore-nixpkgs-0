From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 17:34:28 +0000
Message-ID: <510357.rc3088269314@nixpkgs.nixlore.dev>
In-Reply-To: <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3088269314
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -2908,7 +2908,7 @@ final: prev: {
>  
>    cmp-rg = buildVimPlugin {
>      pname = "cmp-rg";
> -    version = "1.3.11-unstable-2024-11-12";
> +    version = "0-unstable-2024-11-12";

revert
