From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Thu, 16 Apr 2026 11:25:18 +0000
Message-ID: <510357.rc3092817314@nixpkgs.nixlore.dev>
In-Reply-To: <510357.rc3089757766@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.rc3089757766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3092817314
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -8205,12 +8205,12 @@ final: prev: {
> [...]
> +    version = "2.1.0-unstable-2026-04-14";
>      src = fetchFromGitHub {
>        owner = "azratul";
>        repo = "live-share.nvim";
> -      rev = "1f6fea7674150c5bf7f8a0558bee0905b80ab90b";
> -      hash = "sha256-VIzM7pdCVV5NGKa103KeLurEiZ2+2lHvFvGuxP144WE=";
> +      rev = "71360fdcee2e517ac5db92e8260ec3d7e25065dd";
> +      hash = "sha256-TxjS68iaat+zgpF4L7Wp7y7PgW4mrc6MrvxxQBK3zsk=";

I think fixed (at least I do not see this error now)
