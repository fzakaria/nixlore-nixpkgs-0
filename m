From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Wed, 15 Oct 2025 18:35:57 +0000
Message-ID: <429835.rc2433587712@nixpkgs.nixlore.dev>
In-Reply-To: <429835.patch.e03adaff679e@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev> <429835.patch.e03adaff679e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#discussion_r2433587712
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/garak/default.nix b/pkgs/development/python-modules/garak/default.nix
> @@ -0,0 +1,350 @@
> [...]
> +  requests-futures,
> +  requests-mock,
> +  respx,
> +
> +}:
> +
> +let
> +in

excess here
