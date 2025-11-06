From: "govindsi" <govindsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Thu, 06 Nov 2025 03:11:56 +0000
Message-ID: <458358.rc2496991315@nixpkgs.nixlore.dev>
In-Reply-To: <458358.rc2491650365@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev> <458358.rc2491650365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#discussion_r2496991315
X-GitHub-Login: govindsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9612,6 +9612,12 @@
> [...]
>      keys = [ { fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556"; } ];
>    };
> +  govindsi = {
> +    email = "govind.sk85@gmail.com";
> +    github = "govindsi";
> +    githubId = 8924200;
> +    name = "Govind Singh";
> +  };

fixed with https://github.com/NixOS/nixpkgs/pull/458358/commits/851feddc38589b5768c1494b0443983b3fc43967
