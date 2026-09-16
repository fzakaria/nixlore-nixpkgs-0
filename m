From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.62.1 -> 1.63.0
Date: Wed, 16 Sep 2026 08:52:38 +0000
Message-ID: <563779.rc4024200637@nixpkgs.nixlore.dev>
In-Reply-To: <563779.patch.4bc69b57b6fc@nixpkgs.nixlore.dev>
References: <563779@nixpkgs.nixlore.dev> <563779.patch.4bc69b57b6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563779#discussion_r4024200637
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -31,14 +31,14 @@ in
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "microsoft";
>      repo = "playwright-python";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-E9silyNQtFEPShimuEbWXvg5fgf+vqaiDez+Ri0jDTw=";
> +    hash = "sha256-DHMX7RaySqfy2Xi+Rw4nUg9pYrpxIksjq1JhWfknOaI=";

I don't have the same hash
