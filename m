From: "MortenSlingsby" <MortenSlingsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3: Init at 0.5.1
Date: Fri, 15 Aug 2025 12:01:00 +0000
Message-ID: <433369.rc2278872046@nixpkgs.nixlore.dev>
In-Reply-To: <433369.rc2274433017@nixpkgs.nixlore.dev>
References: <433369@nixpkgs.nixlore.dev> <433369.rc2274433017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433369#discussion_r2278872046
X-GitHub-Login: MortenSlingsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arro3/default.nix b/pkgs/development/python-modules/arro3/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +        pname
> +        version
> +        src
> +        cargoDeps
> +        dependencies
> +        pythonImportsCheck
> +        ;
> +      format = "pyproject";

fixed :)
